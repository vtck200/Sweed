import Link from "next/link";
import { daysAgo, formatSar } from "@/lib/format";
import { getDict } from "@/lib/i18n";
import { profitReport, type ProfitRow } from "@/lib/profit";
import { PageHeader, Stat } from "@/components/admin/ui";
import { Pagination } from "@/components/store/Pagination";

const PERIODS = [
  ["30", "آخر 30 يوم"],
  ["90", "آخر 3 شهور"],
  ["365", "آخر سنة"],
  ["all", "الكل"],
] as const;
const PAGE = 50;
const sar = (n: number) => formatSar(n, "ar");

export default async function ProfitsPage({ searchParams }: PageProps<"/admin/profits">) {
  const sp = await searchParams;
  const period = PERIODS.find(([k]) => k === sp.period)?.[0] ?? "30";
  const { suppliers, parts, total } = await profitReport(period === "all" ? null : daysAgo(Number(period)));
  const pages = Math.max(1, Math.ceil(parts.length / PAGE));
  const page = Math.min(pages, Math.max(1, Math.floor(Number(sp.page)) || 1));

  return (
    <div className="space-y-6">
      <PageHeader title="الأرباح" />
      <div className="flex flex-wrap gap-2 text-sm">
        {PERIODS.map(([k, label]) => (
          <Link
            key={k}
            href={`/admin/profits?period=${k}`}
            className={`rounded-full border px-3 py-1 ${period === k ? "border-ink bg-ink text-white" : "border-line bg-card"}`}
          >
            {label}
          </Link>
        ))}
      </div>

      <div className="grid grid-cols-2 gap-3 lg:grid-cols-4">
        <Stat label="المبيعات بدون الضريبة" value={sar(total.net)} />
        <Stat label="تكلفة القطع" value={sar(total.cost)} />
        <Stat label="الربح" value={sar(total.profit)} tone={total.profit < 0 ? "text-bad" : "text-ok"} />
        <Stat label="نسبة الربح من المبيعات" value={total.margin === null ? "—" : `${total.margin}%`} />
      </div>
      <p className="text-sm text-muted">
        محسوبة من الطلبات المدفوعة غير الملغية (<span className="num">{total.orders}</span>). الضريبة (<span className="num">{sar(total.vat)}</span>) مخصومة من المبيعات،
        والشحن ورسوم الدفع ما تدخل في الحساب.
      </p>
      {total.withoutCost > 0 && (
        <p className="rounded-lg border border-amber-300 bg-amber-50 p-3 text-sm text-amber-900">
          فيه <span className="num font-semibold">{total.withoutCost}</span> قطعة انباعت بدون تكلفة مسجلة، فما دخلت في الربح. أضف تكلفة المنتج عشان ينحسب ربح الطلبات الجاية.
        </p>
      )}

      <section className="space-y-3">
        <h2 className="text-lg font-semibold">حسب المورد</h2>
        <ProfitTable rows={suppliers} first="المورد" cell={(r) => r.name ?? "مورد محذوف"} />
      </section>

      <section className="space-y-3">
        <h2 className="text-lg font-semibold">حسب القطعة</h2>
        <ProfitTable
          rows={parts.slice((page - 1) * PAGE, page * PAGE)}
          first="القطعة"
          cell={(r) => (
            <>
              {r.id ? (
                <Link href={`/admin/products/${r.id}`} className="line-clamp-2 hover:underline">{r.name}</Link>
              ) : (
                <span className="line-clamp-2">{r.name}</span>
              )}
              <span className="text-xs text-muted"><span className="oem">{r.oem}</span>{r.brand && ` · ${r.brand}`}</span>
            </>
          )}
        />
        <Pagination page={page} pages={pages} hrefFor={(p) => `/admin/profits?period=${period}&page=${p}`} dict={getDict("ar")} />
      </section>
    </div>
  );
}

function ProfitTable({ rows, first, cell }: { rows: ProfitRow[]; first: string; cell: (r: ProfitRow) => React.ReactNode }) {
  return (
    <div className="card overflow-x-auto">
      <table className="w-full min-w-[720px] text-sm">
        <thead className="border-b border-line bg-paper text-muted">
          <tr>
            {[first, "الكمية", "المبيعات بدون الضريبة", "التكلفة", "الربح", "النسبة"].map((h) => (
              <th key={h} className="p-3 text-start font-medium">{h}</th>
            ))}
          </tr>
        </thead>
        <tbody className="divide-y divide-line">
          {rows.map((r) => (
            <tr key={`${r.id}-${r.oem}-${r.brand}`} className="hover:bg-paper">
              <td className="p-3">{cell(r)}</td>
              <td className="p-3"><span className="num">{r.quantity}</span></td>
              <td className="p-3">{sar(r.net)}</td>
              <td className="p-3">{r.cost > 0 ? sar(r.cost) : "—"}</td>
              <td className={`p-3 font-semibold ${r.profit < 0 ? "text-bad" : ""}`}>
                {r.margin === null ? "—" : sar(r.profit)}
                {r.withoutCost > 0 && <span className="block text-xs font-normal text-warn">{r.withoutCost} بدون تكلفة</span>}
              </td>
              <td className="p-3"><span className="num">{r.margin === null ? "—" : `${r.margin}%`}</span></td>
            </tr>
          ))}
          {rows.length === 0 && (
            <tr><td colSpan={6} className="p-8 text-center text-muted">ما فيه مبيعات في هذي الفترة.</td></tr>
          )}
        </tbody>
      </table>
    </div>
  );
}
