import { prisma } from "@/lib/db";
import { isAdmin } from "@/lib/session";
import { sameOrigin } from "@/lib/rate-limit";
import { deactivateMissing } from "@/lib/import";

export async function POST(req: Request) {
  if (!(await sameOrigin(req)) || !(await isAdmin())) return Response.json({ ok: false }, { status: 403 });
  const body = await req.json().catch(() => null);
  const job = await prisma.importJob.findUnique({ where: { id: String(body?.jobId || "") } });
  if (!job) return Response.json({ ok: false }, { status: 400 });
  const failed = body?.failed === true;
  let hidden = 0;
  // Only hide missing products when every row was processed.
  if (!failed && body?.deactivateMissing === true && job.processedRows >= job.totalRows) {
    hidden = (await deactivateMissing(job.supplierId, job.id)).count;
  }
  await prisma.importJob.update({ where: { id: job.id }, data: { status: failed ? "FAILED" : "DONE" } });
  return Response.json({ ok: true, hidden });
}
