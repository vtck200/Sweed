import Link from "next/link";
import type { Prisma } from "@/generated/prisma/client";
import type { OrderStatus } from "@/generated/prisma/enums";
import { prisma } from "@/lib/db";
import { formatDate, formatSar, orderCode, parseOrderCode } from "@/lib/format";
import { getDict } from "@/lib/i18n";
import { normalizeSaudiMobile } from "@/lib/phone";
import { StatusBadge } from "@/components/StatusBadge";
import { PageHeader } from "@/components/admin/ui";
import { Pagination } from "@/components/store/Pagination";

const STATUSES: OrderStatus[] = ["PAID", "TRANSFER_SUBMITTED", "PROCESSING", "SHIPPED", "DELIVERED", "AWAITING_TRANSFER", "PENDING_PAYMENT", "CANCELLED"];
const PAGE = 30;

export default async function OrdersPage({ searchParams }: PageProps<"/admin/orders">) {
  const sp = await searchParams;
  const dict = getDict("ar");
  const status = STATUSES.find((s) => s === sp.status);
  const q = typeof sp.q === "string" ? sp.q.trim() : "";
  const page = Math.max(1, Number(sp.page) || 1);

  const where: Prisma.OrderWhereInput = {};
  if (status) where.status = status;
  if (q) {
    const num = parseOrderCode(q);
    const phone = normalizeSaudiMobile(q);
    where.OR = [
      ...(num ? [{ number: num }] : []),
      ...(phone ? [{ shipPhone: phone }, { customer: { phone } }] : []),
      { shipName: { contains: q, mode: "insensitive" } },
    ];
  }
  const [orders, total, counts] = await Promise.all([
    prisma.order.findMany({
      where,
      orderBy: { createdAt: "desc" },
      skip: (page - 1) * PAGE,
      take: PAGE,
      include: { _count: { select: { items: true } } },
    }),
    prisma.order.count({ where }),
    prisma.order.groupBy({ by: ["status"], _count: true }),
  ]);
  const countOf = (s: OrderStatus) => counts.find((c) => c.status === s)?._count ?? 0;
  const href = (p: number) => `/admin/orders?${new URLSearchParams({ ...(status ? { status } : {}), ...(q ? { q } : {}), page: String(p) })}`;

  return (
    <div>
      <PageHeader title="الطلبات" />
      <div className="mb-4 flex flex-wrap gap-2 text-sm">
        <Link href="/admin/orders" className={`rounded-full border px-3 py-1 ${!status ? "border-ink bg-ink text-white" : "border-line bg-card"}`}>
          الكل
        </Link>
        {STATUSES.map((s) => (
          <Link
            key={s}
            href={`/admin/orders?status=${s}`}
            className={`rounded-full border px-3 py-1 ${status === s ? "border-ink bg-ink text-white" : "border-line bg-card"}`}
          >
            {dict.order.statuses[s]} <span className="num opacity-60">({countOf(s)})</span>
          </Link>
        ))}
      </div>
      <form className="mb-4 flex max-w-md gap-2">
        {status && <input type="hidden" name="status" value={status} />}
        <input name="q" defaultValue={q} className="input" placeholder="رقم الطلب، الجوال أو الاسم" />
        <button className="btn-dark">بحث</button>
      </form>

      <div className="card overflow-x-auto">
        <table className="w-full min-w-[720px] text-sm">
          <thead className="border-b border-line bg-paper text-start text-muted">
            <tr>
              <th className="p-3 text-start font-medium">الطلب</th>
              <th className="p-3 text-start font-medium">العميل</th>
              <th className="p-3 text-start font-medium">المدينة</th>
              <th className="p-3 text-start font-medium">الدفع</th>
              <th className="p-3 text-start font-medium">التاريخ</th>
              <th className="p-3 text-start font-medium">الحالة</th>
              <th className="p-3 text-end font-medium">الإجمالي</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-line">
            {orders.map((o) => (
              <tr key={o.id} className="hover:bg-paper">
                <td className="p-3">
                  <Link href={`/admin/orders/${o.id}`} className="oem font-semibold text-signal-dark hover:underline">
                    {orderCode(o.number)}
                  </Link>
                  <span className="num ms-2 text-xs text-muted">({o._count.items})</span>
                </td>
                <td className="p-3">{o.shipName}</td>
                <td className="p-3">{o.shipCity}</td>
                <td className="p-3">{o.paymentMethod === "MOYASAR" ? "بطاقة" : "تحويل"}</td>
                <td className="p-3 text-muted">{formatDate(o.createdAt, "ar", true)}</td>
                <td className="p-3"><StatusBadge status={o.status} label={dict.order.statuses[o.status]} /></td>
                <td className="p-3 text-end font-semibold">{formatSar(Number(o.total), "ar")}</td>
              </tr>
            ))}
            {orders.length === 0 && (
              <tr>
                <td colSpan={7} className="p-8 text-center text-muted">لا توجد طلبات.</td>
              </tr>
            )}
          </tbody>
        </table>
      </div>
      <Pagination page={page} pages={Math.max(1, Math.ceil(total / PAGE))} hrefFor={href} dict={dict} />
    </div>
  );
}
