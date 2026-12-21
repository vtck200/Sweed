import { clearCustomerSession } from "@/lib/session";
import { sameOrigin } from "@/lib/rate-limit";

export async function POST(req: Request) {
  if (!(await sameOrigin(req))) return new Response(null, { status: 403 });
  await clearCustomerSession();
  return Response.json({ ok: true });
}
