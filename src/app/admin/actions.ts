"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { prisma } from "@/lib/db";
import {
  checkAdminCredentials,
  clearAdminSession,
  requireAdmin,
  setAdminSession,
} from "@/lib/session";
import { clientIp, isLimited, recordAttempt } from "@/lib/rate-limit";
import { getSettings } from "@/lib/settings";
import { computePrice } from "@/lib/pricing";
import { fitmentSearchText, parseFitments } from "@/lib/vehicles";
import { buildSearchText, cleanMultiline, cleanString, normalizeOem, slugify } from "@/lib/text";
import { repriceAll } from "@/lib/import";
import { allowedType, deleteFile, MAX_UPLOAD_BYTES, saveFile } from "@/lib/storage";
import { parseNumber } from "@/lib/import";
import { normalizeSaudiMobile } from "@/lib/phone";
import type { OrderStatus, SupplierItemStatus } from "@/generated/prisma/enums";

type State = { error?: string; ok?: string } | null;

const str = (fd: FormData, k: string, max = 500) => cleanString(fd.get(k)).slice(0, max);
const opt = (fd: FormData, k: string, max = 500) => str(fd, k, max) || null;

// ---------------- Auth ----------------

export async function adminLogin(_: State, fd: FormData): Promise<State> {
  const key = `admin-login:${await clientIp()}`;
  if (await isLimited(key, 10, 15 * 60 * 1000)) return { error: "محاولات كثيرة. حاول بعد 15 دقيقة." };
  const username = String(fd.get("username") || "");
  const password = String(fd.get("password") || "");
  if (!checkAdminCredentials(username, password)) {
    await recordAttempt(key);
    return { error: "بيانات الدخول غير صحيحة." };
  }
  await setAdminSession(username);
  redirect("/admin");
}

export async function adminLogout() {
  await clearAdminSession();
  redirect("/admin/login");
}

// ---------------- Products ----------------

export async function saveProduct(_: State, fd: FormData): Promise<State> {
  await requireAdmin();
  const id = str(fd, "id", 40);
  const supplierId = str(fd, "supplierId", 40);
  const oemNumber = str(fd, "oemNumber", 80);
  const nameAr = str(fd, "nameAr", 300);
  const cost = parseNumber(fd.get("cost"));
  const descriptionAr = cleanMultiline(fd.get("descriptionAr")).slice(0, 5000) || null;
  const descriptionEn = cleanMultiline(fd.get("descriptionEn")).slice(0, 5000) || null;
  const stockRaw = str(fd, "stock", 10);
  const stock = stockRaw === "" ? null : Math.max(0, Math.floor(parseNumber(stockRaw) ?? 0));

  if (!supplierId) return { error: "اختر المورد." };
  if (!normalizeOem(oemNumber)) return { error: "رقم القطعة مطلوب." };
  if (!nameAr) return { error: "الاسم بالعربي مطلوب." };
  if (cost === null || cost <= 0) return { error: "سعر التكلفة غير صالح." };

  const cars = parseFitments(String(fd.get("fitments") || ""));
  if (cars.unknown.length) return { error: `ما عرفت السيارة: ${cars.unknown.join("، ")}` };

  const supplierSku = str(fd, "supplierSku", 120) || oemNumber;
  const nameEn = opt(fd, "nameEn", 300);
  const brand = opt(fd, "brand", 80);
  const settings = await getSettings();
  const priceOverride = parseNumber(fd.get("priceOverride"));
  const price = priceOverride && priceOverride > 0 ? priceOverride : computePrice(cost, settings);

  const data = {
    supplierId,
    supplierSku,
    oemNumber,
    oemNormalized: normalizeOem(oemNumber),
    nameAr,
    nameEn,
    brand,
    descriptionAr,
    descriptionEn,
    categoryId: str(fd, "categoryId", 40) || null,
    cost: Math.round(cost * 100) / 100,
    price,
    stock,
    active: fd.get("active") === "on",
    searchText: [buildSearchText({
      oemNumber,
      supplierSku,
      nameAr,
      nameEn,
      brand,
      descriptionAr,
      descriptionEn,
    }), fitmentSearchText(cars.fitments)].filter(Boolean).join(" "),
  };

  const clash = await prisma.product.findFirst({
    where: { supplierId, supplierSku, ...(id ? { NOT: { id } } : {}) },
    select: { id: true },
  });
  if (clash) return { error: "يوجد منتج بنفس رمز المورد لنفس المورد." };

  const saved = id
    ? await prisma.product.update({ where: { id }, data: { ...data, fitments: { deleteMany: {}, create: cars.fitments } } })
    : await prisma.product.create({ data: { ...data, fitments: { create: cars.fitments } } });
  revalidatePath("/admin/products");
  if (!id) redirect(`/admin/products/${saved.id}?created=1`);
  return { ok: "تم الحفظ" };
}

