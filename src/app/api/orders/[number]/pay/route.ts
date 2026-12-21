import { prisma } from "@/lib/db";
import { getCustomer } from "@/lib/session";
import { sameOrigin } from "@/lib/rate-limit";
import { createInvoice, fetchInvoice, moyasarEnabled } from "@/lib/moyasar";
import { toHalalas } from "@/lib/pricing";
import { orderCode } from "@/lib/format";
import { siteUrl } from "@/lib/site";

// Re-opens payment for an unpaid card order (reuses the invoice while it is still open).
export async function POST(req: Request, ctx: RouteContext<"/api/orders/[number]/pay">) {
  if (!(await sameOrigin(req))) return new Response(null, { status: 403 });
  const customer = await getCustomer();
  if (!customer) return Response.json({ ok: false }, { status: 401 });
  const { number } = await ctx.params;
  const order = await prisma.order.findFirst({ where: { number: Number(number) || -1, customerId: customer.id } });
  if (!order || order.status !== "PENDING_PAYMENT" || !moyasarEnabled()) {
    return Response.json({ ok: false }, { status: 400 });
  }
  if (order.moyasarInvoiceId) {
    const inv = await fetchInvoice(order.moyasarInvoiceId).catch(() => null);
    if (inv && inv.status === "initiated") return Response.json({ ok: true, redirect: inv.url });
    if (inv && inv.status === "paid") return Response.json({ ok: true, redirect: `/${order.locale}/orders/${order.number}?paid=1` });
  }
  const orderUrl = `${siteUrl(req)}/${order.locale}/orders/${order.number}`;
  const invoice = await createInvoice({
    amountHalalas: toHalalas(Number(order.total)),
    description: `${order.locale === "en" ? "Sweed order" : "طلب سويد"} ${orderCode(order.number)}`,
    successUrl: `${orderUrl}?paid=1`,
    backUrl: orderUrl,
    callbackUrl: `${siteUrl(req)}/api/payments/moyasar/callback`,
    metadata: { order_id: order.id, order_number: String(order.number) },
  });
  await prisma.order.update({ where: { id: order.id }, data: { moyasarInvoiceId: invoice.id } });
  return Response.json({ ok: true, redirect: invoice.url });
}
