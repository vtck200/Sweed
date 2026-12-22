import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { getDict, isLocale, t } from "@/lib/i18n";
import { findMake } from "@/lib/vehicles";
import { VehiclePicker } from "@/components/store/VehiclePicker";

export async function generateMetadata({ params }: PageProps<"/[lang]/cars/[make]">): Promise<Metadata> {
  const { lang, make } = await params;
  const mk = findMake(make);
  if (!isLocale(lang) || !mk) return {};
  return {
    title: t(getDict(lang).cars.partsFor, { car: mk[lang] }),
    alternates: { canonical: `/${lang}/cars/${mk.slug}`, languages: { ar: `/ar/cars/${mk.slug}`, en: `/en/cars/${mk.slug}` } },
  };
}

export default async function MakePage({ params }: PageProps<"/[lang]/cars/[make]">) {
  const { lang, make } = await params;
  const mk = findMake(make);
  if (!isLocale(lang) || !mk) notFound();
  const dict = getDict(lang);
  return (
    <div className="space-y-6">
      <nav className="text-sm text-muted" aria-label="breadcrumb">
        <Link href={`/${lang}/cars`} className="hover:underline">
          {dict.cars.title}
        </Link>
        <span className="mx-2">/</span>
        {mk[lang]}
      </nav>
      <h1 className="text-2xl font-bold">{t(dict.cars.partsFor, { car: mk[lang] })}</h1>
      <VehiclePicker tone="light" value={{ make: mk.slug }} />
      <section aria-labelledby="models" className="space-y-3">
        <h2 id="models" className="text-lg font-bold">
          {dict.cars.chooseCar}
        </h2>
        <div className="grid grid-cols-2 gap-3 sm:grid-cols-3 lg:grid-cols-5">
          {mk.models.map((m) => (
            <Link key={m.slug} href={`/${lang}/search?make=${mk.slug}&model=${m.slug}`} className="card p-4 transition hover:border-signal hover:text-signal-dark">
              <span className="block font-semibold">{m[lang]}</span>
              {lang === "ar" && m.ar !== m.en && <span className="block text-xs text-muted" dir="ltr">{m.en}</span>}
            </Link>
          ))}
        </div>
      </section>
    </div>
  );
}