export async function deleteProduct(id: string) {
  await requireAdmin();
  const images = await prisma.productImage.findMany({ where: { productId: id } });
  await prisma.product.delete({ where: { id } });
  await Promise.all(images.map((i) => deleteFile(i.url)));
  revalidatePath("/admin/products");
  redirect("/admin/products");
}

export async function setProductActive(id: string, active: boolean) {
  await requireAdmin();
  // Without a price it shows as "not available now" and can't be ordered.
  await prisma.product.updateMany({ where: { id }, data: { active } });
  revalidatePath("/admin/products");
}

export async function uploadProductImages(productId: string, fd: FormData): Promise<State> {
  await requireAdmin();
  const files = fd.getAll("files").filter((f): f is File => f instanceof File && f.size > 0);
  if (!files.length) return { error: "اختر صورة." };
  const last = await prisma.productImage.findFirst({ where: { productId }, orderBy: { sortOrder: "desc" } });
  let order = (last?.sortOrder ?? -1) + 1;
  for (const file of files.slice(0, 10)) {
    if (!allowedType(file.type, false) || file.size > MAX_UPLOAD_BYTES) return { error: "الصورة لازم تكون JPG أو PNG أو WEBP وأقل من 4 ميجا." };
    const url = await saveFile(file, "products");
    await prisma.productImage.create({ data: { productId, url, sortOrder: order++ } });
  }
  revalidatePath(`/admin/products/${productId}`);
  return { ok: "تم رفع الصور" };
}

export async function addImageUrl(productId: string, fd: FormData): Promise<State> {
  await requireAdmin();
  const url = str(fd, "url", 1000);
  if (!/^https:\/\/\S+$/i.test(url)) return { error: "الرابط لازم يبدأ بـ https://" };
  const last = await prisma.productImage.findFirst({ where: { productId }, orderBy: { sortOrder: "desc" } });
  await prisma.productImage.create({ data: { productId, url, sortOrder: (last?.sortOrder ?? -1) + 1 } });
  revalidatePath(`/admin/products/${productId}`);
  return { ok: "تمت الإضافة" };
}

export async function deleteProductImage(imageId: string) {
  await requireAdmin();
  const img = await prisma.productImage.delete({ where: { id: imageId } });
  await deleteFile(img.url);
  revalidatePath(`/admin/products/${img.productId}`);
}

export async function makeImagePrimary(imageId: string) {
  await requireAdmin();
  const img = await prisma.productImage.findUniqueOrThrow({ where: { id: imageId } });
  const min = await prisma.productImage.findFirst({ where: { productId: img.productId }, orderBy: { sortOrder: "asc" } });
  await prisma.productImage.update({ where: { id: imageId }, data: { sortOrder: (min?.sortOrder ?? 0) - 1 } });
  revalidatePath(`/admin/products/${img.productId}`);
}

// ---------------- Suppliers ----------------

export async function saveSupplier(_: State, fd: FormData): Promise<State> {
  await requireAdmin();
  const id = str(fd, "id", 40);
  const name = str(fd, "name", 120);
  if (!name) return { error: "اسم المورد مطلوب." };
  const phoneRaw = str(fd, "phone", 30);
  const data = {
    name,
    contactName: opt(fd, "contactName", 120),
    phone: phoneRaw ? normalizeSaudiMobile(phoneRaw) ?? phoneRaw : null,
    email: opt(fd, "email", 200),
    notes: opt(fd, "notes", 2000),
    active: fd.has("hasActive") ? fd.get("active") === "on" : true,
  };
  const clash = await prisma.supplier.findFirst({ where: { name, ...(id ? { NOT: { id } } : {}) } });
  if (clash) return { error: "يوجد مورد بنفس الاسم." };
  if (id) await prisma.supplier.update({ where: { id }, data });
  else await prisma.supplier.create({ data });
  revalidatePath("/admin/suppliers");
  return { ok: "تم الحفظ" };
}

export async function deleteSupplier(id: string): Promise<State> {
  await requireAdmin();
  const count = await prisma.product.count({ where: { supplierId: id } });
  if (count > 0) return { error: `لا يمكن الحذف: لهذا المورد ${count} منتج. احذف منتجاته أو عطّل المورد.` };
  await prisma.supplier.delete({ where: { id } });
  revalidatePath("/admin/suppliers");
  return { ok: "تم الحذف" };
}

