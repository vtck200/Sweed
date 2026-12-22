"use client";
import { useState } from "react";
import { FIRST_YEAR, MAKES, findMake, findModel, fitmentLabel, lastYear, modelYears, type Fitment } from "@/lib/vehicles";

const same = (a: Fitment, b: Fitment) => a.make === b.make && a.model === b.model && a.yearFrom === b.yearFrom && a.yearTo === b.yearTo;
// Sent with English names, which the server parses back.
const line = (f: Fitment) => fitmentLabel("en", f);

/** "Which cars does this part fit": pick make, model and years, add as many as needed. */
export function FitmentEditor({ initial }: { initial: Fitment[] }) {
  const [items, setItems] = useState<Fitment[]>(initial.map(({ make, model, yearFrom, yearTo }) => ({ make, model, yearFrom, yearTo })));
  const [make, setMake] = useState("");
  const [model, setModel] = useState("");
  const [from, setFrom] = useState("");
  const [to, setTo] = useState("");
  const years = modelYears(findModel(make, model) ?? { from: FIRST_YEAR, to: lastYear() });
  const ready = make && model && from && to;
  return (
    <fieldset className="rounded-lg border border-line p-4">
      <legend className="px-1 text-sm font-semibold">السيارات المناسبة</legend>
      <p className="mb-3 text-xs text-muted">القطعة تطلع للعميل إذا اختار سيارة من هذي القائمة. أضف كل سيارة تركب عليها، وبعدها اضغط حفظ.</p>
      <input type="hidden" name="fitments" value={items.map(line).join("\n")} />
      {items.length > 0 && (
        <ul className="mb-3 flex flex-wrap gap-2">
          {items.map((f) => (
            <li key={line(f)} className="flex items-center gap-2 rounded-full bg-signal-soft px-3 py-1 text-sm">
              {fitmentLabel("ar", f)}
              <button type="button" aria-label={`حذف ${fitmentLabel("ar", f)}`} onClick={() => setItems(items.filter((x) => !same(x, f)))} className="font-bold text-bad">
                ×
              </button>
            </li>
          ))}
        </ul>
      )}
      <div className="grid gap-2 sm:grid-cols-5">
        <select aria-label="الشركة" value={make} onChange={(e) => { setMake(e.target.value); setModel(""); setFrom(""); setTo(""); }} className="input">
          <option value="">الشركة</option>
          {MAKES.map((m) => <option key={m.slug} value={m.slug}>{m.ar}</option>)}
        </select>
        <select aria-label="المركبة" value={model} disabled={!make} onChange={(e) => { setModel(e.target.value); setFrom(""); setTo(""); }} className="input">
          <option value="">المركبة</option>
          {findMake(make)?.models.map((m) => <option key={m.slug} value={m.slug}>{m.ar}</option>)}
        </select>
        <select aria-label="من سنة" value={from} disabled={!model} onChange={(e) => { setFrom(e.target.value); if (!to || Number(to) < Number(e.target.value)) setTo(e.target.value); }} className="input">
          <option value="">من سنة</option>
          {years.map((y) => <option key={y}>{y}</option>)}
        </select>
        <select aria-label="إلى سنة" value={to} disabled={!from} onChange={(e) => setTo(e.target.value)} className="input">
          <option value="">إلى سنة</option>
          {years.filter((y) => y >= Number(from)).map((y) => <option key={y}>{y}</option>)}
        </select>
        <button
          type="button"
          disabled={!ready}
          className="btn-dark"
          onClick={() => {
            const f = { make, model, yearFrom: Number(from), yearTo: Number(to) };
            if (!items.some((x) => same(x, f))) setItems([...items, f]);
            setModel(""); setFrom(""); setTo("");
          }}
        >
          إضافة سيارة
        </button>
      </div>
    </fieldset>
  );
}
