import Link from "next/link";
import { prisma } from "@/lib/db";
import { daysAgo, formatDate, formatSar, orderCode } from "@/lib/format";
import { getDict } from "@/lib/i18n";
import { StatusBadge } from "@/components/StatusBadge";
import { PageHeader, Stat } from "@/components/admin/ui";

export default async function Dashboard() {
  const dict = getDict("ar");
  const since = daysAgo(30);
  const [toFulfil, toReview, processing, products, activeProducts, revenue, recent, suppliers] = await Promise.all([
    prisma.order.count({ where: { status: "PAID" } }),
    prisma.order.count({ where: { status: "TRANSFER_SUBMITTED" } }),
    prisma.order.count({ where: { status: "PROCESSING" } }),
    prisma.product.count(),
    prisma.product.count({ where: { active: true } }),
    prisma.order.aggregate({
      where: { paidAt: { gte: since }, status: { not: "CANCELLED" } },
      _sum: { total: true },
      _count: true,
    }),
    prisma.order.findMany({ orderBy: { createdAt: "desc" }, take: 8, include: { customer: true } }),
    prisma.supplier.count(),
  ]);

  return (
    <div className="space-y-8">
      <PageHeader title="الرئيسية" />
      {(toFulfil > 0 || toReview > 0) && (
        <div className="grid gap-3 md:grid-cols-2">
          {toFulfil > 0 && (
            <Link href="/admin/orders?status=PAID" className="card border-sky-300 bg-sky-50 p-4 hover:border-sky-500">
              <p className="font-semibold text-sky-900">
                <span className="num">{toFulfil}</span> طلب مدفوع ينتظر الطلب من المورد
              </p>
              <p className="mt-1 text-sm text-sky-800">افتح الطلب، اطلب القطع من المورد، وحدّث الحالة.</p>
            </Link>
          )}
          {toReview > 0 && (
            <Link href="/admin/orders?status=TRANSFER_SUBMITTED" className="card border-amber-300 bg-amber-50 p-4 hover:border-amber-500">
              <p className="font-semibold text-amber-900">
                <span className="num">{toReview}</span> تحويل بنكي ينتظر المراجعة
              </p>
              <p className="mt-1 text-sm text-amber-800">راجع الإيصال وأكّد الدفع.</p>
            </Link>
          )}
        </div>
      )}

      <div className="grid grid-cols-2 gap-3 lg:grid-cols-4">
        <Stat label="مبيعات آخر 30 يوم" value={formatSar(Number(revenue._sum.total ?? 0), "ar")} />
        <Stat label="طلبات مدفوعة (30 يوم)" value={revenue._count} />
        <Stat label="قيد التجهيز" value={processing} />
        <Stat label="المنتجات الظاهرة" value={`${activeProducts} / ${products}`} />
      </div>

      {products === 0 && (
        <div className="card space-y-2 p-5">
          <h2 className="font-semibold">ابدأ من هنا</h2>
          <ol className="list-inside list-decimal space-y-1 text-sm text-ink-2">
            <li className={suppliers ? "text-muted line-through" : ""}>
              <Link href="/admin/suppliers" className="underline">أضف مورد</Link>
            </li>
            <li>
              <Link href="/admin/import" className="underline">استورد ملف Excel أو CSV</Link> بمنتجات المورد
            </li>
            <li>
              <Link href="/admin/settings" className="underline">اضبط نسبة الربح والشحن وبيانات البنك</Link>
            </li>
          </ol>
        </div>
      )}

      <section className="card">
        <div className="flex items-center justify-between border-b border-line p-4">
          <h2 className="font-semibold">آخر الطلبات</h2>
          <Link href="/admin/orders" className="text-sm text-signal-dark hover:underline">كل الطلبات</Link>
        </div>
        {recent.length === 0 ? (
          <p className="p-6 text-center text-muted">ما فيه طلبات للحين.</p>
        ) : (
          <table className="w-full text-sm">
            <tbody className="divide-y divide-line">
              {recent.map((o) => (
                <tr key={o.id} className="hover:bg-paper">
                  <td className="p-3">
                    <Link href={`/admin/orders/${o.id}`} className="oem font-semibold hover:underline">{orderCode(o.number)}</Link>
                  </td>
                  <td className="p-3">{o.shipName}</td>
                  <td className="p-3 text-muted">{formatDate(o.createdAt, "ar", true)}</td>
                  <td className="p-3"><StatusBadge status={o.status} label={dict.order.statuses[o.status]} /></td>
                  <td className="p-3 text-end font-semibold">{formatSar(Number(o.total), "ar")}</td>
                </tr>
              ))}
            </tbody>
          </table>
        )}
      </section>
    </div>
  );
}
