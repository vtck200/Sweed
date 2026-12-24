import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { getDict, isLocale, t } from "@/lib/i18n";
import { modelsWithParts } from "@/lib/products";
import { findMake, isOpenMake, type VehicleModel } from "@/lib/vehicles";
import { MakeLogo } from "@/components/store/MakeLogo";
import { VehiclePicker } from "@/components/store/VehiclePicker";

export async function generateMetadata({ params }: PageProps<"/[lang]/cars/[make]">): Promise<Metadata> {
  const { lang, make } = await params;
  const mk = findMake(make);
  if (!isLocale(lang) || !mk) return {};
  return {
    title: t(getDict(lang).cars.partsFor, { car: mk[lang] }),
    ...(isOpenMake(mk.slug) ? {} : { robots: { index: false } }),
    alternates: { canonical: `/${lang}/cars/${mk.slug}`, languages: { ar: `/ar/cars/${mk.slug}`, en: `/en/cars/${mk.slug}` } },
  };
}

export default async function MakePage({ params }: PageProps<"/[lang]/cars/[make]">) {
  const { lang, make } = await params;
  const mk = findMake(make);
  if (!isLocale(lang) || !mk) notFound();
  const dict = getDict(lang);
  const open = isOpenMake(mk.slug);
  const stocked = open ? await modelsWithParts(mk.slug) : new Set<string>();
  const withParts = mk.models.filter((m) => stocked.has(m.slug));
  const others = mk.models.filter((m) => !stocked.has(m.slug));
  const grid = (models: VehicleModel[], kind: "parts" | "plain" | "quiet") => (
    <div className="grid grid-cols-2 gap-3 sm:grid-cols-3 lg:grid-cols-5">
      {models.map((m) => (
        <Link
          key={m.slug}
          href={`/${lang}/search?make=${mk.slug}&model=${m.slug}`}
          className={`card p-4 transition hover:border-signal hover:text-signal-dark ${kind === "quiet" ? "bg-transparent text-muted" : ""}`}
        >
          <span className={`block ${kind === "quiet" ? "font-medium" : "font-semibold"}`}>{m[lang]}</span>
          {lang === "ar" && m.ar !== m.en && <span className="block text-xs text-muted" dir="ltr">{m.en}</span>}
          {kind === "parts" && (
            <span className="mt-2 inline-block rounded-full bg-signal-soft px-2.5 py-0.5 text-xs font-semibold text-signal-dark">{dict.cars.hasParts}</span>
          )}
        </Link>
      ))}
    </div>
  );
  return (
    <div className="space-y-6">
      <nav className="text-sm text-muted" aria-label="breadcrumb">
        <Link href={`/${lang}/cars`} className="hover:underline">
          {dict.cars.title}
        </Link>
        <span className="mx-2">/</span>
        {mk[lang]}
      </nav>
      <div className="flex items-center gap-3">
        <span className="grid h-14 w-14 shrink-0 place-items-center rounded-xl border border-line bg-white p-2">
          <MakeLogo slug={mk.slug} className="h-full w-full" />
        </span>
        <h1 className="text-2xl font-bold">{t(dict.cars.partsFor, { car: mk[lang] })}</h1>
      </div>
      {withParts.length === 0 && (
        <div className="card p-6 text-center">
          <p className="text-lg font-semibold">{t(dict.cars.makeSoon, { car: mk[lang] })}</p>
          <p className="mt-2 text-sm text-muted">{dict.cars.soonHint}</p>
          {!open && (
            <Link href={`/${lang}/cars`} className="btn-primary mt-5">
              {dict.cars.allMakes}
            </Link>
          )}
        </div>
      )}
      {open && (
        <>
          <VehiclePicker tone="light" value={{ make: mk.slug }} />
          <section aria-labelledby="models" className="space-y-3">
            <h2 id="models" className="text-lg font-bold">
              {dict.cars.chooseCar}
            </h2>
            {withParts.length > 0 ? grid(withParts, "parts") : grid(others, "plain")}
          </section>
          {withParts.length > 0 && others.length > 0 && (
            <section aria-labelledby="other-models" className="space-y-3">
              <h2 id="other-models" className="text-sm font-medium text-muted">
                {dict.cars.otherModels}
              </h2>
              {grid(others, "quiet")}
            </section>
          )}
        </>
      )}
    </div>
  );
}
