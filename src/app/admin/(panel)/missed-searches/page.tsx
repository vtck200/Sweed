import Link from "next/link";
import { prisma } from "@/lib/db";
import { formatDate } from "@/lib/format";
import { getDict } from "@/lib/i18n";
import { vehicleName } from "@/lib/vehicles";
import { ConfirmButton } from "@/components/admin/ConfirmButton";
import { PageHeader } from "@/components/admin/ui";
import { Pagination } from "@/components/store/Pagination";
import { removeMissedSearch } from "../../actions";

const PAGE = 50;

export default async function MissedSearchesPage({ searchParams }: PageProps<"/admin/missed-searches">) {
  const sp = await searchParams;
  const latest = sp.sort === "latest";
  const total = await prisma.missedSearch.count();
  const pages = Math.max(1, Math.ceil(total / PAGE));
  const page = Math.min(pages, Math.max(1, Math.floor(Number(sp.page)) || 1));
  const rows = await prisma.missedSearch.findMany({
    orderBy: latest ? [{ lastAt: "desc" }, { key: "asc" }] : [{ count: "desc" }, { lastAt: "desc" }, { key: "asc" }],
    skip: (page - 1) * PAGE,
    take: PAGE,
  });
  const storeHref = (r: (typeof rows)[number]) =>
    `/ar/search?${new URLSearchParams({
      ...(r.q ? { q: r.q } : {}),
      ...(r.make ? { make: r.make } : {}),
      ...(r.model ? { model: r.model } : {}),
      ...(r.year ? { year: String(r.year) } : {}),
    })}`;

  return (
    <div className="max-w-5xl">
      <PageHeader title={`بحثوا عنها وما لقوها (${total.toLocaleString("en")})`} />
      <p className="mb-4 text-sm text-muted">قطع وسيارات بحث عنها العملاء وما طلعت لها نتائج. إذا أضفت القطعة، احذفها من القائمة، وترجع تظهر إذا ما لقاها أحد مرة ثانية.</p>
      <div className="mb-4 flex flex-wrap gap-2 text-sm">
        {([["", "الأكثر بحثًا"], ["latest", "الأحدث"]] as const).map(([k, label]) => (
          <Link
            key={k}
            href={`/admin/missed-searches${k ? `?sort=${k}` : ""}`}
            className={`rounded-full border px-3 py-1 ${latest === (k === "latest") ? "border-ink bg-ink text-white" : "border-line bg-card"}`}
          >
            {label}
          </Link>
        ))}
      </div>
      <div className="card overflow-x-auto">
        <table className="w-full min-w-[640px] text-sm">
          <thead className="border-b border-line bg-paper text-muted">
            <tr>
              {["وش كتب العميل", "السيارة", "عدد المرات", "آخر مرة", ""].map((h) => (
                <th key={h} className="p-3 text-start font-medium">{h}</th>
              ))}
            </tr>
          </thead>
          <tbody className="divide-y divide-line">
            {rows.map((r) => (
              <tr key={r.key} className="hover:bg-paper">
                <td className="p-3 font-semibold">
                  <Link href={storeHref(r)} target="_blank" prefetch={false} className="break-words hover:underline">
                    {r.q ? <bdi>{r.q}</bdi> : <span className="font-normal text-muted">كل قطع السيارة</span>}
                  </Link>
                </td>
                <td className="p-3">{r.make ? [vehicleName("ar", r.make, r.model), r.year].filter(Boolean).join(" ") : "—"}</td>
                <td className="p-3"><span className="num">{r.count}</span></td>
                <td className="p-3 text-muted">{formatDate(r.lastAt, "ar", true)}</td>
                <td className="p-3 text-end">
                  <ConfirmButton action={removeMissedSearch.bind(null, r.key)} className="text-sm text-muted hover:text-bad">حذف</ConfirmButton>
                </td>
              </tr>
            ))}
            {rows.length === 0 && (
              <tr><td colSpan={5} className="p-8 text-center text-muted">القائمة فاضية. أول ما يبحث عميل عن شي وما يلقاه، يظهر هنا.</td></tr>
            )}
          </tbody>
        </table>
      </div>
      <Pagination page={page} pages={pages} hrefFor={(p) => `/admin/missed-searches?${new URLSearchParams({ ...(latest ? { sort: "latest" } : {}), page: String(p) })}`} dict={getDict("ar")} />
    </div>
  );
}
