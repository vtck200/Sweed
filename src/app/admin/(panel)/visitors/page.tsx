import Link from "next/link";
import { formatDate, requestTime } from "@/lib/format";
import { getDict } from "@/lib/i18n";
import { DEVICE_LABEL, OUTCOME_LABEL, durationLabel, outcomeOf, pageLabel, sourceLabel, type Outcome } from "@/lib/visit-info";
import { PERIODS, visitList, visitReport, visitorCounts, type Period } from "@/lib/visit-report";
import { MAX_VISITS } from "@/lib/visits";
import { PageHeader, Stat } from "@/components/admin/ui";
import { Pagination } from "@/components/store/Pagination";

const PAGE = 50;
const OUTCOMES = ["ordered", "cart", "emptied", "none", "live"] as const satisfies readonly Outcome[];
const OUTCOME_TONE: Record<Outcome, string> = {
  ordered: "bg-emerald-100 text-emerald-800",
  cart: "bg-amber-100 text-amber-800",
  emptied: "bg-gray-100 text-gray-700",
  none: "bg-gray-100 text-gray-700",
  live: "bg-sky-100 text-sky-800",
};
const pct = (part: number, whole: number) => (whole ? `${Math.round((part / whole) * 1000) / 10}%` : "—");
const chip = (active: boolean) => `rounded-full border px-3 py-1 ${active ? "border-ink bg-ink text-white" : "border-line bg-card"}`;

export default async function VisitorsPage({ searchParams }: PageProps<"/admin/visitors">) {
  const sp = await searchParams;
  const period = PERIODS.find((p) => p.key === sp.period) ?? PERIODS[1];
  const outcome = OUTCOMES.find((o) => o === sp.outcome) ?? null;
  const list = sp.view === "list";
  const now = requestTime();
  const counts = await visitorCounts(now);
  const href = (q: { period?: string; view?: string; outcome?: string | null; page?: number }) => {
    const next = { period: period.key as string, view: list ? "list" : "", outcome: outcome as string | null, ...q };
    return `/admin/visitors?${new URLSearchParams(
      Object.entries(next).flatMap(([k, v]) => (v ? [[k, String(v)]] : [])),
    )}`;
  };

  return (
    <div className="space-y-6">
      <PageHeader title="الزوار" />
      <div className="grid grid-cols-2 gap-3 lg:grid-cols-4">
        <Stat label="زوار اليوم" value={counts.today} />
        <Stat label="زوار هذا الأسبوع" value={counts.week} />
        <Stat label="أمس" value={counts.yesterday} />
        <Stat label="الأسبوع الماضي" value={counts.lastWeek} />
      </div>
      <p className="text-sm text-muted">
        في الموقع آخر 5 دقايق: <span className="num font-semibold text-ink">{counts.now}</span>. الزائر ينحسب مرة وحدة حتى لو دخل أكثر من مرة: زيارات
        اليوم <span className="num">{counts.todayVisits}</span>، وزيارات الأسبوع <span className="num">{counts.weekVisits}</span>. الأسبوع يبدأ يوم الأحد.
      </p>

      <div className="flex flex-wrap items-center gap-2 border-b border-line text-sm">
        {([["", "التقارير"], ["list", "قائمة الزيارات"]] as const).map(([view, label]) => (
          <Link
            key={view}
            href={href({ view, outcome: null })}
            className={`-mb-px border-b-2 px-3 py-2 font-semibold ${list === (view === "list") ? "border-signal" : "border-transparent text-muted"}`}
          >
            {label}
          </Link>
        ))}
      </div>
      <div className="flex flex-wrap gap-2 text-sm">
        {PERIODS.map((p) => (
          <Link key={p.key} href={href({ period: p.key })} className={chip(p === period)}>
            {p.label}
          </Link>
        ))}
      </div>

      {list ? (
        <VisitTable period={period} outcome={outcome} page={Number(sp.page)} now={now} href={href} />
      ) : (
        <Report period={period} now={now} href={href} />
      )}
    </div>
  );
}

type Href = (q: { outcome?: string | null; view?: string; page?: number }) => string;

