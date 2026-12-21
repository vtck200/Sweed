import { prisma } from "@/lib/db";
import { formatDate } from "@/lib/format";
import { PageHeader } from "@/components/admin/ui";
import { Importer } from "./Importer";

export default async function ImportPage() {
  const [suppliers, jobs] = await Promise.all([
    prisma.supplier.findMany({ where: { active: true }, orderBy: { name: "asc" }, select: { id: true, name: true } }),
    prisma.importJob.findMany({ orderBy: { createdAt: "desc" }, take: 15 }),
  ]);
  return (
    <div className="max-w-5xl space-y-6">
      <PageHeader title="استيراد المنتجات من Excel / CSV" />
      <Importer suppliers={suppliers} />
      <section className="card">
        <h2 className="border-b border-line p-4 font-semibold">آخر عمليات الاستيراد</h2>
        <table className="w-full text-sm">
          <thead className="bg-paper text-muted">
            <tr>
              <th className="p-3 text-start font-medium">الملف</th>
              <th className="p-3 text-start font-medium">المورد</th>
              <th className="p-3 text-start font-medium">جديد</th>
              <th className="p-3 text-start font-medium">محدّث</th>
              <th className="p-3 text-start font-medium">متجاهل</th>
              <th className="p-3 text-start font-medium">الحالة</th>
              <th className="p-3 text-start font-medium">التاريخ</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-line">
            {jobs.map((j) => (
              <tr key={j.id}>
                <td className="max-w-48 truncate p-3" dir="ltr">{j.fileName}</td>
                <td className="p-3">{j.supplierName}</td>
                <td className="num p-3 text-ok">{j.created}</td>
                <td className="num p-3">{j.updated}</td>
                <td className="num p-3 text-warn">{j.skipped}</td>
                <td className="p-3">
                  {j.status === "DONE" ? "مكتمل" : j.status === "FAILED" ? "توقف" : `جاري (${j.processedRows}/${j.totalRows})`}
                </td>
                <td className="p-3 text-muted">{formatDate(j.createdAt, "ar", true)}</td>
              </tr>
            ))}
            {jobs.length === 0 && (
              <tr><td colSpan={7} className="p-6 text-center text-muted">لا توجد عمليات سابقة.</td></tr>
            )}
          </tbody>
        </table>
      </section>
    </div>
  );
}
