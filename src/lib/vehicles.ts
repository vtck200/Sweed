// Vehicle lookup and parsing on top of vehicles-data.ts (pure: usable in the browser, server and tests).
import { normalizeSearch } from "./text";
import { RAW_MAKES, type Country } from "./vehicles-data";

export type { Country };
export const FIRST_YEAR = 1990;
export const lastYear = () => new Date().getFullYear() + 1;

export type VehicleModel = { slug: string; en: string; ar: string; from: number; to: number | null };
export type VehicleMake = { slug: string; en: string; ar: string; country: Country; also: string[]; models: VehicleModel[] };
export type Fitment = { make: string; model: string; yearFrom: number; yearTo: number };

const slug = (s: string) =>
  s.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/#/g, "no-").replace(/[^a-z0-9]+/g, "-").replace(/^-+|-+$/g, "");

export const MAKES: VehicleMake[] = RAW_MAKES.map((m) => ({
  slug: m.slug,
  en: m.en,
  ar: m.ar,
  country: m.country,
  also: m.also ?? [],
  models: m.models
    .split(";")
    .map((x) => x.trim())
    .filter(Boolean)
    .map((x) => {
      const [en, ar, range = "-"] = x.split("|").map((p) => p.trim());
      const [from, to] = range.split("-");
      return { slug: slug(en), en, ar, from: Math.max(FIRST_YEAR, Number(from) || FIRST_YEAR), to: Number(to) || null };
    })
    .sort((a, b) => a.en.localeCompare(b.en, "en", { numeric: true })),
}));

export const COUNTRIES: Country[] = ["jp", "us", "kr", "eu"];
/** Makes customers can shop now. Every other make is shown as "coming soon": add its slug here to open it. */
export const OPEN_MAKES = ["toyota", "honda", "nissan"];
export const isOpenMake = (slug: string) => OPEN_MAKES.includes(slug);
/** Shown first on the home page. */
export const POPULAR = ["toyota", "honda", "nissan", "mazda", "ford", "dodge", "chevrolet", "gmc", "hyundai", "kia", "lexus", "mercedes-benz"];

const bySlug = new Map(MAKES.map((m) => [m.slug, m]));
export const findMake = (s?: string | null) => (s ? bySlug.get(s) : undefined);
export const findModel = (make?: string | null, model?: string | null) => findMake(make)?.models.find((m) => m.slug === model);

export function modelYears(m: Pick<VehicleModel, "from" | "to">): number[] {
  const end = m.to ?? lastYear();
  return Array.from({ length: end - m.from + 1 }, (_, i) => end - i);
}

export function vehicleName(lang: "ar" | "en", make: string, model?: string | null): string {
  const mk = findMake(make);
  const md = findModel(make, model);
  const name = mk?.[lang] ?? make;
  if (!model) return name;
  const mName = md?.[lang] ?? model;
  return mName.startsWith(`${name} `) ? mName : `${name} ${mName}`; // "مازدا 3", not "مازدا مازدا 3"
}

export function fitmentLabel(lang: "ar" | "en", f: Fitment): string {
  const years = f.yearFrom === f.yearTo ? `${f.yearFrom}` : lang === "ar" ? `${f.yearFrom} إلى ${f.yearTo}` : `${f.yearFrom}-${f.yearTo}`;
  return `${vehicleName(lang, f.make, f.model)} ${years}`;
}

// ---------- Parsing "هوندا أكورد 2018-2022" ----------
const key = (s: string) => normalizeSearch(s).replace(/[()\-_./]+/g, " ").replace(/\s+/g, " ").trim();
/** "إف 150" also as "إف150"; "Rocky / Feroza" and "هايلكس (قديم)" also by each part. */
function aliases(name: string): string[] {
  const parts = [name, ...name.split(/\s*[/()]\s*/)];
  return [...new Set(parts.map(key).filter((k) => k.length > 0))];
}
type Alias = { k: string; make: string; model?: string };
const makeAliases: Alias[] = MAKES.flatMap((m) => [m.en, m.ar, ...m.also].flatMap((n) => aliases(n).map((k) => ({ k, make: m.slug })))).sort(
  (a, b) => b.k.length - a.k.length,
);
const modelAliases: Alias[] = MAKES.flatMap((m) =>
  m.models.flatMap((x) => [...new Set([...aliases(x.en), ...aliases(x.ar)])].map((k) => ({ k, make: m.slug, model: x.slug }))),
).sort((a, b) => b.k.length - a.k.length);

const squash = (s: string) => s.replace(/ /g, "");
const hasWord = (text: string, k: string) => ` ${text} `.includes(` ${k} `) || (k.length >= 3 && text.split(" ").some((w) => w === squash(k)));

