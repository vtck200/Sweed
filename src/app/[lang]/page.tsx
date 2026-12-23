import Link from "next/link";
import { notFound } from "next/navigation";
import { getDict, isLocale, pick, t } from "@/lib/i18n";
import { latestProducts, searchProducts, storeCategories } from "@/lib/products";
import { myCarHref, myCarLabel } from "@/lib/my-car";
import { getMyCar } from "@/lib/my-car-cookie";
import { SearchBox } from "@/components/store/SearchBox";
import { MyCarPanel } from "@/components/store/MyCar";
import { MAKES, POPULAR, findMake } from "@/lib/vehicles";
import { ProductCard } from "@/components/store/ProductCard";

export const dynamic = "force-dynamic";

export default async function Home({ params }: PageProps<"/[lang]">) {
  const { lang } = await params;
  if (!isLocale(lang)) notFound();
  const dict = getDict(lang);
  const myCar = await getMyCar();
  const [categories, latest, carParts] = await Promise.all([
    storeCategories(),
    latestProducts(8),
    myCar && searchProducts({ car: myCar }),
  ]);

  const steps = [
    [dict.home.how1, dict.home.how1Text],
    [dict.home.how2, dict.home.how2Text],
    [dict.home.how3, dict.home.how3Text],
  ];

  return (
    <div className="space-y-12">
      <section className="relative overflow-hidden rounded-2xl bg-ink px-6 py-10 text-white md:px-12 md:py-16">
        <div
          aria-hidden
          className="pointer-events-none absolute -end-24 -top-24 h-80 w-80 rounded-full border-[40px] border-signal/20"
        />
        <div
          aria-hidden
          className="pointer-events-none absolute -bottom-32 end-40 h-64 w-64 rounded-full border-[28px] border-white/5"
        />
        <div className="relative max-w-2xl space-y-5">
          <h1 className="text-3xl font-bold leading-tight md:text-5xl">{dict.home.heroTitle}</h1>
          <p className="text-base text-white/75 md:text-lg">{dict.home.heroText}</p>
          <SearchBox dict={dict} locale={lang} size="lg" />
          <MyCarPanel />
          <p className="text-sm text-white/60">
            {lang === "ar" ? "أمثلة:" : "Try:"}{" "}
            {[...new Set(latest.map((p) => p.oemNumber)), lang === "ar" ? "فحمات" : "brake pads"].slice(-3).map((ex) => (
              <Link
                key={ex}
                href={`/${lang}/search?q=${encodeURIComponent(ex)}`}
                className="me-2 inline-block rounded-md bg-white/10 px-2 py-0.5 hover:bg-white/20"
              >
                <span className={/[a-z0-9]-/i.test(ex) ? "oem" : ""}>{ex}</span>
              </Link>
            ))}
          </p>
        </div>
      </section>

      {myCar && carParts && (
        <section aria-labelledby="my-car" className="space-y-4">
          <div className="flex items-baseline justify-between gap-3">
            <h2 id="my-car" className="text-xl font-bold">
              {t(dict.cars.partsFor, { car: myCarLabel(lang, myCar) })}
            </h2>
            {carParts.total > 0 && (
              <Link href={myCarHref(lang, myCar)} className="shrink-0 text-sm font-medium text-signal-dark hover:underline">
                {dict.home.viewAll} ({carParts.total})
              </Link>
            )}
          </div>
          {carParts.total > 0 ? (
            <div className="grid grid-cols-2 gap-3 md:grid-cols-3 lg:grid-cols-4">
              {carParts.items.slice(0, 8).map((p) => (
                <ProductCard key={p.id} p={p} dict={dict} locale={lang} />
              ))}
            </div>
          ) : (
            <div className="card p-6 text-center">
              <p className="font-semibold">{dict.cars.soon}</p>
              <p className="mt-2 text-sm text-muted">{dict.cars.soonHint}</p>
            </div>
          )}
        </section>
      )}

      <section aria-labelledby="makes" className="space-y-4">
        <div className="flex items-baseline justify-between">
          <h2 id="makes" className="text-xl font-bold">
            {dict.cars.shopByMake}
          </h2>
          <Link href={`/${lang}/cars`} className="text-sm font-medium text-signal-dark hover:underline">
            {dict.cars.allMakes} ({MAKES.length})
          </Link>
        </div>
        <div className="grid grid-cols-3 gap-3 sm:grid-cols-4 lg:grid-cols-6">
          {POPULAR.map((s) => findMake(s)!).map((m) => (
            <Link key={m.slug} href={`/${lang}/cars/${m.slug}`} className="card p-4 text-center font-semibold transition hover:border-signal hover:text-signal-dark">
              {m[lang]}
            </Link>
          ))}
        </div>
      </section>

      <section aria-labelledby="how" className="space-y-4">
        <h2 id="how" className="text-xl font-bold">
          {dict.home.howTitle}
        </h2>
        <ol className="grid gap-3 md:grid-cols-3">
          {steps.map(([title, text], i) => (
            <li key={title} className="card flex gap-4 p-5">
              <span className="num flex h-9 w-9 shrink-0 items-center justify-center rounded-full bg-signal-soft font-bold text-signal-dark">
                {i + 1}
              </span>
              <div>
                <h3 className="font-semibold">{title}</h3>
                <p className="mt-1 text-sm text-muted">{text}</p>
              </div>
            </li>
          ))}
        </ol>
      </section>

      {categories.length > 0 && (
        <section aria-labelledby="cats" className="space-y-4">
          <h2 id="cats" className="text-xl font-bold">
            {dict.home.shopByCategory}
          </h2>
          <div className="grid grid-cols-2 gap-3 sm:grid-cols-3 lg:grid-cols-6">
            {categories.map((c) => (
              <Link
                key={c.id}
                href={`/${lang}/search?category=${encodeURIComponent(c.slug)}`}
                className="card group p-4 transition hover:border-signal"
              >
                <span className="block font-semibold group-hover:text-signal-dark">{pick(lang, c.nameAr, c.nameEn)}</span>
                <span className="num mt-1 block text-xs text-muted">{c._count.products}</span>
              </Link>
            ))}
          </div>
        </section>
      )}

      {latest.length > 0 && (
        <section aria-labelledby="latest" className="space-y-4">
          <div className="flex items-baseline justify-between">
            <h2 id="latest" className="text-xl font-bold">
              {dict.home.latest}
            </h2>
            <Link href={`/${lang}/search`} className="text-sm font-medium text-signal-dark hover:underline">
              {dict.home.viewAll}
            </Link>
          </div>
          <div className="grid grid-cols-2 gap-3 md:grid-cols-3 lg:grid-cols-4">
            {latest.map((p) => (
              <ProductCard key={p.id} p={p} dict={dict} locale={lang} />
            ))}
          </div>
        </section>
      )}
    </div>
  );
}