export async function deleteSupplierProducts(id: string): Promise<State> {
  await requireAdmin();
  const res = await prisma.product.deleteMany({ where: { supplierId: id } });
  revalidatePath("/admin/suppliers");
  revalidatePath("/admin/products");
  return { ok: `تم حذف ${res.count} منتج` };
}

// ---------------- Categories ----------------

export async function saveCategory(_: State, fd: FormData): Promise<State> {
  await requireAdmin();
  const id = str(fd, "id", 40);
  const nameAr = str(fd, "nameAr", 80);
  const nameEn = str(fd, "nameEn", 80) || nameAr;
  if (!nameAr) return { error: "الاسم بالعربي مطلوب." };
  const slug = slugify(str(fd, "slug", 80) || nameEn);
  const sortOrder = Math.floor(parseNumber(fd.get("sortOrder")) ?? 0);
  const clash = await prisma.category.findFirst({ where: { slug, ...(id ? { NOT: { id } } : {}) } });
  if (clash) return { error: "الرابط (slug) مستخدم لقسم ثاني." };
  if (id) await prisma.category.update({ where: { id }, data: { nameAr, nameEn, slug, sortOrder } });
  else await prisma.category.create({ data: { nameAr, nameEn, slug, sortOrder } });
  revalidatePath("/admin/categories");
  return { ok: "تم الحفظ" };
}

export async function deleteCategory(id: string) {
  await requireAdmin();
  await prisma.category.delete({ where: { id } });
  revalidatePath("/admin/categories");
}

// ---------------- Settings ----------------

export async function saveSettings(_: State, fd: FormData): Promise<State> {
  await requireAdmin();
  const markup = parseNumber(fd.get("markupPercent"));
  const shippingFee = parseNumber(fd.get("shippingFee"));
  const freeRaw = parseNumber(fd.get("freeShippingThreshold"));
  if (markup === null || markup < 0 || markup > 1000) return { error: "نسبة الربح غير صالحة." };
  if (shippingFee === null || shippingFee < 0) return { error: "رسوم الشحن غير صالحة." };
  const before = await getSettings();
  const data = {
    markupPercent: markup,
    costIncludesVat: fd.get("costIncludesVat") === "on",
    roundPrices: fd.get("roundPrices") === "on",
    shippingFee,
    freeShippingThreshold: freeRaw && freeRaw > 0 ? freeRaw : null,
    bankName: opt(fd, "bankName", 120),
    bankAccountName: opt(fd, "bankAccountName", 120),
    bankIban: opt(fd, "bankIban", 40)?.replace(/\s/g, "").toUpperCase() ?? null,
    storePhone: opt(fd, "storePhone", 40),
    storeEmail: opt(fd, "storeEmail", 120),
    vatNumber: opt(fd, "vatNumber", 30),
  };
  await prisma.settings.upsert({ where: { id: 1 }, create: { id: 1, ...data }, update: data });
  const pricingChanged =
    before.markupPercent !== markup ||
    before.costIncludesVat !== data.costIncludesVat ||
    before.roundPrices !== data.roundPrices;
  let note = "";
  if (pricingChanged && fd.get("reprice") === "on") {
    // React cache() inside getSettings is per-request; repriceAll re-reads fresh values via SQL below.
    const n = await prismaReprice(markup, data.costIncludesVat, data.roundPrices, before.vatPercent);
    note = ` وتم تحديث أسعار ${n} منتج`;
  }
  revalidatePath("/admin/settings");
  return { ok: `تم الحفظ${note}` };
}

async function prismaReprice(markup: number, costIncludesVat: boolean, roundPrices: boolean, vatPercent: number) {
  const { priceSqlExpression } = await import("@/lib/pricing");
  return prisma.$executeRawUnsafe(
    `UPDATE "Product" SET "price" = ${priceSqlExpression('"cost"', { markupPercent: markup, costIncludesVat, roundPrices, vatPercent })}, "updatedAt" = now() WHERE "cost" > 0`,
  );
}

export async function repriceAllAction(): Promise<State> {
  await requireAdmin();
  const n = await repriceAll();
  revalidatePath("/admin/products");
  return { ok: `تم تحديث أسعار ${n} منتج` };
}

// ---------------- Orders ----------------

