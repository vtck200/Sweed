import Link from "next/link";
import { prisma } from "@/lib/db";
import { formatDate } from "@/lib/format";
import { getDict } from "@/lib/i18n";
import { displayPhone, normalizeSaudiMobile } from "@/lib/phone";
import { PageHeader } from "@/components/admin/ui";
import { Pagination } from "@/components/store/Pagination";

const PAGE = 50;

export default async function CustomersPage({ searchParams }: PageProps<"/admin/customers">) {
  const sp = await searchParams;
  const q = typeof sp.q === "string" ? sp.q.trim() : "";
  const page = Math.max(1, Number(sp.page) || 1);
  const phone = q ? normalizeSaudiMobile(q) : null;
  const where = q
    ? { OR: [...(phone ? [{ phone }] : []), { name: { contains: q, mode: "insensitive" as const } }] }
    : {};
  const [customers, total] = await Promise.all([
    prisma.customer.findMany({
      where,
      orderBy: { createdAt: "desc" },
      skip: (page - 1) * PAGE,
      take: PAGE,
      include: { _count: { select: { orders: true } } },
    }),
    prisma.customer.count({ where }),
  ]);
  return (
    <div className="max-w-5xl">
      <PageHeader title={`العملاء (${total})`} />
      <form className="mb-4 flex max-w-md gap-2">
        <input name="q" defaultValue={q} placeholder="الجوال أو الاسم" className="input" />
        <button className="btn-dark">بحث</button>
      </form>
      <div className="card overflow-x-auto">
        <table className="w-full text-sm">
          <thead className="border-b border-line bg-paper text-muted">
            <tr>
              <th className="p-3 text-start font-medium">الجوال</th>
              <th className="p-3 text-start font-medium">الاسم</th>
              <th className="p-3 text-start font-medium">المدينة</th>
              <th className="p-3 text-start font-medium">الطلبات</th>
              <th className="p-3 text-start font-medium">التسجيل</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-line">
            {customers.map((c) => (
              <tr key={c.id}>
                <td className="num p-3">{displayPhone(c.phone)}</td>
                <td className="p-3">{c.name ?? "—"}</td>
                <td className="p-3">{c.city ?? "—"}</td>
                <td className="p-3">
                  {c._count.orders > 0 ? (
                    <Link href={`/admin/orders?q=${displayPhone(c.phone)}`} className="underline">{c._count.orders}</Link>
                  ) : (
                    0
                  )}
                </td>
                <td className="p-3 text-muted">{formatDate(c.createdAt, "ar")}</td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
      <Pagination
        page={page}
        pages={Math.max(1, Math.ceil(total / PAGE))}
        hrefFor={(p) => `/admin/customers?${new URLSearchParams({ ...(q ? { q } : {}), page: String(p) })}`}
        dict={getDict("ar")}
      />
    </div>
  );
}
