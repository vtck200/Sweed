import { prisma } from "@/lib/db";
import { confirmMoyasarPayment } from "@/lib/orders";

// Moyasar notifies us when an invoice is paid. The body is only used to find
// the order; payment is confirmed by fetching the invoice from Moyasar's API.
export async function POST(req: Request) {
  const body = (await req.json().catch(() => null)) as Record<string, unknown> | null;
  const data = (body?.data as Record<string, unknown> | undefined) ?? body ?? {};
  const invoiceId = String(data.invoice_id ?? data.id ?? "");
  const orderId = String((data.metadata as Record<string, unknown> | undefined)?.order_id ?? "");

  const order = await prisma.order.findFirst({
    where: { OR: [...(invoiceId ? [{ moyasarInvoiceId: invoiceId }] : []), ...(orderId ? [{ id: orderId }] : [])] },
    select: { id: true },
  });
  if (!order) return Response.json({ ok: true, ignored: true });
  try {
    const status = await confirmMoyasarPayment(order.id);
    return Response.json({ ok: true, status });
  } catch (e) {
    console.error("[moyasar-callback]", e);
    return Response.json({ ok: false }, { status: 500 });
  }
}
