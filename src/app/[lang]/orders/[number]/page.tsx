import type { Metadata } from "next";
import { notFound, redirect } from "next/navigation";
import { getDict, isLocale, pick, t } from "@/lib/i18n";
import { prisma } from "@/lib/db";
import { getCustomer } from "@/lib/session";
import { formatDate, formatSar, msSince, orderCode } from "@/lib/format";
import { getSettings } from "@/lib/settings";
import { confirmMoyasarPayment } from "@/lib/orders";
import { moyasarEnabled } from "@/lib/moyasar";
import { displayPhone } from "@/lib/phone";
import { orderProgress } from "@/lib/order-steps";
import { OrderSteps } from "@/components/store/OrderSteps";
import { StatusBadge } from "@/components/StatusBadge";
import { OrderActions } from "./OrderActions";

export const dynamic = "force-dynamic";

export async function generateMetadata({ params }: PageProps<"/[lang]/orders/[number]">): Promise<Metadata> {
  const { lang, number } = await params;
  const dict = getDict(isLocale(lang) ? lang : "ar");
  return { title: t(dict.order.title, { code: orderCode(Number(number)) }), robots: { index: false } };
}

export default async function OrderPage({ params, searchParams }: PageProps<"/[lang]/orders/[number]">) {
  const { lang, number } = await params;
  if (!isLocale(lang)) notFound();
  const dict = getDict(lang);
  const customer = await getCustomer();
  if (!customer) redirect(`/${lang}/login?next=${encodeURIComponent(`/${lang}/orders/${number}`)}`);
  const sp = await searchParams;

  let order = await prisma.order.findFirst({
    where: { number: Number(number) || -1, customerId: customer.id },
    include: { items: true },
  });
  if (!order) notFound();

  // Returning from Moyasar: verify the payment server-side.
  if (order.status === "PENDING_PAYMENT" && order.moyasarInvoiceId && moyasarEnabled()) {
    try {
      const res = await confirmMoyasarPayment(order.id);
      if (res === "paid") order = (await prisma.order.findUnique({ where: { id: order.id }, include: { items: true } }))!;
    } catch (e) {
      console.error("[order-page] payment check failed", e);
    }
  }

  const settings = order.paymentMethod === "BANK_TRANSFER" ? await getSettings() : null;
  const code = orderCode(order.number);
  const progress = orderProgress(order.status);
  const justPlaced = sp.paid === "1" || msSince(order.createdAt) < 10 * 60 * 1000;

  return (
    <div className="mx-auto max-w-3xl space-y-6">
      {justPlaced && order.status !== "PENDING_PAYMENT" && order.status !== "CANCELLED" && (
        <p className="rounded-lg bg-ok/10 p-4 font-medium text-ok">{dict.order.thanks}</p>
      )}
      {sp.payment_error === "1" && order.status === "PENDING_PAYMENT" && (
        <p className="rounded-lg bg-bad/5 p-4 text-bad">{dict.checkout.returnFailed}</p>
      )}

      <div className="flex flex-wrap items-center justify-between gap-3">
        <h1 className="text-2xl font-bold">{t(dict.order.title, { code })}</h1>
        {!progress && <StatusBadge status={order.status} label={dict.order.statuses[order.status]} />}
      </div>

      {progress && (
        <section className="card space-y-4 px-2 py-5 sm:px-5" aria-label={dict.order.progress}>
          {progress.done === 0 && <p className="px-3 text-center font-semibold">{dict.order.statuses[order.status]}</p>}
          <OrderSteps {...progress} dict={dict} />
        </section>
      )}

      <div className="card grid gap-4 p-5 text-sm sm:grid-cols-2">
        <div>
          <p className="text-muted">{dict.order.placedOn}</p>
          <p className="font-medium">{formatDate(order.createdAt, lang, true)}</p>
        </div>
        <div>
          <p className="text-muted">{dict.order.shipTo}</p>
          <p className="font-medium">
            {order.shipName} · <span className="num">{displayPhone(order.shipPhone)}</span>
          </p>
          <p>
            {order.shipCity}
            {order.shipDistrict ? `، ${order.shipDistrict}` : ""} - {order.shipAddress}
          </p>
        </div>
        {order.trackingNumber && (
          <div className="sm:col-span-2">
            <p className="text-muted">{dict.order.tracking}</p>
            <p className="font-medium">
              {order.carrier ? `${order.carrier}: ` : ""}
              <span className="oem">{order.trackingNumber}</span>
            </p>
          </div>
        )}
      </div>

      {order.status === "PENDING_PAYMENT" && moyasarEnabled() && (
        <OrderActions kind="pay" orderNumber={order.number} />
      )}

      {settings && (order.status === "AWAITING_TRANSFER" || order.status === "TRANSFER_SUBMITTED") && (
        <section className="card space-y-4 p-5">
          <h2 className="font-semibold">{dict.order.bankTitle}</h2>
          <dl className="grid gap-3 text-sm sm:grid-cols-2">
            <div>
              <dt className="text-muted">{dict.order.bankName}</dt>
              <dd className="font-medium">{settings.bankName || "—"}</dd>
            </div>
            <div>
              <dt className="text-muted">{dict.order.bankAccountName}</dt>
              <dd className="font-medium">{settings.bankAccountName || "—"}</dd>
            </div>
            <div className="sm:col-span-2">
              <dt className="text-muted">{dict.order.iban}</dt>
              <dd className="oem select-all font-semibold">{settings.bankIban || "—"}</dd>
            </div>
            <div>
              <dt className="text-muted">{dict.order.amount}</dt>
              <dd className="text-lg font-bold">{formatSar(Number(order.total), lang)}</dd>
            </div>
          </dl>
          <p className="rounded-md bg-signal-soft p-3 text-sm">{t(dict.order.bankInstructions, { code })}</p>
          {order.status === "TRANSFER_SUBMITTED" ? (
            <p className="rounded-md bg-ok/10 p-3 text-sm text-ok">{dict.order.receiptUploaded}</p>
          ) : (
            <OrderActions kind="receipt" orderNumber={order.number} />
          )}
        </section>
      )}

      <section className="card">
        <h2 className="border-b border-line p-4 font-semibold">{dict.order.items}</h2>
        <ul className="divide-y divide-line">
          {order.items.map((it) => (
            <li key={it.id} className="flex justify-between gap-4 p-4 text-sm">
              <div>
                <p className="font-medium">{pick(lang, it.nameAr, it.nameEn)}</p>
                <p className="text-xs text-muted">
                  <span className="oem">{it.oemNumber}</span>
                  {it.brand ? ` · ${it.brand}` : ""} · <span className="num">× {it.quantity}</span>
                </p>
              </div>
              <span className="shrink-0 font-medium">{formatSar(Number(it.unitPrice) * it.quantity, lang)}</span>
            </li>
          ))}
        </ul>
        <dl className="space-y-1 border-t border-line p-4 text-sm">
          <div className="flex justify-between">
            <dt className="text-muted">{dict.cart.subtotal}</dt>
            <dd>{formatSar(Number(order.subtotal), lang)}</dd>
          </div>
          <div className="flex justify-between">
            <dt className="text-muted">{dict.cart.shipping}</dt>
            <dd>{Number(order.shippingFee) === 0 ? dict.cart.free : formatSar(Number(order.shippingFee), lang)}</dd>
          </div>
          <div className="flex justify-between text-base font-bold">
            <dt>{dict.cart.total}</dt>
            <dd>{formatSar(Number(order.total), lang)}</dd>
          </div>
          <div className="flex justify-between text-xs text-muted">
            <dt>{dict.cart.vat}</dt>
            <dd>{formatSar(Number(order.vatAmount), lang)}</dd>
          </div>
        </dl>
      </section>
    </div>
  );
}