async function Report({ period, now, href }: { period: Period; now: Date; href: Href }) {
  const r = await visitReport(period, now);
  const t = r.totals;
  if (!t.visits) {
    return <p className="card p-8 text-center text-muted">ما فيه زيارات في هذي الفترة. أول ما يدخل أحد المتجر يظهر هنا.</p>;
  }
  const outcomes: Record<Outcome, number> = { ordered: t.ordered, cart: t.leftCart, emptied: t.emptied, none: t.leftNone, live: t.live };
  const steps = [
    ["دخل الموقع", t.visits],
    ["فتح صفحة قطعة", t.product],
    ["حط بالسلة", t.cart],
    ["وصل لصفحة الدفع", t.checkout],
    ["أرسل الطلب", t.ordered],
  ] as const;

  return (
    <>
      {r.stored >= MAX_VISITS && (
        <p className="rounded-lg border border-amber-300 bg-amber-50 p-3 text-sm text-amber-900">
          وصل سجل الزيارات للحد الأعلى، والزيارات الجديدة ما تنحسب. ممكن يكون السبب زيارات وهمية.
        </p>
      )}
      <section className="card p-4">
        <h2 className="font-semibold">
          {period.key === "today" ? "الزوار حسب الساعة" : period.days > 30 ? "الزوار حسب الأسبوع" : "الزوار حسب اليوم"}
        </h2>
        <p className="text-sm text-muted">
          <span className="num">{t.visitors}</span> زائر و <span className="num">{t.visits}</span> زيارة في الفترة.
          {r.firstAt && ` التسجيل بدأ ${formatDate(r.firstAt, "ar")}.`}
        </p>
        <Columns period={period} series={r.series} />
      </section>

      <section className="space-y-3">
        <h2 className="text-lg font-semibold">كيف انتهت الزيارات</h2>
        <div className="grid grid-cols-2 gap-3 lg:grid-cols-5">
          {OUTCOMES.map((o) => (
            <Link key={o} href={href({ view: "list", outcome: o })} className="card p-4 hover:border-ink/30">
              <p className="text-sm text-muted">{OUTCOME_LABEL[o]}</p>
              <p className="num mt-1 text-2xl font-bold">{outcomes[o]}</p>
              <p className="num text-sm text-muted">{pct(outcomes[o], t.visits)}</p>
            </Link>
          ))}
        </div>
      </section>

      <div className="grid gap-6 xl:grid-cols-2">
        <Bars title="الطريق من الدخول إلى الطلب" rows={steps.map(([label, n]) => ({ label, n, note: pct(n, t.visits) }))} max={t.visits} />
        <Bars
          title="من وين جوا"
          rows={r.sources.map((s) => ({ label: sourceLabel(s.key), n: s.visits, note: s.ordered ? `${s.ordered} طلب` : "" }))}
          max={r.sources[0].visits}
        />
        <PartTable
          title="أكثر القطع مشاهدة"
          heads={["زوار شافوها", "حطوها بالسلة", "طلبوها"]}
          rows={r.mostViewed.map((p) => ({ ...p, cells: [p.viewers, p.carted, p.ordered] }))}
        />
        <PartTable
          title="انحطت بالسلة وما انطلبت"
          heads={["زوار تركوها", "حطوها بالسلة", "طلبوها"]}
          rows={r.abandoned.map((p) => ({ ...p, cells: [p.abandoned, p.carted, p.ordered] }))}
        />
        <Bars
          title="نوع الجهاز"
          rows={r.devices.map((d) => ({ label: DEVICE_LABEL[d.key] ?? d.key, n: d.visits, note: pct(d.visits, t.visits) }))}
          max={r.devices[0].visits}
        />
      </div>
    </>
  );
}

const short = (d: Date, options: Intl.DateTimeFormatOptions) =>
  new Intl.DateTimeFormat("ar-SA-u-ca-gregory-nu-latn", { timeZone: "Asia/Riyadh", ...options }).format(d);

