import "server-only";
import { prisma } from "./db";
import { getSettings } from "./settings";
import { computeTotals, round2, toHalalas } from "./pricing";
import { isAvailable } from "./products";
import type { OrderStatus, PaymentMethod } from "@/generated/prisma/client";
import { fetchInvoice, invoiceMatchesOrder } from "./moyasar";

export type CartInput = { productId: string; quantity: number }[];

export const MAX_QTY = 20;
export const MAX_LINES = 50;

export function sanitizeCart(input: unknown): CartInput {
  if (!Array.isArray(input)) return [];
  const merged = new Map<string, number>();
  for (const raw of input.slice(0, MAX_LINES)) {
    if (!raw || typeof raw !== "object") continue;
    const { productId, quantity } = raw as { productId?: unknown; quantity?: unknown };
    if (typeof productId !== "string" || productId.length > 40) continue;
    const q = Math.floor(Number(quantity));
    if (!Number.isFinite(q) || q < 1) continue;
    merged.set(productId, Math.min(MAX_QTY, (merged.get(productId) || 0) + q));
  }
  return [...merged].map(([productId, quantity]) => ({ productId, quantity }));
}

/** Re-prices a cart from the database. Never trusts client prices. */
export async function quoteCart(cart: CartInput) {
  const settings = await getSettings();
  const products = await prisma.product.findMany({
    where: { id: { in: cart.map((c) => c.productId) } },
    include: { images: { orderBy: { sortOrder: "asc" }, take: 1 } },
  });
  const byId = new Map(products.map((p) => [p.id, p]));
  const lines = cart.map((c) => {
    const p = byId.get(c.productId);
    const available =
      !!p && p.active && isAvailable(p.stock) && (p.stock === null || p.stock >= c.quantity);
    return {
      productId: c.productId,
      quantity: c.quantity,
      available,
      product: p
        ? {
            id: p.id,
            nameAr: p.nameAr,
            nameEn: p.nameEn,
            oemNumber: p.oemNumber,
            brand: p.brand,
            image: p.images[0]?.url ?? null,
            stock: p.stock,
          }
        : null,
      unitPrice: p ? Number(p.price) : 0,
      lineTotal: p ? round2(Number(p.price) * c.quantity) : 0,
    };
  });
  const valid = lines.filter((l) => l.available);
  const totals = computeTotals(valid, settings, settings.vatPercent);
  return {
    lines,
    totals,
    allAvailable: lines.length > 0 && lines.every((l) => l.available),
    freeShippingThreshold: settings.freeShippingThreshold,
  };
}

export type ShippingInput = {
  name: string;
  phone: string;
  city: string;
  district?: string;
  address: string;
  notes?: string;
};

export async function createOrder(input: {
  customerId: string;
  cart: CartInput;
  shipping: ShippingInput;
  paymentMethod: PaymentMethod;
  locale: string;
}) {
  const quote = await quoteCart(input.cart);
  if (!quote.allAvailable) return { ok: false as const, error: "cart_changed" as const };

  const products = await prisma.product.findMany({ where: { id: { in: input.cart.map((c) => c.productId) } } });
  const byId = new Map(products.map((p) => [p.id, p]));
  const status: OrderStatus = input.paymentMethod === "MOYASAR" ? "PENDING_PAYMENT" : "AWAITING_TRANSFER";

  const order = await prisma.$transaction(async (tx) => {
    const created = await tx.order.create({
      data: {
        customerId: input.customerId,
        status,
        paymentMethod: input.paymentMethod,
        locale: input.locale,
        subtotal: quote.totals.subtotal,
        shippingFee: quote.totals.shippingFee,
        vatAmount: quote.totals.vatAmount,
        total: quote.totals.total,
        shipName: input.shipping.name,
        shipPhone: input.shipping.phone,
        shipCity: input.shipping.city,
        shipDistrict: input.shipping.district || null,
        shipAddress: input.shipping.address,
        shipNotes: input.shipping.notes || null,
        items: {
          create: quote.lines.map((l) => {
            const p = byId.get(l.productId)!;
            return {
              productId: p.id,
              supplierId: p.supplierId,
              nameAr: p.nameAr,
              nameEn: p.nameEn,
              oemNumber: p.oemNumber,
              brand: p.brand,
              supplierSku: p.supplierSku,
              unitPrice: p.price,
              unitCost: p.cost,
              quantity: l.quantity,
            };
          }),
        },
        events: {
          create: {
            type: "created",
            actor: "customer",
            message: input.paymentMethod === "MOYASAR" ? "طلب جديد - دفع إلكتروني" : "طلب جديد - تحويل بنكي",
          },
        },
      },
    });
    await tx.customer.update({
      where: { id: input.customerId },
      data: {
        name: input.shipping.name,
        city: input.shipping.city,
        district: input.shipping.district || null,
        address: input.shipping.address,
      },
    });
    return created;
  });
  return { ok: true as const, order };
}

/** Idempotently marks a Moyasar order as paid after verifying the invoice with Moyasar. */
export async function confirmMoyasarPayment(orderId: string): Promise<"paid" | "unpaid" | "mismatch"> {
  const order = await prisma.order.findUnique({ where: { id: orderId } });
  if (!order || !order.moyasarInvoiceId) return "unpaid";
  if (order.paidAt) return "paid";
  const inv = await fetchInvoice(order.moyasarInvoiceId);
  if (inv.status !== "paid") return "unpaid";
  if (!invoiceMatchesOrder(inv, { id: order.id, totalHalalas: toHalalas(Number(order.total)) })) {
    await prisma.orderEvent.create({
      data: { orderId, type: "payment_mismatch", actor: "system", message: `فاتورة ميسّر ${inv.id} لا تطابق مبلغ الطلب` },
    });
    return "mismatch";
  }
  const paymentId = inv.payments?.find((p) => p.status === "paid")?.id ?? null;
  const updated = await prisma.order.updateMany({
    where: { id: orderId, paidAt: null },
    data: {
      paidAt: new Date(),
      status: "PAID",
      moyasarPaymentId: paymentId,
    },
  });
  if (updated.count === 1) {
    await prisma.orderEvent.create({
      data: { orderId, type: "paid", actor: "system", message: `تم الدفع عبر ميسّر${paymentId ? ` (${paymentId})` : ""}` },
    });
  }
  return "paid";
}

export const statusTone: Record<OrderStatus, "amber" | "blue" | "green" | "red" | "gray"> = {
  PENDING_PAYMENT: "gray",
  AWAITING_TRANSFER: "amber",
  TRANSFER_SUBMITTED: "amber",
  PAID: "blue",
  PROCESSING: "blue",
  SHIPPED: "green",
  DELIVERED: "green",
  CANCELLED: "red",
};
