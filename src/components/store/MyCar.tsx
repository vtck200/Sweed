"use client";
import Link from "next/link";
import { myCarHref, myCarLabel } from "@/lib/my-car";
import { useDict } from "./DictProvider";
import { useMyCar } from "./MyCarProvider";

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
