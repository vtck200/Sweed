// The customer's saved car ("سيارتي"): one cookie, "make.model.year" (year optional). Pure helpers.
import { findModel, vehicleName } from "./vehicles";

export type MyCar = { make: string; model: string; year?: number };

export const MY_CAR_COOKIE = "sweed_car";

/** Returns the car only if the make and model are ones we know. */
export function cleanCar(make?: string | null, model?: string | null, year?: string | number | null): MyCar | null {
  if (!make || !model || !findModel(make, model)) return null;
  const y = Number(year);
  return { make, model, ...(Number.isInteger(y) && y >= 1950 && y <= 2100 ? { year: y } : {}) };
}

export function parseCar(value?: string | null): MyCar | null {
  const [make, model, year] = (value ?? "").split(".");
  return cleanCar(make, model, year);
}

export const serializeCar = (c: MyCar) => [c.make, c.model, ...(c.year ? [c.year] : [])].join(".");

export const sameCar = (a: MyCar | null, b: MyCar | null) => !!a && !!b && serializeCar(a) === serializeCar(b);

export const myCarLabel = (lang: "ar" | "en", c: MyCar) => [vehicleName(lang, c.make, c.model), c.year].filter(Boolean).join(" ");

export const myCarHref = (lang: "ar" | "en", c: MyCar) =>
  `/${lang}/search?make=${c.make}&model=${c.model}${c.year ? `&year=${c.year}` : ""}`;
