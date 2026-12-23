import { sanitizeCart } from "@/lib/orders";
import { sameOrigin } from "@/lib/rate-limit";
import { storePath, visitSource } from "@/lib/visit-info";
import { recordVisit, touchVisit } from "@/lib/visits";

const done = () => new Response(null, { status: 204 });

/** Called by VisitTracker. Always quiet: counting visits must never disturb the store. */
export async function POST(req: Request) {
  if (!(await sameOrigin(req))) return new Response(null, { status: 403 });
  try {
    const raw = await req.text();
    if (raw.length > 10_000) return done();
    const body = JSON.parse(raw);
    if (body?.hide === true) {
      await touchVisit();
      return done();
    }
    const path = storePath(body?.path);
    if (!path) return done();
    const host = req.headers.get("x-forwarded-host") || req.headers.get("host") || "";
    await recordVisit({
      path,
      view: body.view === true,
      source: visitSource(String(body.referrer ?? "").slice(0, 500), String(body.utm ?? ""), host),
      cart: sanitizeCart(body.items),
    });
  } catch (e) {
    console.error("[visits] could not record a visit", e);
  }
  return done();
}
