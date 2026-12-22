"use client";
import { useState } from "react";
import { COUNTRIES, MAKES, findMake, modelYears, FIRST_YEAR, lastYear } from "@/lib/vehicles";
import { useDict } from "./DictProvider";

type Car = { make: string; model?: string; year?: number };

/** Make → model → year, then the parts that fit. Works as a plain GET form. */
export function VehiclePicker({ value, tone = "dark" }: { value?: Car; tone?: "dark" | "light" }) {
  const { dict, locale } = useDict();
  const [make, setMake] = useState(value?.make ?? "");
  const [model, setModel] = useState(value?.model ?? "");
  const [year, setYear] = useState(value?.year ? String(value.year) : "");
  const mk = findMake(make);
  const md = mk?.models.find((m) => m.slug === model);
  const years = modelYears(md ?? { from: FIRST_YEAR, to: lastYear() });
  const c = dict.cars;
  return (
    <form
      action={`/${locale}/search`}
      method="get"
      aria-label={c.pickTitle}
      className={tone === "dark" ? "space-y-2 rounded-xl bg-white/10 p-4 text-white" : "card space-y-2 p-4"}
    >
      <div className="flex items-center justify-between">
        <p className="font-semibold">{c.pickTitle}</p>
        {value && (
          <a href={`/${locale}/search`} className="text-sm text-signal-dark hover:underline">
            {c.clear}
          </a>
        )}
      </div>
      <div className="grid gap-2 sm:grid-cols-[1fr_1fr_1fr_auto]">
        <select
          name="make"
          required
          aria-label={c.make}
          value={make}
          onChange={(e) => {
            setMake(e.target.value);
            setModel("");
            setYear("");
          }}
          className="input text-ink"
        >
          <option value="">{c.chooseMake}</option>
          {COUNTRIES.map((k) => (
            <optgroup key={k} label={c[k]}>
              {MAKES.filter((m) => m.country === k).map((m) => (
                <option key={m.slug} value={m.slug}>
                  {m[locale]}
                </option>
              ))}
            </optgroup>
          ))}
        </select>
        <select
          name={model ? "model" : undefined}
          aria-label={c.model}
          disabled={!mk}
          value={model}
          onChange={(e) => {
            const next = mk?.models.find((m) => m.slug === e.target.value);
            setModel(e.target.value);
            if (next && year && !modelYears(next).includes(Number(year))) setYear("");
          }}
          className="input text-ink disabled:opacity-60"
        >
          <option value="">{c.chooseModel}</option>
          {mk?.models.map((m) => (
            <option key={m.slug} value={m.slug}>
              {m[locale]}
            </option>
          ))}
        </select>
        <select
          name={year ? "year" : undefined}
          aria-label={c.year}
          disabled={!mk}
          value={year}
          onChange={(e) => setYear(e.target.value)}
          className="input text-ink disabled:opacity-60"
        >
          <option value="">{c.chooseYear}</option>
          {years.map((y) => (
            <option key={y} value={y}>
              {y}
            </option>
          ))}
        </select>
        <button type="submit" className="btn-primary px-6">
          {c.find}
        </button>
      </div>
    </form>
  );
}
