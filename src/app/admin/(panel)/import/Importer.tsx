"use client";
import { useMemo, useRef, useState } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { autoMap, FIELDS, TEMPLATE_HEADERS, TEMPLATE_ROWS, type FieldKey } from "./columns";

const CHUNK = 500;
type Parsed = { headers: string[]; rows: unknown[][] };
type Result = { created: number; updated: number; drafts: number; skipped: number; hidden: number; errors: { row: number; message: string }[] };

async function parseCsv(file: File): Promise<unknown[][]> {
  const Papa = (await import("papaparse")).default;
  const buf = await file.arrayBuffer();
  let text = new TextDecoder("utf-8").decode(buf);
  // Excel often saves Arabic CSV as Windows-1256.
  if ((text.match(/\uFFFD/g) || []).length > 5) text = new TextDecoder("windows-1256").decode(buf);
  const res = Papa.parse<unknown[]>(text.replace(/^\uFEFF/, ""), { skipEmptyLines: "greedy" });
  return res.data;
}

async function parseXlsx(file: File): Promise<unknown[][]> {
  const { readSheet } = await import("read-excel-file/universal-single-thread");
  return (await readSheet(file)) as unknown[][];
}

function splitHeader(all: unknown[][]): Parsed {
  const rows = all.filter((r) => Array.isArray(r) && r.some((c) => c !== null && c !== undefined && String(c).trim() !== ""));
  const headerIdx = rows.findIndex((r) => r.filter((c) => c !== null && String(c).trim() !== "").length >= 2);
  const header = (rows[headerIdx] ?? []).map((c, i) => (c === null || c === undefined || String(c).trim() === "" ? `عمود ${i + 1}` : String(c).trim()));
  return { headers: header, rows: rows.slice(headerIdx + 1) };
}

