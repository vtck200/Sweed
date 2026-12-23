import { prisma } from "@/lib/db";
import { createOrder, sanitizeCart } from "@/lib/orders";
import { getCustomer } from "@/lib/session";
import { sameOrigin } from "@/lib/rate-limit";
import { cleanString } from "@/lib/text";
import { normalizeSaudiMobile } from "@/lib/phone";
import { createInvoice, moyasarEnabled } from "@/lib/moyasar";
import { toHalalas } from "@/lib/pricing";
import { orderCode } from "@/lib/format";
import { siteUrl } from "@/lib/site";
import { noteOrder } from "@/lib/visits";

export async function POST(req: Request) {
  if (!(await sameOrigin(req))) return Response.json({ ok: false, error: "generic" }, { status: 403 });
  const customer = await getCustomer();
  if (!customer) return Response.json({ ok: false, error: "unauthorized" }, { status: 401 });

  const body = await req.json().catch(() => null);
  const locale = body?.locale === "en" ? "en" : "ar";
  const cart = sanitizeCart(body?.items);
  const s = body?.shipping || {};
  const shipping = {
    name: cleanString(s.name).slice(0, 120),
    phone: normalizeSaudiMobile(String(s.phone || "")) || "",
    city: cleanString(s.city).slice(0, 80),
    district: cleanString(s.district).slice(0, 80),
    address: cleanString(s.address).slice(0, 300),
    notes: cleanString(s.notes).slice(0, 500),
  };
  const method = body?.paymentMethod === "BANK_TRANSFER" ? "BANK_TRANSFER" : "MOYASAR";

  if (!cart.length) return Response.json({ ok: false, error: "cart_changed" }, { status: 400 });
  if (!shipping.name || !shipping.phone || !shipping.city || !shipping.address) {
    return Response.json({ ok: false, error: "required" }, { status: 400 });
  }
  if (method === "MOYASAR" && !moyasarEnabled()) {
    return Response.json({ ok: false, error: "payment_unavailable" }, { status: 400 });
  }

  const res = await createOrder({ customerId: customer.id, cart, shipping, paymentMethod: method, locale });
  if (!res.ok) return Response.json({ ok: false, error: res.error }, { status: 409 });
  const order = res.order;
  noteOrder(order.id, cart.map((c) => c.productId));
  const orderUrl = `${siteUrl(req)}/${locale}/orders/${order.number}`;

  if (method === "BANK_TRANSFER") return Response.json({ ok: true, redirect: `/${locale}/orders/${order.number}` });

  try {
    const invoice = await createInvoice({
      amountHalalas: toHalalas(Number(order.total)),
      description: `${locale === "en" ? "Sweed order" : "طلب سويد"} ${orderCode(order.number)}`,
      successUrl: `${orderUrl}?paid=1`,
      backUrl: orderUrl,
      callbackUrl: `${siteUrl(req)}/api/payments/moyasar/callback`,
      metadata: { order_id: order.id, order_number: String(order.number) },
    });
    await prisma.order.update({ where: { id: order.id }, data: { moyasarInvoiceId: invoice.id } });
    return Response.json({ ok: true, redirect: invoice.url });
  } catch (e) {
    console.error("[checkout] moyasar invoice failed", e);
    // The order exists; the customer can retry payment from the order page.
    return Response.json({ ok: true, redirect: `/${locale}/orders/${order.number}?payment_error=1` });
  }
}
