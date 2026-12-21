import { prisma } from "@/lib/db";
import { isAdmin } from "@/lib/session";
import { sameOrigin } from "@/lib/rate-limit";
import { IMPORT_CHUNK_SIZE, importChunk, recordChunk, type MappedRow } from "@/lib/import";

export const maxDuration = 60;

export async function POST(req: Request) {
  if (!(await sameOrigin(req)) || !(await isAdmin())) return Response.json({ ok: false }, { status: 403 });
  const body = await req.json().catch(() => null);
  const job = await prisma.importJob.findUnique({ where: { id: String(body?.jobId || "") } });
  if (!job || job.status !== "RUNNING") return Response.json({ ok: false, error: "عملية الاستيراد غير موجودة" }, { status: 400 });
  const rows = Array.isArray(body?.rows) ? (body.rows as MappedRow[]) : [];
  if (rows.length > IMPORT_CHUNK_SIZE) return Response.json({ ok: false, error: "الدفعة كبيرة" }, { status: 400 });
  try {
    const res = await importChunk(job.supplierId, rows, job.id);
    await recordChunk(job.id, res, rows.length);
    return Response.json({ ok: true, ...res });
  } catch (e) {
    console.error("[import-chunk]", e);
    return Response.json({ ok: false, error: "خطأ في قاعدة البيانات أثناء الحفظ" }, { status: 500 });
  }
}