function downloadTemplate() {
  const esc = (v: string) => (/[",\n]/.test(v) ? `"${v.replace(/"/g, '""')}"` : v);
  const csv = "\uFEFF" + [TEMPLATE_HEADERS, ...TEMPLATE_ROWS].map((r) => r.map(esc).join(",")).join("\r\n");
  const a = document.createElement("a");
  a.href = URL.createObjectURL(new Blob([csv], { type: "text/csv;charset=utf-8" }));
  a.download = "sweed-import-template.csv";
  a.click();
}

export function Importer({ suppliers }: { suppliers: { id: string; name: string }[] }) {
  const [supplierId, setSupplierId] = useState(suppliers.length === 1 ? suppliers[0].id : "");
  const [fileName, setFileName] = useState("");
  const [parsed, setParsed] = useState<Parsed | null>(null);
  const [map, setMap] = useState<Partial<Record<FieldKey, number>>>({});
  const [hideMissing, setHideMissing] = useState(false);
  const [phase, setPhase] = useState<"idle" | "parsing" | "ready" | "running" | "done">("idle");
  const [progress, setProgress] = useState(0);
  const [error, setError] = useState<string | null>(null);
  const [result, setResult] = useState<Result | null>(null);
  const stopRef = useRef(false);
  const router = useRouter();

  const missing = FIELDS.filter((f) => f.required && map[f.key] === undefined).map((f) => f.label);
  const noName = map.nameAr === undefined && map.nameEn === undefined;
  const canStart = !!parsed && !!supplierId && missing.length === 0 && !noName && phase === "ready";

  const mapped = useMemo(() => {
    if (!parsed) return [];
    return parsed.rows.map((r, i) => {
      const o: Record<string, unknown> = { row: i + 2 };
      for (const f of FIELDS) if (map[f.key] !== undefined) o[f.key] = r[map[f.key]!] ?? null;
      return o;
    });
  }, [parsed, map]);

  async function onFile(file: File) {
    setError(null);
    setResult(null);
    setParsed(null);
    setFileName(file.name);
    setPhase("parsing");
    try {
      const all = /\.xlsx$/i.test(file.name) ? await parseXlsx(file) : /\.(csv|txt)$/i.test(file.name) ? await parseCsv(file) : null;
      if (!all) throw new Error("نوع الملف غير مدعوم. استخدم .xlsx أو .csv (ملفات .xls القديمة: احفظها كـ xlsx من Excel).");
      const p = splitHeader(all);
      if (!p.rows.length) throw new Error("الملف فاضي أو ما فيه صفوف بعد العناوين.");
      setParsed(p);
      setMap(autoMap(p.headers, p.rows.slice(0, 30)));
      setPhase("ready");
    } catch (e) {
      setError(e instanceof Error ? e.message : "تعذر قراءة الملف");
      setPhase("idle");
    }
  }

  async function post(url: string, body: unknown) {
    for (let attempt = 0; attempt < 3; attempt++) {
      try {
        const res = await fetch(url, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) });
        const json = await res.json();
        if (res.ok && json.ok) return json;
        if (res.status < 500) throw new Error(json.error || `خطأ ${res.status}`);
      } catch (e) {
        if (attempt === 2) throw e;
      }
      await new Promise((r) => setTimeout(r, 1500 * (attempt + 1)));
    }
    throw new Error("تعذر الاتصال بالخادم");
  }

  async function start() {
    if (!parsed) return;
    stopRef.current = false;
    setPhase("running");
    setProgress(0);
    setError(null);
    const total: Result = { created: 0, updated: 0, drafts: 0, skipped: 0, hidden: 0, errors: [] };
    let jobId = "";
    try {
      jobId = (await post("/api/admin/import/start", { supplierId, fileName, totalRows: mapped.length })).jobId;
      for (let i = 0; i < mapped.length; i += CHUNK) {
        if (stopRef.current) throw new Error("تم إيقاف الاستيراد");
        const res = await post("/api/admin/import/chunk", { jobId, rows: mapped.slice(i, i + CHUNK) });
        total.created += res.created;
        total.updated += res.updated;
        total.drafts += res.drafts;
        total.skipped += res.skipped;
        total.errors.push(...res.errors);
        setProgress(Math.min(mapped.length, i + CHUNK));
        setResult({ ...total });
      }
      const fin = await post("/api/admin/import/finish", { jobId, deactivateMissing: hideMissing });
      total.hidden = fin.hidden ?? 0;
      setResult({ ...total });
      setPhase("done");
      router.refresh();
    } catch (e) {
      setError(e instanceof Error ? e.message : "توقف الاستيراد");
      if (jobId) await post("/api/admin/import/finish", { jobId, failed: true }).catch(() => {});
      setPhase("done");
    }
  }

  if (suppliers.length === 0) {
    return (
      <p className="card p-5">
        أضف مورد أول من <Link href="/admin/suppliers" className="underline">صفحة الموردين</Link>، وبعدها استورد ملفه.
      </p>
    );
  }

  return (
    <div className="space-y-6">
      <section className="card space-y-4 p-5">
        <div className="flex flex-wrap items-start justify-between gap-3">
          <div className="space-y-1 text-sm text-ink-2">
            <p>
              ارفع ملف المورد بصيغة <b>xlsx</b> أو <b>csv</b>. الأعمدة المطلوبة: رقم القطعة، اسم القطعة، سعر التكلفة. الملفات الكبيرة تنرفع على دفعات من {CHUNK} صف.
            </p>
            <p className="text-muted">
              المنتج يتعرف بالمورد + كود المورد (أو رقم القطعة إذا ما فيه كود). إذا رفعت نفس الملف مرة ثانية تتحدث الأسعار والكميات بدل ما تتكرر المنتجات.
            </p>
          </div>
          <button type="button" className="btn-ghost text-xs" onClick={downloadTemplate}>
            تحميل نموذج CSV
          </button>
        </div>
        <div className="grid gap-4 md:grid-cols-2">
          <div>
            <label className="label" htmlFor="sup">المورد</label>
            <select id="sup" className="input" value={supplierId} onChange={(e) => setSupplierId(e.target.value)} disabled={phase === "running"}>
              <option value="">اختر المورد</option>
              {suppliers.map((s) => <option key={s.id} value={s.id}>{s.name}</option>)}
            </select>
          </div>
          <div>
            <label className="label" htmlFor="file">الملف</label>
            <input
              id="file"
              type="file"
              accept=".xlsx,.csv,.txt"
              className="input file:me-3 file:rounded file:border-0 file:bg-ink file:px-3 file:py-1 file:text-white"
              disabled={phase === "running"}
              onChange={(e) => e.target.files?.[0] && onFile(e.target.files[0])}
            />
          </div>
        </div>
        {phase === "parsing" && <p className="text-sm text-muted">جاري قراءة الملف…</p>}
        {error && <p className="rounded-md bg-bad/5 p-3 text-sm text-bad">{error}</p>}
      </section>

      {parsed && (
        <section className="card space-y-4 p-5">
          <h2 className="font-semibold">
            ربط الأعمدة <span className="num text-sm font-normal text-muted">({parsed.rows.length.toLocaleString("en")} صف)</span>
          </h2>
          <div className="grid gap-3 md:grid-cols-3">
            {FIELDS.map((f) => (
              <div key={f.key}>
                <label className="label text-xs" htmlFor={`m-${f.key}`}>
                  {f.label} {f.required && <span className="text-bad">*</span>}
                </label>
                <select
                  id={`m-${f.key}`}
                  className="input py-2"
                  value={map[f.key] ?? ""}
                  disabled={phase === "running"}
                  onChange={(e) =>
                    setMap((m) => {
                      const next = { ...m };
                      if (e.target.value === "") delete next[f.key];
                      else next[f.key] = Number(e.target.value);
                      return next;
                    })
                  }
                >
                  <option value="">— لا يوجد —</option>
                  {parsed.headers.map((h, i) => <option key={i} value={i}>{h}</option>)}
                </select>
              </div>
            ))}
          </div>
          {(missing.length > 0 || noName) && (
            <p className="text-sm text-bad">
              حدد: {[...missing, ...(noName ? ["اسم القطعة (عربي أو إنجليزي)"] : [])].join("، ")}
            </p>
          )}

          {map.cost === undefined && map.sellPrice === undefined && missing.length === 0 && !noName && (
            <p className="text-sm text-warn">الملف ما فيه أسعار. القطع الجديدة بتنضاف مخفية، وتظهر للعملاء إذا استوردت الملف مرة ثانية وفيه الأسعار.</p>
          )}

          <div className="overflow-x-auto rounded-lg border border-line">
            <table className="w-full min-w-[640px] text-xs">
              <thead className="bg-paper text-muted">
                <tr>
                  {FIELDS.filter((f) => map[f.key] !== undefined).map((f) => (
                    <th key={f.key} className="p-2 text-start font-medium">{f.label}</th>
                  ))}
                </tr>
              </thead>
              <tbody className="divide-y divide-line">
                {mapped.slice(0, 5).map((r, i) => (
                  <tr key={i}>
                    {FIELDS.filter((f) => map[f.key] !== undefined).map((f) => (
                      <td key={f.key} className="max-w-48 truncate p-2">{String(r[f.key] ?? "")}</td>
                    ))}
                  </tr>
                ))}
              </tbody>
            </table>
          </div>

          <label className="flex items-start gap-2 text-sm">
            <input type="checkbox" className="mt-1 h-4 w-4 accent-signal" checked={hideMissing} onChange={(e) => setHideMissing(e.target.checked)} disabled={phase === "running"} />
            <span>
              إخفاء منتجات هذا المورد اللي مو موجودة في الملف
              <span className="block text-xs text-muted">استخدمه إذا الملف هو القائمة الكاملة للمورد (القطع المتوقفة تختفي من المتجر).</span>
            </span>
          </label>

          <div className="flex flex-wrap items-center gap-3">
            <button className="btn-primary" disabled={!canStart} onClick={start}>
              بدء الاستيراد
            </button>
            {phase === "running" && (
              <button className="btn-ghost" onClick={() => (stopRef.current = true)}>
                إيقاف
              </button>
            )}
          </div>

          {(phase === "running" || phase === "done") && (
            <div className="space-y-2">
              <div className="h-3 overflow-hidden rounded-full bg-paper">
                <div className="h-full bg-signal transition-all" style={{ width: `${(progress / Math.max(1, mapped.length)) * 100}%` }} />
              </div>
              <p className="num text-sm text-muted">
                {progress.toLocaleString("en")} / {mapped.length.toLocaleString("en")}
              </p>
            </div>
          )}
        </section>
      )}

      {result && (
        <section className="card space-y-3 p-5">
          <h2 className="font-semibold">{phase === "done" && !error ? "اكتمل الاستيراد ✓" : "النتيجة حتى الآن"}</h2>
          <div className="flex flex-wrap gap-6 text-sm">
            <span>جديد: <b className="num text-ok">{result.created}</b></span>
            <span>محدّث: <b className="num">{result.updated}</b></span>
            <span>متجاهل: <b className="num text-warn">{result.skipped}</b></span>
            {result.drafts > 0 && <span>مخفية لأنها بدون سعر: <b className="num text-warn">{result.drafts}</b></span>}
            {result.hidden > 0 && <span>مخفي (غير موجود في الملف): <b className="num">{result.hidden}</b></span>}
          </div>
          {result.errors.length > 0 && (
            <details className="text-sm">
              <summary className="cursor-pointer text-warn">ملاحظات على الصفوف ({result.errors.length})</summary>
              <ul className="mt-2 max-h-64 space-y-1 overflow-y-auto">
                {result.errors.slice(0, 500).map((e, i) => (
                  <li key={i}>صف <span className="num">{e.row}</span>: {e.message}</li>
                ))}
              </ul>
            </details>
          )}
          {phase === "done" && (
            <div className="flex flex-wrap gap-2">
              <Link href="/admin/products" className="btn-dark">عرض المنتجات</Link>
              <Link href="/admin/images" className="btn-ghost">رفع الصور بالجملة</Link>
            </div>
          )}
        </section>
      )}
    </div>
  );
}
