"use client";
import { useEffect, useRef, useState } from "react";
import { useRouter } from "next/navigation";
import { isDrawing } from "@/lib/image-match";
import { shrinkImage } from "@/lib/shrink-image";

type Item = {
  id: number;
  file: File;
  path: string;
  oem: string; // part number the photo goes to ("" until known)
  name: string; // product name, for checking
  drawing: boolean;
  status: "wait" | "up" | "ok" | "same" | "err";
  error?: string;
};

const IMAGE = /\.(jpe?g|png|webp|heic|heif|avif|gif|bmp)$/i;
const SHOW = 40;
let nextId = 1;

async function filesFrom(list: File[]): Promise<{ file: File; path: string }[]> {
  const out: { file: File; path: string }[] = [];
  for (const f of list) {
    if (/\.zip$/i.test(f.name)) {
      const { unzipSync } = await import("fflate");
      const entries = unzipSync(new Uint8Array(await f.arrayBuffer()), { filter: (e) => IMAGE.test(e.name) && !e.name.includes("__MACOSX") });
      for (const [path, data] of Object.entries(entries)) {
        const ext = path.split(".").pop()!.toLowerCase();
        const type = `image/${ext === "jpg" ? "jpeg" : ext}`;
        out.push({ file: new File([data as BlobPart], path.split("/").pop()!, { type }), path });
      }
    } else if (f.type.startsWith("image/") || IMAGE.test(f.name)) {
      out.push({ file: f, path: f.webkitRelativePath || f.name });
    }
  }
  return out;
}

async function match(names: string[]) {
  const all: ({ oem: string; number: string; name: string } | null)[] = [];
  for (let i = 0; i < names.length; i += 200) {
    const res = await fetch("/api/admin/images/match", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({ names: names.slice(i, i + 200) }),
    });
    const json = await res.json().catch(() => null);
    if (!res.ok || !json?.ok) throw new Error("تعذر مطابقة الأسماء. حدّث الصفحة وجرب مرة ثانية.");
    all.push(...json.matches);
  }
  return all;
}

function Thumb({ file }: { file: File }) {
  const ref = useRef<HTMLImageElement>(null);
  useEffect(() => {
    const url = URL.createObjectURL(file);
    if (ref.current) ref.current.src = url;
    return () => URL.revokeObjectURL(url);
  }, [file]);
  // eslint-disable-next-line @next/next/no-img-element
  return <img ref={ref} alt="" loading="lazy" className="h-20 w-20 shrink-0 rounded-lg border border-line bg-white object-contain" />;
}