function Columns({ period, series }: { period: Period; series: { at: Date; visitors: number }[] }) {
  const max = Math.max(1, ...series.map((s) => s.visitors));
  const every = Math.ceil(series.length / 8);
  const name = (at: Date) =>
    period.key === "today" ? short(at, { hour: "numeric" }) : period.days === 7 ? short(at, { weekday: "long" }) : short(at, { day: "numeric", month: "short" });
  const full = (at: Date) =>
    period.key === "today" ? name(at) : `${period.days > 30 ? "أسبوع يبدأ " : ""}${short(at, { weekday: "long", day: "numeric", month: "long" })}`;
  return (
    <>
      <div className="mt-6 flex h-44 items-end gap-0.5 border-b border-line" aria-hidden>
        {series.map((s) => (
          <div key={s.at.getTime()} className="group relative flex h-full min-w-0 flex-1 flex-col items-center justify-end hover:bg-paper">
            {(series.length <= 7 || s.visitors === max) && s.visitors > 0 && (
              <span className="num mb-1 text-xs text-ink-2">{s.visitors}</span>
            )}
            <span
              className="w-full max-w-6 shrink-0 rounded-t bg-signal"
              style={{ height: s.visitors ? `max(2px, ${(s.visitors / max) * 85}%)` : 0 }}
            />
            <span className="pointer-events-none absolute bottom-full z-10 mb-1 hidden whitespace-nowrap rounded-md bg-ink px-2 py-1 text-xs text-white group-hover:block">
              {full(s.at)}: <span className="num font-semibold">{s.visitors}</span>
            </span>
          </div>
        ))}
      </div>
      <div className="mt-1 flex gap-0.5 text-xs text-muted" aria-hidden>
        {series.map((s, i) => (
          <span key={s.at.getTime()} className="flex min-w-0 flex-1 justify-center">
            <span className="whitespace-nowrap">{i % every === 0 ? name(s.at) : ""}</span>
          </span>
        ))}
      </div>
      <details className="mt-3 text-sm">
        <summary className="cursor-pointer text-muted">الأرقام في جدول</summary>
        <table className="mt-2 w-full max-w-sm">
          <tbody className="divide-y divide-line">
            {series.map((s) => (
              <tr key={s.at.getTime()}>
                <th className="py-1 text-start font-normal">{full(s.at)}</th>
                <td className="py-1 text-end"><span className="num">{s.visitors}</span></td>
              </tr>
            ))}
          </tbody>
        </table>
      </details>
    </>
  );
}

function Bars({ title, rows, max }: { title: string; rows: { label: string; n: number; note: string }[]; max: number }) {
  return (
    <section className="card p-4">
      <h2 className="mb-3 font-semibold">{title}</h2>
      <ul className="space-y-3 text-sm">
        {rows.map((r) => (
          <li key={r.label}>
            <div className="mb-1 flex justify-between gap-3">
              <bdi className="min-w-0 truncate">{r.label}</bdi>
              <span className="shrink-0">
                <span className="num font-semibold">{r.n}</span> {r.note && <span className="text-muted">({r.note})</span>}
              </span>
            </div>
            <div className="h-2 rounded-e bg-paper">
              <div className="h-2 rounded-e bg-signal" style={{ width: `${(r.n / max) * 100}%` }} />
            </div>
          </li>
        ))}
      </ul>
    </section>
  );
}

function PartTable({ title, heads, rows }: { title: string; heads: string[]; rows: { id: string; name: string; oem: string; cells: number[] }[] }) {
  return (
    <section className="card overflow-x-auto">
      <h2 className="p-4 pb-3 font-semibold">{title}</h2>
      <table className="w-full text-sm">
        <thead className="border-y border-line bg-paper text-muted">
          <tr>
            {["القطعة", ...heads].map((h) => (
              <th key={h} className="p-3 text-start font-medium">{h}</th>
            ))}
          </tr>
        </thead>
        <tbody className="divide-y divide-line">
          {rows.map((r) => (
            <tr key={r.id} className="hover:bg-paper">
              <td className="p-3">
                <Link href={`/admin/products/${r.id}`} className="line-clamp-2 hover:underline">{r.name}</Link>
                <span className="oem text-xs text-muted">{r.oem}</span>
              </td>
              {r.cells.map((n, i) => (
                <td key={heads[i]} className={`p-3 ${i === 0 ? "font-semibold" : ""}`}><span className="num">{n}</span></td>
              ))}
            </tr>
          ))}
          {rows.length === 0 && (
            <tr><td colSpan={heads.length + 1} className="p-6 text-center text-muted">ما فيه قطع في هذي الفترة.</td></tr>
          )}
        </tbody>
      </table>
    </section>
  );
}

