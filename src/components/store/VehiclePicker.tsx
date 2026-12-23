"use client";
import { useState } from "react";
import { myCarLabel, sameCar } from "@/lib/my-car";
import { t } from "@/lib/i18n";
import { vehicleName } from "@/lib/vehicles";
import { useDict } from "./DictProvider";
import { MakeOptions } from "./MakeOptions";
import { PanelToggle } from "./PanelToggle";
import { useCarChoice } from "./useCarChoice";

type Car = { make: string; model?: string; year?: number };

/**
 * Make → model → year, then the parts that fit. Works as a plain GET form.
 * With "save as my car" ticked it also remembers the car for the next visits.
 * With "collapse" it is one line on phones until tapped, so the parts come first.
 */
export function VehiclePicker({ value, tone = "dark", collapse = false }: { value?: Car; tone?: "dark" | "light"; collapse?: boolean }) {
  const { dict, locale } = useDict();
  const choice = useCarChoice(value);
  const { make, model, year, mk, car, saved } = choice;
  const c = dict.cars;
  const [open, setOpen] = useState(false);
  const clear = value && (
    <a href={`/${locale}/search`} className="text-sm text-signal-dark hover:underline">
      {c.clear}
    </a>
  );
  return (
    <form
      onSubmit={(e) => choice.onSubmit(e)}
      action={`/${locale}/search`}
      method="get"
      aria-label={c.pickTitle}
      className={tone === "dark" ? "rounded-xl bg-white/10 p-4 text-white" : "card p-4"}
    >
      {collapse && (
        <PanelToggle open={open} onToggle={() => setOpen((o) => !o)} controls="car-fields" className="sm:hidden">
          {c.pickTitle}
          {value && (
            <span className="font-normal text-muted">
              : <bdi>{[vehicleName(locale, value.make, value.model), value.year].filter(Boolean).join(" ")}</bdi>
            </span>
          )}
        </PanelToggle>
      )}
      <div className={`${collapse ? "hidden sm:flex" : "flex"} items-center justify-between`}>
        <p className="font-semibold">{c.pickTitle}</p>
        {clear}
      </div>
      <div id="car-fields" className={`${collapse ? `mt-1 sm:mt-2 ${open ? "" : "hidden sm:block"}` : "mt-2"} space-y-2`}>
        <div className="grid gap-2 sm:grid-cols-[1fr_1fr_1fr_auto]">
          <select
            name="make"
            required
            aria-label={c.make}
            value={make}
            onChange={(e) => choice.setMake(e.target.value)}
            className="input text-ink"
          >
            <option value="">{c.chooseMake}</option>
            <MakeOptions dict={dict} locale={locale} />
          </select>
          <select
            name={model ? "model" : undefined}
            aria-label={c.model}
            disabled={!mk}
            value={model}
            onChange={(e) => choice.setModel(e.target.value)}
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
            onChange={(e) => choice.setYear(e.target.value)}
            className="input text-ink disabled:opacity-60"
          >
            <option value="">{c.chooseYear}</option>
            {choice.years.map((y) => (
              <option key={y} value={y}>
                {y}
              </option>
            ))}
          </select>
          <button type="submit" disabled={choice.pending} className="btn-primary px-6">
            {c.find}
          </button>
        </div>
        {car &&
          (sameCar(car, saved) ? (
            <p className={`text-sm ${tone === "dark" ? "text-white/70" : "text-muted"}`}>{c.isMyCar}</p>
          ) : (
            <label className="flex w-fit items-center gap-2 text-sm">
              <input type="checkbox" checked={choice.save} onChange={(e) => choice.setSave(e.target.checked)} className="h-4 w-4 accent-signal" />
              {saved ? t(c.replaceMyCar, { car: myCarLabel(locale, saved) }) : c.saveMyCar}
            </label>
          ))}
        {collapse && clear && <p className="pt-1 sm:hidden">{clear}</p>}
      </div>
    </form>
  );
}