export function BulkImages() {
  const [items, setItems] = useState<Item[]>([]);
  const [busy, setBusy] = useState<"" | "read" | "upload">("");
  const [error, setError] = useState<string | null>(null);
  const [limit, setLimit] = useState(SHOW);
  const stop = useRef(false);
  const router = useRouter();

  const patch = (id: number, p: Partial<Item>) => setItems((l) => l.map((x) => (x.id === id ? { ...x, ...p } : x)));

  async function add(list: File[]) {
    setError(null);
    setBusy("read");
    try {
      const files = await filesFrom(list);
      if (!files.length) throw new Error("ما لقيت صور في اللي اخترته.");
      const found = await match(files.map((f) => f.path));
      setItems((old) => [
        ...old,
        ...files.map((f, i) => ({
          id: nextId++,
          file: f.file,
          path: f.path,
          oem: found[i]?.number ?? "",
          name: found[i]?.name ?? "",
          drawing: isDrawing(f.path),
          status: "wait" as const,
        })),
      ]);
    } catch (e) {
      setError(e instanceof Error ? e.message : "تعذرت قراءة الملفات");
    }
    setBusy("");
  }

  async function send(it: Item): Promise<Partial<Item>> {
    try {
      const small = await shrinkImage(it.file);
      for (let attempt = 0; ; attempt++) {
        const fd = new FormData();
        fd.set("oem", it.oem);
        fd.set("drawing", it.drawing ? "1" : "0");
        fd.set("file", small);
        const res = await fetch("/api/admin/images/upload", { method: "POST", body: fd }).catch(() => null);
        const json = await res?.json().catch(() => null);
        if (res?.ok && json?.ok) return { status: json.added ? "ok" : "same", error: undefined };
        if (res && res.status < 500) return { status: "err", error: json?.error || `خطأ ${res.status}` };
        if (attempt === 2) return { status: "err", error: json?.error || "انقطع الاتصال" };
        await new Promise((r) => setTimeout(r, 1500 * (attempt + 1)));
      }
    } catch (e) {
      return { status: "err", error: e instanceof Error ? e.message : "تعذر رفع الصورة" };
    }
  }

  async function upload(queue: Item[]) {
    stop.current = false;
    setBusy("upload");
    // Photos of the same part go in order; different parts upload three at a time.
    const groups = new Map<string, Item[]>();
    for (const it of queue) groups.set(it.oem, [...(groups.get(it.oem) ?? []), it]);
    const lanes = [...groups.values()];
    const worker = async () => {
      for (let g = lanes.shift(); g && !stop.current; g = lanes.shift()) {
        for (const it of g) {
          if (stop.current) return;
          patch(it.id, { status: "up" });
          patch(it.id, await send(it));
        }
      }
    };
    await Promise.all([worker(), worker(), worker()]);
    setBusy("");
    router.refresh();
  }

  const ready = items.filter((i) => i.oem && (i.status === "wait" || i.status === "err"));
  const unknown = items.filter((i) => !i.name && i.status !== "ok" && i.status !== "same");
  const known = items.filter((i) => i.name || i.status === "ok" || i.status === "same");
  const done = items.filter((i) => i.status === "ok" || i.status === "same").length;
  const auto = ready.filter((i) => i.name);
  const failed = items.filter((i) => i.status === "err").length;

  return (
    <div className="space-y-5">
      <section className="card space-y-4 p-5">
        <ol className="list-decimal space-y-1 ps-5 text-sm text-ink-2">
          <li>سمّ كل صورة برقم قطعتها، مثل <span className="oem whitespace-nowrap">52119-60904.jpg</span>. وإذا للقطعة أكثر من صورة: <span className="oem whitespace-nowrap">52119-60904 (2).jpg</span></li>
          <li>اختر الصور كلها مرة وحدة، أو ملف ZIP. لا تشيل هم الحجم، الموقع يصغّرها على جهازك قبل الرفع.</li>
          <li>الصورة اللي ما عليها رقم تطلع لك تحت، وتكتب رقمها بنفسك.</li>
        </ol>
        <div className="flex flex-wrap gap-2">
          <label className={`btn-dark cursor-pointer ${busy ? "pointer-events-none opacity-60" : ""}`}>
            {busy === "read" ? "جاري القراءة…" : "اختر الصور أو ZIP"}
            <input
              id="bulk-files"
              type="file"
              multiple
              accept="image/*,.zip,.heic"
              className="sr-only"
              disabled={!!busy}
              onChange={(e) => {
                const l = Array.from(e.target.files ?? []);
                e.target.value = "";
                if (l.length) void add(l);
              }}
            />
          </label>
          <label className={`btn-ghost hidden cursor-pointer md:inline-flex ${busy ? "pointer-events-none opacity-60" : ""}`}>
            اختر مجلد كامل
            <input
              type="file"
              multiple
              className="sr-only"
              disabled={!!busy}
              ref={(el) => el?.setAttribute("webkitdirectory", "")}
              onChange={(e) => {
                const l = Array.from(e.target.files ?? []);
                e.target.value = "";
                if (l.length) void add(l);
              }}
            />
          </label>
        </div>
        <p className="text-xs text-muted">ارفع صورك، أو صور عندك إذن من صاحبها. القطعة لازم تكون مضافة في المتجر قبل صورتها.</p>
        {error && <p className="rounded-md bg-bad/5 p-3 text-sm text-bad">{error}</p>}
      </section>

      {items.length > 0 && (
        <section className="card space-y-3 p-5" aria-live="polite">
          <div className="flex flex-wrap gap-x-6 gap-y-1 text-sm">
            <span>الصور: <b className="num">{items.length}</b></span>
            <span>عرفت رقمها: <b className="num text-ok">{known.length}</b></span>
            <span>تحتاج رقم: <b className="num text-warn">{unknown.length}</b></span>
            <span>انرفعت: <b className="num text-ok">{done}</b></span>
            {failed > 0 && <span>ما انرفعت: <b className="num text-bad">{failed}</b></span>}
          </div>
          <div className="h-3 overflow-hidden rounded-full bg-paper">
            <div className="h-full bg-signal transition-all" style={{ width: `${(done / items.length) * 100}%` }} />
          </div>
          <div className="flex flex-wrap gap-2">
            {busy === "upload" ? (
              <button type="button" className="btn-ghost" onClick={() => (stop.current = true)}>إيقاف</button>
            ) : (
              <button type="button" className="btn-primary" disabled={!!busy || !auto.length} onClick={() => upload(auto)}>
                {failed ? "حاول مرة ثانية" : "ارفع الصور"} ({auto.length})
              </button>
            )}
            {!busy && <button type="button" className="btn-ghost" onClick={() => setItems([])}>تفريغ القائمة</button>}
          </div>
          {busy === "upload" && <p className="text-xs text-muted">لا تقفل الصفحة لين يخلص الرفع. وإذا انقطع، اختر نفس الصور مرة ثانية وما تتكرر.</p>}
        </section>
      )}

      {unknown.length > 0 && (
        <section className="card space-y-3 p-5">
          <h2 className="font-semibold">صور تحتاج رقم القطعة ({unknown.length})</h2>
          <ul className="divide-y divide-line">
            {unknown.slice(0, limit).map((it) => (
              <li key={it.id} className="flex items-center gap-3 py-3">
                <Thumb file={it.file} />
                <form
                  className="min-w-0 flex-1 space-y-1.5"
                  onSubmit={async (e) => {
                    e.preventDefault();
                    const v = String(new FormData(e.currentTarget).get("n") || "").trim();
                    if (!v) return;
                    try {
                      const [m] = await match([v]);
                      patch(it.id, m ? { oem: m.number, name: m.name, status: "wait", error: undefined } : { error: "هذا الرقم مو موجود في المتجر" });
                    } catch (err) {
                      patch(it.id, { error: err instanceof Error ? err.message : "خطأ" });
                    }
                  }}
                >
                  <p className="truncate text-xs text-muted" dir="ltr">{it.path}</p>
                  <div className="flex gap-2">
                    <input name="n" dir="ltr" placeholder="52119-60904" aria-label="رقم القطعة" className="input min-w-0 py-2" />
                    <button className="btn-ghost shrink-0">تأكيد</button>
                  </div>
                  {it.error && <p className="text-xs text-bad">{it.error}</p>}
                </form>
              </li>
            ))}
          </ul>
          {unknown.length > limit && (
            <button type="button" className="btn-ghost" onClick={() => setLimit(limit + SHOW)}>عرض المزيد</button>
          )}
        </section>
      )}

      {known.length > 0 && (
        <section className="card overflow-x-auto p-5">
          <h2 className="mb-3 font-semibold">الصور المعروفة ({known.length})</h2>
          <table className="w-full min-w-[520px] text-sm">
            <tbody className="divide-y divide-line">
              {known.slice(0, 300).map((it) => (
                <tr key={it.id}>
                  <td className="whitespace-nowrap py-2 pe-4"><span className="oem">{it.oem}</span></td>
                  <td className="py-2 pe-3">{it.name}{it.drawing && <span className="ms-2 text-xs text-muted">(رسمة)</span>}</td>
                  <td className="whitespace-nowrap py-2 text-end">
                    {it.status === "wait" && <span className="text-muted">جاهزة</span>}
                    {it.status === "up" && <span className="text-warn">جاري الرفع…</span>}
                    {it.status === "ok" && <span className="text-ok">تم ✓</span>}
                    {it.status === "same" && <span className="text-muted">موجودة من قبل</span>}
                    {it.status === "err" && <span className="text-bad">{it.error}</span>}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </section>
      )}
    </div>
  );
}
