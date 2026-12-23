"use client";
import Link from "next/link";
import { useState, useTransition } from "react";
import { clearMyCar } from "@/app/[lang]/my-car-actions";
import { myCarHref, myCarLabel } from "@/lib/my-car";
import { useDict } from "./DictProvider";
import { useMyCar } from "./MyCarProvider";
import { VehiclePicker } from "./VehiclePicker";

/** Home page: the saved car with a way to change or remove it; the picker when there is none. */
export function MyCarPanel() {
  const car = useMyCar();
  const { dict, locale } = useDict();
  const [changing, setChanging] = useState(false);
  const [pending, start] = useTransition();
  if (!car) return <VehiclePicker tone="light" />;
  if (changing) return <VehiclePicker tone="light" value={car} onSaved={() => setChanging(false)} />;
  const c = dict.cars;
  return (
    <div className="card space-y-3 p-4">
      <div>
        <p className="text-sm text-muted">{c.myCar}</p>
        <p className="text-xl font-bold">{myCarLabel(locale, car)}</p>
      </div>
      <div className="flex flex-wrap items-center gap-2">
        <Link href={myCarHref(locale, car)} className="btn-primary px-6">
          {c.myCarParts}
        </Link>
        <button type="button" onClick={() => setChanging(true)} className="btn-ghost">
          {c.changeCar}
        </button>
        <button
          type="button"
          disabled={pending}
          onClick={() => start(() => clearMyCar())}
          className="btn px-2 text-muted hover:text-ink"
        >
          {c.removeCar}
        </button>
      </div>
    </div>
  );
}

/** Header link to the saved car's parts, on every page. */
export function MyCarLink() {
  const car = useMyCar();
  const { dict, locale } = useDict();
  if (!car) return null;
  return (
    <Link href={myCarHref(locale, car)} className="shrink-0 rounded-md bg-signal px-2.5 py-1 font-semibold text-white hover:bg-signal-dark">
      {dict.cars.myCar}: {myCarLabel(locale, car)}
    </Link>
  );
}