export function parseFitment(line: string): Fitment | null {
  let text = key(line.replace(/[–—]/g, "-").replace(/(\d{4})\s*-\s*(\d{4})/g, "$1 إلى $2"));
  if (!text) return null;
  let years: [number, number] | null = null;
  const range = text.match(/\b((?:19|20)\d{2})\s*(?:الي|to|حتي)\s*((?:19|20)\d{2})\b/);
  // The last year-like number is the year; "بيجو 2008 2015" is the model 2008 in year 2015.
  const single = [...text.matchAll(/\b((?:19|20)\d{2})\b/g)].at(-1);
  if (range) {
    years = [Number(range[1]), Number(range[2])];
    text = text.replace(range[0], " ");
  } else if (single) {
    years = [Number(single[1]), Number(single[1])];
    text = text.slice(0, single.index) + " " + text.slice(single.index! + 4);
  }
  text = text.replace(/\s+/g, " ").trim();

  // Makes in the order they are written, so "GMC Hummer EV" is a GMC.
  const makes = [...new Set(makeAliases.filter((a) => hasWord(text, a.k)).sort((a, b) => ` ${text} `.indexOf(` ${a.k} `) - ` ${text} `.indexOf(` ${b.k} `)).map((a) => a.make))];
  let model: Alias | undefined;
  for (const mk of makes) {
    model = modelAliases.find((a) => a.make === mk && hasWord(text, a.k));
    if (model) break;
  }
  if (!makes.length) {
    // Model without a make ("كامري 2015"): only when one make has it.
    const best = modelAliases.find((a) => a.k.length >= 3 && !/^\d+$/.test(a.k) && hasWord(text, a.k));
    const owners = new Set(modelAliases.filter((a) => a.k === best?.k).map((a) => a.make));
    if (best && owners.size === 1) model = best;
  }
  if (!model?.model) return null;
  const info = findModel(model.make, model.model)!;
  const [a, b] = years ?? [info.from, info.to ?? lastYear()];
  const lo = Math.min(a, b);
  const hi = Math.max(a, b);
  if (hi < 1950 || hi > lastYear() + 1) return null;
  return { make: model.make, model: model.model, yearFrom: lo, yearTo: hi };
}

/** One vehicle per line (";" and "؛" and "|" also separate). */
export function parseFitments(text: string): { fitments: Fitment[]; unknown: string[] } {
  const fitments = new Map<string, Fitment>();
  const unknown: string[] = [];
  for (const raw of text.split(/[\n;؛|]+/).map((s) => s.trim()).filter(Boolean).slice(0, 200)) {
    const f = parseFitment(raw);
    if (f) fitments.set(`${f.make}/${f.model}/${f.yearFrom}/${f.yearTo}`, f);
    else unknown.push(raw.slice(0, 80));
  }
  return { fitments: [...fitments.values()], unknown };
}

/** Text added to a product's search index so "كامري 2015" finds it even if its name has no car. */
export function fitmentSearchText(fits: Fitment[]): string {
  const words = new Set<string>();
  for (const f of fits) {
    words.add(vehicleName("ar", f.make, f.model));
    words.add(vehicleName("en", f.make, f.model));
    for (let y = f.yearFrom; y <= Math.min(f.yearTo, f.yearFrom + 60); y++) words.add(String(y));
  }
  return normalizeSearch([...words].join(" "));
}

/**
 * Splits a product name into the part and the car it is for, so a card can give the car and
 * years a line of their own: "فحمات أمامية تويوتا كامري 2018 إلى 2020 - أصلي" becomes
 * "فحمات أمامية - أصلي" and "تويوتا كامري 2018 إلى 2020". A name without a known car stays
 * whole, and the car then comes from the product's fitments.
 */
export function splitPartName(lang: "ar" | "en", name: string, fits: Fitment[] = []): { part: string; car: string | null } {
  const whole = { part: name, car: fits.map((f) => fitmentLabel(lang, f)).join(lang === "ar" ? "، " : ", ") || null };
  const make = MAKES.map((m) => ({ name: m[lang], at: ` ${name} `.indexOf(` ${m[lang]} `) }))
    .filter((m) => m.at >= 0)
    .sort((a, b) => a.at - b.at || b.name.length - a.name.length)[0];
  if (!make) return whole;
  let part: string;
  let car: string;
  if (make.at > 0) {
    // Part first, then the car, then an optional " - أصلي"
    const rest = name.slice(make.at);
    const dash = rest.indexOf(" - ");
    car = (dash < 0 ? rest : rest.slice(0, dash)).trim();
    part = name.slice(0, make.at).trim() + (dash < 0 ? "" : rest.slice(dash));
  } else {
    // Car first: it ends at the years ("Toyota Camry 2018-2020 Front Bumper")
    const m = name.match(/^(.*?\b(?:19|20)\d{2}(?:\s*(?:-|to|إلى)\s*(?:19|20)\d{2})?)\s+(\S.*)$/);
    if (!m) return whole;
    [, car, part] = m;
  }
  return parseFitment(car) ? { part, car } : whole;
}
