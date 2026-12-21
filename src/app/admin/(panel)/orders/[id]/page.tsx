import Link from "next/link";
import { notFound } from "next/navigation";
import { prisma } from "@/lib/db";
import { formatDate, formatSar, orderCode } from "@/lib/format";
import { getDict } from "@/lib/i18n";
import { displayPhone } from "@/lib/phone";
import { StatusBadge } from "@/components/StatusBadge";
import { ActionForm } from "@/components/admin/ActionForm";
import { ConfirmButton } from "@/components/admin/ConfirmButton";
import { CopyButton } from "@/components/admin/CopyButton";
import { StatusForm } from "@/components/admin/StatusForm";
import { Check, Field } from "@/components/admin/ui";
import { confirmTransfer, saveAdminNotes, saveShipping, setItemSupplier, setOrderStatus } from "../../../actions";

const ITEM_STATUS = { PENDING: "لم يُطلب", ORDERED: "تم الطلب من المورد", SHIPPED: "شحنه المورد" } as const;

export default async function AdminOrder({ params }: PageProps<"/admin/orders/[id]">) {
  const { id } = await params;
  const dict = getDict("ar");
  const order = await prisma.order.findUnique({
    where: { id },
    include: {
      customer: true,
      items: { include: { supplier: true } },
      events: { orderBy: { createdAt: "desc" } },
    },
  });
  if (!order) notFound();
  const code = orderCode(order.number);
  const paid = !!order.paidAt;

  // Group items by supplier for manual drop-ship ordering.
  const groups = new Map<string, { supplier: (typeof order.items)[number]["supplier"]; items: typeof order.items }>();
  for (const it of order.items) {
    const key = it.supplierId ?? "none";
    if (!groups.has(key)) groups.set(key, { supplier: it.supplier, items: [] });
    groups.get(key)!.items.push(it);
  }
  const address = `${order.shipCity}${order.shipDistrict ? `، حي ${order.shipDistrict}` : ""}، ${order.shipAddress}`;
  const supplierMessage = (items: typeof order.items) =>
    [
      `طلب جديد - ${code}`,
      "",
      "القطع:",
      ...items.map((i) => `- ${i.oemNumber} | ${i.nameAr}${i.brand ? ` | ${i.brand}` : ""} | الكمية: ${i.quantity}${i.supplierSku !== i.oemNumber ? ` | رمزكم: ${i.supplierSku}` : ""}`),
      "",
      "التوصيل مباشرة للعميل:",
      `الاسم: ${order.shipName}`,
      `الجوال: ${displayPhone(order.shipPhone)}`,
      `العنوان: ${address}`,
      ...(order.shipNotes ? [`ملاحظات: ${order.shipNotes}`] : []),
    ].join("\n");
  const profit = order.items.reduce((s, i) => s + (Number(i.unitPrice) - Number(i.unitCost)) * i.quantity, 0);

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div className="flex items-center gap-3">
          <Link href="/admin/orders" className="text-sm text-muted hover:underline">الطلبات ›</Link>
          <h1 className="oem text-2xl font-bold">{code}</h1>
          <StatusBadge status={order.status} label={dict.order.statuses[order.status]} />
        </div>
        <span className="text-sm text-muted">{formatDate(order.createdAt, "ar", true)}</span>
      </div>

      {!paid && order.status !== "CANCELLED" && (
        <p className="rounded-lg border border-amber-300 bg-amber-50 p-3 text-sm text-amber-900">
          الطلب غير مدفوع. لا تطلب القطع من المورد قبل تأكيد الدفع.
        </p>
      )}

      {order.paymentMethod === "BANK_TRANSFER" && !paid && order.status !== "CANCELLED" && (
        <section className="card space-y-3 p-5">
          <h2 className="font-semibold">التحويل البنكي</h2>
          {order.transferReceiptUrl ? (
            <p className="text-sm">
              رفع العميل الإيصال {order.transferSubmittedAt && formatDate(order.transferSubmittedAt, "ar", true)}:{" "}
              <a href={order.transferReceiptUrl} target="_blank" rel="noreferrer" className="font-medium text-signal-dark underline">
                عرض الإيصال
              </a>
            </p>
          ) : (
            <p className="text-sm text-muted">العميل لم يرفع إيصال للحين.</p>
          )}
          <p className="text-sm">
            المبلغ المطلوب: <strong>{formatSar(Number(order.total), "ar")}</strong>. تأكد إن المبلغ وصل حسابك قبل التأكيد.
          </p>
          <ConfirmButton
            action={confirmTransfer.bind(null, order.id)}
            confirm={`تأكيد استلام ${formatSar(Number(order.total), "ar")} للطلب ${code}؟`}
            className="btn-primary"
          >
            تأكيد استلام التحويل
          </ConfirmButton>
        </section>
      )}

      <div className="grid gap-6 xl:grid-cols-[1fr_360px]">
        <div className="space-y-6">
          {[...groups.values()].map(({ supplier, items }, gi) => (
            <section key={gi} className="card">
              <div className="flex flex-wrap items-start justify-between gap-3 border-b border-line p-4">
                <div>
                  <h2 className="font-semibold">المورد: {supplier?.name ?? "محذوف"}</h2>
                  {supplier && (
                    <p className="text-sm text-muted">
                      {supplier.contactName && `${supplier.contactName} · `}
                      {supplier.phone && <span className="num">{displayPhone(supplier.phone)}</span>}
                      {supplier.email && ` · ${supplier.email}`}
                    </p>
                  )}
                </div>
                <div className="flex gap-2">
                  <CopyButton text={supplierMessage(items)} label="نسخ رسالة للمورد" />
                  {supplier?.phone && /^9665\d{8}$/.test(supplier.phone) && (
                    <a
                      href={`https://wa.me/${supplier.phone}?text=${encodeURIComponent(supplierMessage(items))}`}
                      target="_blank"
                      rel="noreferrer"
                      className="btn-ghost py-1.5 text-xs"
                    >
                      واتساب
                    </a>
                  )}
                </div>
              </div>
              <ul className="divide-y divide-line">
                {items.map((it) => (
                  <li key={it.id} className="grid gap-3 p-4 md:grid-cols-[1fr_auto]">
                    <div className="text-sm">
                      <p className="font-medium">
                        {it.productId ? (
                          <Link href={`/admin/products/${it.productId}`} className="hover:underline">{it.nameAr}</Link>
                        ) : (
                          it.nameAr
                        )}
                      </p>
                      <p className="text-muted">
                        <span className="oem">{it.oemNumber}</span>
                        {it.brand && ` · ${it.brand}`}
                        {it.supplierSku !== it.oemNumber && <> · رمز المورد <span className="oem">{it.supplierSku}</span></>}
                      </p>
                      <p className="mt-1">
                        الكمية <span className="num font-semibold">{it.quantity}</span> · السعر {formatSar(Number(it.unitPrice), "ar")} · التكلفة{" "}
                        {formatSar(Number(it.unitCost), "ar")}
                      </p>
                    </div>
                    <ActionForm action={setItemSupplier} className="flex flex-wrap items-center gap-2" submitLabel="تحديث" submitClass="btn-ghost py-2 text-xs">
                      <input type="hidden" name="itemId" value={it.id} />
                      <select name="supplierStatus" defaultValue={it.supplierStatus} className="input w-auto py-2 text-xs">
                        {Object.entries(ITEM_STATUS).map(([k, v]) => (
                          <option key={k} value={k}>{v}</option>
                        ))}
                      </select>
                      <input name="supplierRef" defaultValue={it.supplierRef ?? ""} placeholder="رقم طلب المورد" className="input w-36 py-2 text-xs" />
                    </ActionForm>
                  </li>
                ))}
              </ul>
            </section>
          ))}

          <section className="card p-4">
            <dl className="space-y-1 text-sm">
              <div className="flex justify-between"><dt className="text-muted">المجموع</dt><dd>{formatSar(Number(order.subtotal), "ar")}</dd></div>
              <div className="flex justify-between"><dt className="text-muted">الشحن</dt><dd>{formatSar(Number(order.shippingFee), "ar")}</dd></div>
              <div className="flex justify-between text-base font-bold"><dt>الإجمالي</dt><dd>{formatSar(Number(order.total), "ar")}</dd></div>
              <div className="flex justify-between text-muted"><dt>منها ضريبة القيمة المضافة</dt><dd>{formatSar(Number(order.vatAmount), "ar")}</dd></div>
              <div className="flex justify-between text-ok"><dt>الربح التقديري على القطع (قبل الشحن والرسوم)</dt><dd>{formatSar(Math.round(profit * 100) / 100, "ar")}</dd></div>
            </dl>
          </section>

          <section className="card">
            <h2 className="border-b border-line p-4 font-semibold">سجل الطلب</h2>
            <ol className="divide-y divide-line text-sm">
              {order.events.map((e) => (
                <li key={e.id} className="flex flex-wrap justify-between gap-2 p-3">
                  <span>{e.message}</span>
                  <span className="text-xs text-muted">
                    {e.actor === "admin" ? "الإدارة" : e.actor === "customer" ? "العميل" : "النظام"} · {formatDate(e.createdAt, "ar", true)}
                  </span>
                </li>
              ))}
            </ol>
          </section>
        </div>

        <div className="space-y-6">
          <section className="card space-y-2 p-4 text-sm">
            <div className="flex items-center justify-between">
              <h2 className="font-semibold">التوصيل</h2>
              <CopyButton text={`${order.shipName}\n${displayPhone(order.shipPhone)}\n${address}${order.shipNotes ? `\n${order.shipNotes}` : ""}`} />
            </div>
            <p className="font-medium">{order.shipName}</p>
            <p className="num">{displayPhone(order.shipPhone)}</p>
            <p>{address}</p>
            {order.shipNotes && <p className="rounded bg-paper p-2 text-muted">{order.shipNotes}</p>}
            <p className="border-t border-line pt-2 text-muted">
              حساب العميل: <span className="num">{displayPhone(order.customer.phone)}</span>
            </p>
            <p className="text-muted">
              الدفع: {order.paymentMethod === "MOYASAR" ? "بطاقة / Apple Pay (ميسّر)" : "تحويل بنكي"}
              {order.moyasarPaymentId && <span className="oem block text-xs">{order.moyasarPaymentId}</span>}
            </p>
          </section>

          <section className="card space-y-3 p-4">
            <h2 className="font-semibold">حالة الطلب</h2>
            <StatusForm current={order.status} labels={dict.order.statuses} action={setOrderStatus.bind(null, order.id)} />
          </section>

          <section className="card space-y-3 p-4">
            <h2 className="font-semibold">الشحن والتتبع</h2>
            <ActionForm action={saveShipping} className="space-y-3">
              <input type="hidden" name="orderId" value={order.id} />
              <Field label="شركة الشحن" name="carrier" defaultValue={order.carrier} placeholder="سمسا، أرامكس، SPL…" />
              <Field label="رقم التتبع" name="trackingNumber" defaultValue={order.trackingNumber} dir="ltr" />
              <Check label="تغيير الحالة إلى «تم الشحن»" name="markShipped" defaultChecked={order.status !== "SHIPPED" && order.status !== "DELIVERED" && paid} />
            </ActionForm>
          </section>

          <section className="card space-y-3 p-4">
            <h2 className="font-semibold">ملاحظات داخلية</h2>
            <ActionForm action={saveAdminNotes} className="space-y-3">
              <input type="hidden" name="orderId" value={order.id} />
              <textarea name="adminNotes" defaultValue={order.adminNotes ?? ""} className="input min-h-24" />
            </ActionForm>
          </section>
        </div>
      </div>
    </div>
  );
}
