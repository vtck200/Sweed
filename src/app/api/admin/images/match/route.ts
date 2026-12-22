import { prisma } from "@/lib/db";
import { isAdmin } from "@/lib/session";
import { sameOrigin } from "@/lib/rate-limit";
import { imageKey } from "@/lib/image-match";

export const maxDuration = 60;

/** For each file name, the part number it contains (the longest one that exists in the store). */
export async function POST(req: Request) {
  if (!(await sameOrigin(req)) || !(await isAdmin())) return Response.json({ ok: false }, { status: 403 });
  const body = await req.json().catch(() => null);
  const names: string[] = Array.isArray(body?.names) ? body.names.slice(0, 200).map((n: unknown) => String(n).slice(0, 400)) : [];
  if (!names.length) return Response.json({ ok: true, matches: [] });
  const rows = await prisma.$queryRawUnsafe<{ i: number; oem: string; number: string; name: string }[]>(
    `SELECT DISTINCT ON (k.i) k.i::int AS i, p."oemNormalized" AS oem, p."oemNumber" AS number, p."nameAr" AS name
     FROM unnest($1::text[]) WITH ORDINALITY AS k(key, i)
     JOIN "Product" p ON length(p."oemNormalized") >= 6 AND strpos(k.key, upper(p."oemNormalized")) > 0
     ORDER BY k.i, length(p."oemNormalized") DESC, p."oemNormalized"`,
    names.map(imageKey),
  );
  const byIndex = new Map(rows.map((r) => [r.i - 1, r]));
  return Response.json({
    ok: true,
    matches: names.map((_, i) => {
      const m = byIndex.get(i);
      return m ? { oem: m.oem, number: m.number, name: m.name } : null;
    }),
  });
}
