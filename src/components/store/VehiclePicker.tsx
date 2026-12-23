"use client";
import { useRouter } from "next/navigation";
import { useState, useTransition } from "react";
import { saveMyCar } from "@/app/[lang]/my-car-actions";
import { cleanCar, myCarHref, myCarLabel, sameCar } from "@/lib/my-car";
import { COUNTRIES, MAKES, findMake, modelYears, FIRST_YEAR, lastYear } from "@/lib/vehicles";
import { t } from "@/lib/i18n";
import { useDict } from "./DictProvider";
import { useMyCar } from "./MyCarProvider";

type Car = { make: string; model?: string; year?: number };

/**
 * Make → model → year, then the parts that fit. Works as a plain GET form.
 * With "save as my car" ticked it also remembers the car for the next visits.
 */
export function VehiclePicker({ value, tone = "dark", onSaved }: { value?: Car; tone?: "dark" | "light"; onSaved?: () => void }) {
  const { dict, locale } = useDict();
  const router = useRouter();
  const saved = useMyCar();
  const [pending, start] = useTransition();
  // Ticked by default only for the first car or when changing it, so looking up a friend's car keeps yours.
  const [save, setSave] = useState(!saved || !!onSaved);
  const [make, setMake] = useState(value?.make ?? "");
  const [model, setModel] = useState(value?.model ?? "");
  const [year, setYear] = useState(value?.year ? String(value.year) : "");
  const mk = findMake(make);
  const md = mk?.models.find((m) => m.slug === model);
  const years = modelYears(md ?? { from: FIRST_YEAR, to: lastYear() });
  const c = dict.cars;
  const car = cleanCar(make, model, year);
  return (
    <form
      onSubmit={(e) => {
        if (!car || !save || sameCar(car, saved)) return; // plain GET form
        e.preventDefault();
        const href = myCarHref(locale, car);
        start(async () => {
          try {
            await saveMyCar(car.make, car.model, year);
            onSaved?.();
            router.push(href);
          } catch {
            window.location.assign(href); // saving failed: still show the parts
          }
        });
      }}
      action={`/${locale}/search`}
      method="get"
      aria-label={c.pickTitle}
      className={tone === "dark" ? "space-y-2 rounded-xl bg-white/10 p-4 text-white" : "card space-y-2 p-4"}
    >
      <div className="flex items-center justify-between">
        <p className="font-semibold">{c.pickTitle}</p>
        {value && !onSaved && (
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
        <button type="submit" disabled={pending} className="btn-primary px-6">
          {c.find}
        </button>
      </div>
      {car &&
        (sameCar(car, saved) ? (
          <p className={`text-sm ${tone === "dark" ? "text-white/70" : "text-muted"}`}>{c.isMyCar}</p>
        ) : (
          <label className="flex w-fit items-center gap-2 text-sm">
            <input type="checkbox" checked={save} onChange={(e) => setSave(e.target.checked)} className="h-4 w-4 accent-signal" />
            {saved ? t(c.replaceMyCar, { car: myCarLabel(locale, saved) }) : c.saveMyCar}
          </label>
        ))}
    </form>
  );
}
