import Link from "next/link";
import { notFound } from "next/navigation";
import type { CSSProperties, ReactNode } from "react";
import { getDict, isLocale, pick, t } from "@/lib/i18n";
import { latestProducts, searchProducts, storeCategories, type ProductCardData } from "@/lib/products";
import { categoryPhoto } from "@/lib/home-parts";
import { myCarHref, myCarLabel, serializeCar } from "@/lib/my-car";
import { getMyCar } from "@/lib/my-car-cookie";
import { CarSentence } from "@/components/store/CarSentence";
import { SearchBox } from "@/components/store/SearchBox";
import { MAKES, POPULAR, findMake } from "@/lib/vehicles";
import { MakeLogo } from "@/components/store/MakeLogo";
import { ProductCard, ProductImage } from "@/components/store/ProductCard";

export const dynamic = "force-dynamic";

/** A full-width band with its content lined up with the header. */
function Band({ className = "", labelledBy, children }: { className?: string; labelledBy?: string; children: ReactNode }) {
  return (
    <section aria-labelledby={labelledBy} className={className}>
      <div className="mx-auto max-w-7xl space-y-6 px-4 py-10 md:py-13">{children}</div>
    </section>
  );
}

function BandTitle({ id, children, more }: { id: string; children: ReactNode; more?: ReactNode }) {
  return (
    <div className="flex flex-wrap items-baseline justify-between gap-x-4 gap-y-1">
      <h2 id={id} className="text-2xl font-bold md:text-[1.75rem]">
        {children}
      </h2>
      {more}
    </div>
  );
}

const moreLink = "shrink-0 text-sm font-medium text-signal-dark hover:underline";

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
  const cards = (items: ProductCardData[]) => (
    <div className="grid grid-cols-2 gap-3 md:grid-cols-3 md:gap-4 lg:grid-cols-4">
      {items.map((p) => (
        <ProductCard key={p.id} p={p} dict={dict} locale={lang} />
      ))}
    </div>
  );

  return (
    <div data-wide>
      <Band className="bg-signal text-ink">
        <h1 className="sr-only">{dict.meta.title}</h1>
        {/* The key starts the sentence over when the saved car is changed or removed */}
        <CarSentence key={myCar ? serializeCar(myCar) : ""} />
      </Band>

      {myCar && carParts && (
        <Band labelledBy="my-car" className="bg-card">
          <BandTitle
            id="my-car"
            more={
              carParts.total > 0 && (
                <Link href={myCarHref(lang, myCar)} className={moreLink}>
                  {dict.home.viewAll} ({carParts.total})
                </Link>
              )
            }
          >
            {t(dict.cars.partsFor, { car: myCarLabel(lang, myCar) })}
          </BandTitle>
          {carParts.total > 0 ? (
            cards(carParts.items.slice(0, 8))
          ) : (
            <div className="card p-6 text-center">
              <p className="font-semibold">{dict.cars.soon}</p>
              <p className="mt-2 text-sm text-muted">{dict.cars.soonHint}</p>
            </div>
          )}
        </Band>
      )}

      {categories.length > 0 && (
        <Band labelledBy="cats">
          <BandTitle id="cats">{dict.home.shopByCategory}</BandTitle>
          {/* The parts stand on a shelf: each item draws its own piece of the line. One row on wide screens, two when there are many */}
          <ul
            style={{ "--shelf": categories.length > 12 ? Math.ceil(categories.length / 2) : categories.length } as CSSProperties}
            className="grid grid-cols-3 gap-y-8 sm:grid-cols-4 md:grid-cols-6 lg:grid-cols-[repeat(var(--shelf),minmax(0,1fr))]"
          >
            {categories.map((c) => {
              const photo = categoryPhoto(c.slug);
              return (
                <li key={c.id}>
                  <Link
                    href={`/${lang}/search?category=${encodeURIComponent(c.slug)}`}
                    className="group flex h-full flex-col text-center font-semibold leading-snug hover:text-signal-dark lg:text-sm xl:text-[0.95rem]"
                  >
                    <span className="flex h-28 items-end justify-center border-b-[6px] border-ink pb-3 transition-colors group-hover:border-signal md:h-32">
                      <ProductImage src={photo} alt="" className={photo ? "max-h-full max-w-[86%]" : "h-20 w-20"} />
                    </span>
                    <span className="px-1 pt-3">{pick(lang, c.nameAr, c.nameEn)}</span>
                  </Link>
                </li>
              );
            })}
          </ul>
        </Band>
      )}

      <Band labelledBy="number" className="bg-ink text-white">
        <div className="grid items-center gap-x-14 gap-y-5 lg:grid-cols-2">
          <div className="space-y-2">
            <h2 id="number" className="text-2xl font-bold md:text-[1.75rem]">
              {dict.home.heroTitle}
            </h2>
            <p className="text-white/75">{dict.home.heroText}</p>
          </div>
          <div className="space-y-3">
            <SearchBox dict={dict} locale={lang} size="lg" />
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
        </div>
      </Band>

      <Band labelledBy="makes" className="bg-signal text-ink">
        <BandTitle
          id="makes"
          more={
            <Link href={`/${lang}/cars`} className="shrink-0 font-semibold underline underline-offset-4 hover:no-underline">
              {dict.cars.allMakes} ({MAKES.length})
            </Link>
          }
        >
          {dict.cars.shopByMake}
        </BandTitle>
        <div className="grid grid-cols-3 gap-3 sm:grid-cols-4 lg:grid-cols-6">
          {POPULAR.map((s) => findMake(s)!).map((m) => (
            <Link
              key={m.slug}
              href={`/${lang}/cars/${m.slug}`}
              className="flex flex-col items-center gap-3 rounded-xl border-2 border-white bg-white px-2 pb-3 pt-4 text-center font-semibold leading-snug transition-colors hover:border-ink"
            >
              <MakeLogo slug={m.slug} className="h-11 w-full max-w-24 md:h-14 md:max-w-28" />
              {m[lang]}
            </Link>
          ))}
        </div>
      </Band>

      {latest.length > 0 && (
        <Band labelledBy="latest" className="bg-card">
          <BandTitle
            id="latest"
            more={
              <Link href={`/${lang}/search`} className={moreLink}>
                {dict.home.viewAll}
              </Link>
            }
          >
            {dict.home.latest}
          </BandTitle>
          {cards(latest)}
        </Band>
      )}

      <Band labelledBy="how">
        <BandTitle id="how">{dict.home.howTitle}</BandTitle>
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
      </Band>
    </div>
  );
}
