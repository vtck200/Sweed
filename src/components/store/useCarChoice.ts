"use client";
import { useRouter } from "next/navigation";
import { useState, useTransition, type FormEvent } from "react";
import { saveMyCar } from "@/app/[lang]/my-car-actions";
import { cleanCar, myCarHref, sameCar } from "@/lib/my-car";
import { FIRST_YEAR, findMake, lastYear, modelYears } from "@/lib/vehicles";
import { useDict } from "./DictProvider";
import { useMyCar } from "./MyCarProvider";

/** Make → model → year state shared by the car forms, which also can remember the car for the next visits. */
export function useCarChoice(value?: { make: string; model?: string; year?: number } | null) {
  const { locale } = useDict();
  const router = useRouter();
  const saved = useMyCar();
  const [pending, start] = useTransition();
  // Ticked by default only for the first car, so looking up a friend's car keeps yours.
  const [save, setSave] = useState(!saved);
  const [make, setMakeOnly] = useState(value?.make ?? "");
  const [model, setModelOnly] = useState(value?.model ?? "");
  const [year, setYear] = useState(value?.year ? String(value.year) : "");
  const mk = findMake(make);
  const md = mk?.models.find((m) => m.slug === model);
  const car = cleanCar(make, model, year);

  return {
    make,
    model,
    year,
    mk,
    md,
    car,
    saved,
    save,
    setSave,
    setYear,
    pending,
    years: modelYears(md ?? { from: FIRST_YEAR, to: lastYear() }),
    setMake(slug: string) {
      setMakeOnly(slug);
      setModelOnly("");
      setYear("");
    },
    setModel(slug: string) {
      const next = mk?.models.find((m) => m.slug === slug);
      setModelOnly(slug);
      if (next && year && !modelYears(next).includes(Number(year))) setYear("");
    },
    /** Saves the car first when asked to; otherwise the form submits as a plain GET form. */
    onSubmit(e: FormEvent<HTMLFormElement>, q = "") {
      if (!car || !save || sameCar(car, saved)) return;
      e.preventDefault();
      const href = myCarHref(locale, car) + (q ? `&q=${encodeURIComponent(q)}` : "");
      start(async () => {
        try {
          await saveMyCar(car.make, car.model, year);
          router.push(href);
        } catch {
          window.location.assign(href); // saving failed: still show the parts
        }
      });
    },
  };
}
