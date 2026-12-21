import { prisma } from "@/lib/db";
import { getCustomer } from "@/lib/session";
import { sameOrigin } from "@/lib/rate-limit";
import { allowedType, MAX_UPLOAD_BYTES, saveFile } from "@/lib/storage";

export async function POST(req: Request, ctx: RouteContext<"/api/orders/[number]/receipt">) {
  if (!(await sameOrigin(req))) return new Response(null, { status: 403 });
  const customer = await getCustomer();
  if (!customer) return Response.json({ ok: false }, { status: 401 });
  const { number } = await ctx.params;
  const order = await prisma.order.findFirst({ where: { number: Number(number) || -1, customerId: customer.id } });
  if (!order || order.paymentMethod !== "BANK_TRANSFER" || !["AWAITING_TRANSFER", "TRANSFER_SUBMITTED"].includes(order.status)) {
    return Response.json({ ok: false }, { status: 400 });
  }
  const form = await req.formData().catch(() => null);
  const file = form?.get("file");
  if (!(file instanceof File) || file.size === 0 || file.size > MAX_UPLOAD_BYTES || !allowedType(file.type, true)) {
    return Response.json({ ok: false, error: "receipt" }, { status: 400 });
  }
  const url = await saveFile(file, "receipts");
  await prisma.order.update({
    where: { id: order.id },
    data: {
      transferReceiptUrl: url,
      transferSubmittedAt: new Date(),
      status: "TRANSFER_SUBMITTED",
      events: { create: { type: "receipt", actor: "customer", message: "رفع العميل إيصال التحويل" } },
    },
  });
  return Response.json({ ok: true });
}