async function VisitTable({ period, outcome, page, now, href }: { period: Period; outcome: Outcome | null; page: number; now: Date; href: Href }) {
  const dict = getDict("ar");
  const { rows, total, pages, page: current } = await visitList(period, outcome, page, PAGE, now);
  const names = (parts: (typeof rows)[number]["parts"]) => parts.map((p) => p.product.nameAr).join("، ");
  return (
    <div>
      <div className="mb-4 flex flex-wrap gap-2 text-sm">
        <Link href={href({ outcome: null })} className={chip(!outcome)}>الكل</Link>
        {OUTCOMES.map((o) => (
          <Link key={o} href={href({ outcome: o })} className={chip(o === outcome)}>{OUTCOME_LABEL[o]}</Link>
        ))}
      </div>
      <p className="mb-3 text-sm text-muted"><span className="num">{total}</span> زيارة. الزيارة تنتهي بعد 30 دقيقة بدون حركة.</p>
      <div className="card overflow-x-auto">
        <table className="w-full min-w-[860px] text-sm">
          <thead className="border-b border-line bg-paper text-muted">
            <tr>
              {["وقت الدخول", "النتيجة", "القطع", "جاء من", "المدة", "آخر صفحة"].map((h) => (
                <th key={h} className="p-3 text-start font-medium">{h}</th>
              ))}
            </tr>
          </thead>
          <tbody className="divide-y divide-line">
            {rows.map((v) => {
              const o = outcomeOf(v, now);
              const inCart = v.parts.filter((p) => p.inCart);
              const seen = v.parts.filter((p) => p.views > 0 && !p.inCart);
              return (
                <tr key={v.id} className="align-top hover:bg-paper">
                  <td className="whitespace-nowrap p-3">
                    {formatDate(v.startedAt, "ar", true)}
                    <span className="block text-xs text-muted">{v.nth === 1 ? "زائر جديد" : <>زيارته رقم <span className="num">{v.nth}</span></>}</span>
                  </td>
                  <td className="p-3">
                    <span className={`inline-block whitespace-nowrap rounded-full px-3 py-1 text-xs font-semibold ${OUTCOME_TONE[o]}`}>{OUTCOME_LABEL[o]}</span>
                    {v.order && (
                      <Link href={`/admin/orders/${v.order.id}`} className="mt-1 block text-xs hover:underline">
                        <span className="num">SW-{v.order.number}</span> · {dict.order.statuses[v.order.status]}
                      </Link>
                    )}
                  </td>
                  <td className="max-w-xs p-3">
                    {inCart.length > 0 && <p className="line-clamp-2"><span className="font-semibold">في السلة:</span> {names(inCart)}</p>}
                    {seen.length > 0 && <p className="line-clamp-2 text-muted">شاف: {names(seen)}</p>}
                    {!inCart.length && !seen.length && <span className="text-muted">ما فتح قطعة</span>}
                  </td>
                  <td className="p-3">
                    <bdi>{sourceLabel(v.source)}</bdi>
                    <span className="block text-xs text-muted">{DEVICE_LABEL[v.device] ?? v.device}</span>
                  </td>
                  <td className="whitespace-nowrap p-3">
                    {durationLabel(v.lastAt.getTime() - v.startedAt.getTime())}
                    <span className="block text-xs text-muted">الصفحات: <span className="num">{v.pages}</span></span>
                  </td>
                  <td className="p-3">{pageLabel(v.lastPath)}</td>
                </tr>
              );
            })}
            {rows.length === 0 && (
              <tr><td colSpan={6} className="p-8 text-center text-muted">ما فيه زيارات من هذا النوع في هذي الفترة.</td></tr>
            )}
          </tbody>
        </table>
      </div>
      <Pagination page={current} pages={pages} hrefFor={(p) => href({ page: p })} dict={dict} />
    </div>
  );
}
