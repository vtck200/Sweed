import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { getDict, isLocale } from "@/lib/i18n";
import { COUNTRIES, MAKES, isOpenMake } from "@/lib/vehicles";
import { MakeCard } from "@/components/store/MakeCard";
import { MakeLogo } from "@/components/store/MakeLogo";
import { VehiclePicker } from "@/components/store/VehiclePicker";

export async function generateMetadata({ params }: PageProps<"/[lang]/cars">): Promise<Metadata> {
  const { lang } = await params;
  if (!isLocale(lang)) return {};
  return { title: getDict(lang).cars.title, alternates: { canonical: `/${lang}/cars`, languages: { ar: "/ar/cars", en: "/en/cars" } } };
}

export default async function CarsPage({ params }: PageProps<"/[lang]/cars">) {
  const { lang } = await params;
  if (!isLocale(lang)) notFound();
  const c = getDict(lang).cars;
  return (
    <div className="space-y-8">
      <h1 className="text-2xl font-bold">{c.title}</h1>
      <VehiclePicker tone="light" />
      {COUNTRIES.map((k) => (
        <section key={k} aria-labelledby={`c-${k}`} className="space-y-3">
          <h2 id={`c-${k}`} className="text-lg font-bold">
            {c[k]}
          </h2>
          <div className="grid grid-cols-2 gap-3 sm:grid-cols-4 lg:grid-cols-6">
            {MAKES.filter((m) => m.country === k).sort((a, b) => Number(isOpenMake(b.slug)) - Number(isOpenMake(a.slug))).map((m) => (
              <MakeCard key={m.slug} slug={m.slug} locale={lang} soon={c.comingSoon} className="card p-4 text-center">
                <MakeLogo slug={m.slug} className="mx-auto mb-3 h-12 w-full max-w-24" />
                <span className="block font-semibold">{m[lang]}</span>
                {lang === "ar" && <span className="block text-xs text-muted" dir="ltr">{m.en}</span>}
              </MakeCard>
            ))}
          </div>
        </section>
      ))}
    </div>
  );
}
