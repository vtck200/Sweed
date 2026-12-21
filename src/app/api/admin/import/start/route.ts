import { prisma } from "@/lib/db";
import { isAdmin } from "@/lib/session";
import { sameOrigin } from "@/lib/rate-limit";
import { cleanString } from "@/lib/text";

export async function POST(req: Request) {
  if (!(await sameOrigin(req)) || !(await isAdmin())) return Response.json({ ok: false }, { status: 403 });
  const body = await req.json().catch(() => null);
  const supplier = await prisma.supplier.findUnique({ where: { id: String(body?.supplierId || "") } });
  if (!supplier) return Response.json({ ok: false, error: "اختر المورد" }, { status: 400 });
  const totalRows = Math.max(0, Math.floor(Number(body?.totalRows) || 0));
  const job = await prisma.importJob.create({
    data: {
      fileName: cleanString(body?.fileName).slice(0, 200) || "file",
      supplierId: supplier.id,
      supplierName: supplier.name,
      status: "RUNNING",
      totalRows,
    },
  });
  return Response.json({ ok: true, jobId: job.id });
}