const STATUS_LABEL: Record<OrderStatus, string> = {
  PENDING_PAYMENT: "بانتظار الدفع",
  AWAITING_TRANSFER: "بانتظار التحويل",
  TRANSFER_SUBMITTED: "تم رفع الإيصال",
  PAID: "مدفوع",
  PROCESSING: "تم الطلب من المورد",
  SHIPPED: "تم الشحن",
  DELIVERED: "تم التسليم",
  CANCELLED: "ملغي",
};

export async function setOrderStatus(orderId: string, status: OrderStatus, note?: string) {
  await requireAdmin();
  const order = await prisma.order.findUniqueOrThrow({ where: { id: orderId } });
  if (order.status === status) return;
  await prisma.order.update({
    where: { id: orderId },
    data: {
      status,
      ...(status === "PAID" && !order.paidAt ? { paidAt: new Date() } : {}),
      events: {
        create: {
          type: "status",
          actor: "admin",
          message: `تغيير الحالة: ${STATUS_LABEL[order.status]} ← ${STATUS_LABEL[status]}${note ? ` - ${note}` : ""}`,
        },
      },
    },
  });
  revalidatePath(`/admin/orders/${orderId}`);
  revalidatePath("/admin/orders");
}

export async function confirmTransfer(orderId: string) {
  await requireAdmin();
  const order = await prisma.order.findUniqueOrThrow({ where: { id: orderId } });
  if (order.paymentMethod !== "BANK_TRANSFER" || order.paidAt) return;
  await prisma.order.update({
    where: { id: orderId },
    data: {
      status: "PAID",
      paidAt: new Date(),
      events: { create: { type: "paid", actor: "admin", message: "تم تأكيد التحويل البنكي" } },
    },
  });
  revalidatePath(`/admin/orders/${orderId}`);
  revalidatePath("/admin/orders");
}

export async function saveShipping(_: State, fd: FormData): Promise<State> {
  await requireAdmin();
  const orderId = str(fd, "orderId", 40);
  const carrier = opt(fd, "carrier", 80);
  const trackingNumber = opt(fd, "trackingNumber", 120);
  const markShipped = fd.get("markShipped") === "on";
  const order = await prisma.order.findUniqueOrThrow({ where: { id: orderId } });
  await prisma.order.update({
    where: { id: orderId },
    data: {
      carrier,
      trackingNumber,
      ...(markShipped && order.status !== "SHIPPED" && order.status !== "DELIVERED" ? { status: "SHIPPED" as const } : {}),
      events: {
        create: {
          type: "shipping",
          actor: "admin",
          message: `بيانات الشحن: ${carrier ?? "-"} ${trackingNumber ?? ""}${markShipped ? " (تم الشحن)" : ""}`,
        },
      },
    },
  });
  revalidatePath(`/admin/orders/${orderId}`);
  return { ok: "تم الحفظ" };
}

export async function saveAdminNotes(_: State, fd: FormData): Promise<State> {
  await requireAdmin();
  const orderId = str(fd, "orderId", 40);
  await prisma.order.update({ where: { id: orderId }, data: { adminNotes: opt(fd, "adminNotes", 5000) } });
  revalidatePath(`/admin/orders/${orderId}`);
  return { ok: "تم الحفظ" };
}

export async function setItemSupplier(_: State, fd: FormData): Promise<State> {
  await requireAdmin();
  const itemId = str(fd, "itemId", 40);
  const status = str(fd, "supplierStatus", 20) as SupplierItemStatus;
  if (!["PENDING", "ORDERED", "SHIPPED"].includes(status)) return { error: "حالة غير صالحة" };
  const item = await prisma.orderItem.update({
    where: { id: itemId },
    data: { supplierStatus: status, supplierRef: opt(fd, "supplierRef", 120) },
  });
  // When every item is ordered from its supplier, move a paid order to "processing".
  const items = await prisma.orderItem.findMany({ where: { orderId: item.orderId } });
  const order = await prisma.order.findUniqueOrThrow({ where: { id: item.orderId } });
  if (order.status === "PAID" && items.every((i) => i.supplierStatus !== "PENDING")) {
    await prisma.order.update({
      where: { id: order.id },
      data: {
        status: "PROCESSING",
        events: { create: { type: "status", actor: "system", message: "تم طلب كل القطع من الموردين ← جاري التجهيز" } },
      },
    });
  }
  revalidatePath(`/admin/orders/${item.orderId}`);
  return { ok: "تم" };
}

// ---------------- Missed searches ----------------

export async function removeMissedSearch(key: string) {
  await requireAdmin();
  await prisma.missedSearch.deleteMany({ where: { key: String(key) } });
  revalidatePath("/admin/missed-searches");
}
