import { prisma } from "@/lib/db";
import { getCustomer } from "@/lib/session";
import { sameOrigin } from "@/lib/rate-limit";
import { cleanString } from "@/lib/text";

export async function POST(req: Request) {
  if (!(await sameOrigin(req))) return new Response(null, { status: 403 });
  const customer = await getCustomer();
  if (!customer) return Response.json({ ok: false }, { status: 401 });
  const body = await req.json().catch(() => null);
  const email = cleanString(body?.email).slice(0, 200);
  await prisma.customer.update({
    where: { id: customer.id },
    data: {
      name: cleanString(body?.name).slice(0, 120) || null,
      email: /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email) ? email : null,
    },
  });
  return Response.json({ ok: true });
}
