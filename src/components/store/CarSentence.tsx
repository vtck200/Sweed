"use client";
import { useState, useTransition, type ReactNode, type SelectHTMLAttributes } from "react";
import { clearMyCar } from "@/app/[lang]/my-car-actions";
import { t } from "@/lib/i18n";
import { SENTENCE_PARTS } from "@/lib/home-parts";
import { myCarLabel, sameCar } from "@/lib/my-car";
import { useDict } from "./DictProvider";
import { MakeOptions } from "./MakeOptions";
import { useCarChoice } from "./useCarChoice";
import { useMyCar } from "./MyCarProvider";

/**
 * A blank in the sentence. The text you see sizes the box, and the real <select> lies over it,
 * because a <select> on its own is as wide as its longest option.
 */
function Blank({ text, filled, children, ...select }: { text: string; filled: boolean; children: ReactNode } & SelectHTMLAttributes<HTMLSelectElement>) {
  return (
    <span className="relative inline-flex max-w-full items-center gap-2.5 rounded-xl bg-white px-3.5 leading-normal outline-offset-4 outline-ink has-disabled:bg-white/75 has-focus-visible:outline-3">
      <span aria-hidden className={`min-w-0 truncate ${filled ? "text-ink" : select.disabled ? "text-ink/80" : "text-ink/60"}`}>
        {text}
      </span>
      <svg aria-hidden viewBox="0 0 12 8" className="w-3 shrink-0 md:w-3.5">
        <path d="M0 0h12L6 8Z" fill="currentColor" />
      </svg>
      <select {...select} className="absolute inset-0 h-full w-full cursor-pointer text-base text-ink opacity-0 disabled:cursor-not-allowed">
        {children}
      </select>
    </span>
  );
}

/** Home page: "my car is a [make] [model], year [year], and I need [part]", with a photo of the part. */
export function CarSentence() {
  const { dict, locale } = useDict();
  const choice = useCarChoice(useMyCar());
  const { make, model, year, mk, md, car, saved } = choice;
  const [partId, setPartId] = useState(SENTENCE_PARTS[0].id);
  const [removing, startRemoving] = useTransition();
  const part = SENTENCE_PARTS.find((p) => p.id === partId) ?? SENTENCE_PARTS[0];
  const q = part.q[locale];
  const c = dict.cars;
  const s = dict.home.sentence;

  return (
    <form
      onSubmit={(e) => choice.onSubmit(e, q)}
      action={`/${locale}/search`}
      method="get"
      aria-label={c.pickTitle}
      className="grid items-center gap-x-14 gap-y-8 lg:grid-cols-[1.35fr_1fr]"
    >
      <div className="space-y-6">
        <div className="text-[1.8rem] font-bold leading-[1.8] md:text-5xl md:leading-[1.75]">
          {s.car}{" "}
          <Blank name="make" required aria-label={c.make} text={mk?.[locale] ?? s.make} filled={!!mk} value={make} onChange={(e) => choice.setMake(e.target.value)}>
            <option value="">{c.chooseMake}</option>
            <MakeOptions dict={dict} locale={locale} />
          </Blank>{" "}
          <Blank
            name={model ? "model" : undefined}
            aria-label={c.model}
            disabled={!mk}
            text={md?.[locale] ?? s.model}
            filled={!!md}
            value={model}
            onChange={(e) => choice.setModel(e.target.value)}
          >
            <option value="">{c.chooseModel}</option>
            {mk?.models.map((m) => (
              <option key={m.slug} value={m.slug}>
                {m[locale]}
              </option>
            ))}
          </Blank>{" "}
          <span className="whitespace-nowrap">
            {s.year}{" "}
            <Blank
              name={year ? "year" : undefined}
              aria-label={c.year}
              disabled={!mk}
              text={year || s.yearBlank}
              filled={!!year}
              value={year}
              onChange={(e) => choice.setYear(e.target.value)}
            >
              <option value="">{c.chooseYear}</option>
              {choice.years.map((y) => (
                <option key={y} value={y}>
                  {y}
                </option>
              ))}
            </Blank>
          </span>{" "}
          {s.need}{" "}
          <Blank aria-label={s.part} text={part.label[locale]} filled value={part.id} onChange={(e) => setPartId(e.target.value)}>
            {SENTENCE_PARTS.map((p) => (
              <option key={p.id} value={p.id}>
                {p.label[locale]}
              </option>
            ))}
          </Blank>
          {q && <input type="hidden" name="q" value={q} />}
        </div>

        <div className="flex flex-wrap items-center gap-x-6 gap-y-3">
          <button type="submit" disabled={choice.pending} className="btn-dark px-9 py-4 text-lg">
            {s.show}
          </button>
          <a href="#q-lg" className="py-2 text-lg font-semibold underline underline-offset-4 hover:no-underline">
            {s.haveNumber}
          </a>
        </div>

        {car &&
          (sameCar(car, saved) ? (
            <p className="text-sm font-medium">
              {c.isMyCar}{" "}
              <button
                type="button"
                disabled={removing}
                onClick={() => startRemoving(() => clearMyCar())}
                className="cursor-pointer py-1 underline underline-offset-4 hover:no-underline"
              >
                {c.removeCar}
              </button>
            </p>
          ) : (
            <label className="flex w-fit items-center gap-2 text-sm font-medium">
              <input type="checkbox" checked={choice.save} onChange={(e) => choice.setSave(e.target.checked)} className="h-4 w-4 accent-ink" />
              {saved ? t(c.replaceMyCar, { car: myCarLabel(locale, saved) }) : c.saveMyCar}
            </label>
          ))}
      </div>

      {/* eslint-disable-next-line @next/next/no-img-element -- small local cut-outs, already sized */}
      <img src={part.photo} alt={part.label[locale]} className="mx-auto h-48 w-full max-w-md object-contain md:h-72" />
    </form>
  );
}
