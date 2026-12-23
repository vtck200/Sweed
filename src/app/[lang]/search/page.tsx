import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { getDict, isLocale, pick, t } from "@/lib/i18n";
import { prisma } from "@/lib/db";
import { getBrands, searchProducts, storeCategories, type ProductCardData, type SearchParams } from "@/lib/products";
import { ProductCard } from "@/components/store/ProductCard";
import { VehiclePicker } from "@/components/store/VehiclePicker";
import { findMake, findModel, vehicleName } from "@/lib/vehicles";
import { FilterPanel } from "@/components/store/FilterPanel";
import { Pagination } from "@/components/store/Pagination";
import { noteMissedSearch } from "@/lib/missed-searches";

export const dynamic = "force-dynamic";

type SP = Record<string, string | string[] | undefined>;
const one = (v: string | string[] | undefined) => (Array.isArray(v) ? v[0] : v) || "";

function carFrom(sp: SP) {
  const make = findMake(one(sp.make));
  if (!make) return undefined;
  const model = findModel(make.slug, one(sp.model));
  const year = Number(one(sp.year));
  return { make: make.slug, model: model?.slug, year: year >= 1950 && year <= 2100 ? Math.floor(year) : undefined };
}
type Car = NonNullable<SearchParams["car"]>;
const carLabel = (lang: "ar" | "en", c: Car) => [vehicleName(lang, c.make, c.model), c.year].filter(Boolean).join(" ");

export async function generateMetadata({ params, searchParams }: PageProps<"/[lang]/search">): Promise<Metadata> {
  const { lang } = await params;
  if (!isLocale(lang)) return {};
  const dict = getDict(lang);
  const sp = (await searchParams) as SP;
  const q = one(sp.q);
  const car = carFrom(sp);
  return {
    title: q ? t(dict.search.resultsFor, { q: `\u2068${q}\u2069` }) : car ? t(dict.cars.partsFor, { car: carLabel(lang, car) }) : dict.search.allProducts,
    robots: q ? { index: false, follow: true } : undefined,
  };
}

export default async function SearchPage({ params, searchParams }: PageProps<"/[lang]/search">) {
  const { lang } = await params;
  if (!isLocale(lang)) notFound();
  const dict = getDict(lang);
  const sp = (await searchParams) as SP;
  const sortRaw = one(sp.sort);
  const query: SearchParams = {
    q: one(sp.q),
    category: one(sp.category) || undefined,
    brand: one(sp.brand) || undefined,
    car: carFrom(sp),
    inStock: one(sp.stock) === "1",
    sort: (["relevance", "price_asc", "price_desc", "newest"] as const).find((s) => s === sortRaw),
    page: Number(one(sp.page)) || 1,
  };
  const [result, categories, brands] = await Promise.all([
    searchProducts(query),
    storeCategories(),
    getBrands(),
  ]);
  if (result.total === 0) await noteMissedSearch(query);
  const currentCat =
    categories.find((c) => c.slug === query.category) ??
    (query.category ? await prisma.category.findUnique({ where: { slug: query.category } }) : null);
  const title = query.q
    ? t(dict.search.resultsFor, { q: `\u2068${query.q}\u2069` }) // isolate: keeps part numbers in order inside Arabic
    : query.car
      ? t(dict.cars.partsFor, { car: carLabel(lang, query.car) })
      : currentCat
        ? pick(lang, currentCat.nameAr, currentCat.nameEn)
        : dict.search.allProducts;

  const hrefFor = (page: number) => {
    const u = new URLSearchParams();
    for (const [k, v] of Object.entries(sp)) if (k !== "page" && one(v)) u.set(k, one(v));
    if (page > 1) u.set("page", String(page));
    return `/${lang}/search?${u.toString()}`;
  };

  const grid = (items: ProductCardData[]) => (
    <div className="grid grid-cols-2 gap-3 md:grid-cols-3 xl:grid-cols-4">
      {items.map((p) => (
        <ProductCard key={p.id} p={p} dict={dict} locale={lang} exact={result.exactIds.has(p.id)} />
      ))}
    </div>
  );

  return (
    <div className="space-y-3 sm:space-y-6">
    <VehiclePicker key={JSON.stringify(query.car ?? null)} tone="light" value={query.car} collapse />
    <div className="grid gap-5 sm:gap-6 lg:grid-cols-[240px_1fr]">
      <aside>
        <FilterPanel
          title={dict.search.filters}
          active={[query.category, query.brand, query.inStock, query.sort && query.sort !== "relevance"].filter(Boolean).length}
        >
        <form method="get" action={`/${lang}/search`} className="space-y-4">
          {query.q && <input type="hidden" name="q" value={query.q} />}
          {query.car && <input type="hidden" name="make" value={query.car.make} />}
          {query.car?.model && <input type="hidden" name="model" value={query.car.model} />}
          {query.car?.year && <input type="hidden" name="year" value={query.car.year} />}
          <div>
            <label className="label" htmlFor="f-cat">
              {dict.search.category}
            </label>
            <select id="f-cat" name="category" defaultValue={query.category || ""} className="input">
              <option value="">{dict.search.allCategories}</option>
              {categories.map((c) => (
                <option key={c.id} value={c.slug}>
                  {pick(lang, c.nameAr, c.nameEn)}
                </option>
              ))}
            </select>
          </div>
          <div>
            <label className="label" htmlFor="f-brand">
              {dict.search.brand}
            </label>
            <select id="f-brand" name="brand" defaultValue={query.brand || ""} className="input">
              <option value="">{dict.search.allBrands}</option>
              {brands.map((b) => (
                <option key={b} value={b}>
                  {b}
                </option>
              ))}
            </select>
          </div>
          <div>
            <label className="label" htmlFor="f-sort">
              {dict.search.sort}
            </label>
            <select id="f-sort" name="sort" defaultValue={query.sort || "relevance"} className="input">
              <option value="relevance">{dict.search.sortRelevance}</option>
              <option value="price_asc">{dict.search.sortPriceAsc}</option>
              <option value="price_desc">{dict.search.sortPriceDesc}</option>
              <option value="newest">{dict.search.sortNewest}</option>
            </select>
          </div>
          <label className="flex items-center gap-2 text-sm">
            <input type="checkbox" name="stock" value="1" defaultChecked={query.inStock} className="h-4 w-4 accent-signal" />
            {dict.search.inStockOnly}
          </label>
          <button className="btn-dark w-full" type="submit">
            {dict.search.apply}
          </button>
        </form>
        </FilterPanel>
      </aside>

      <section>
        <div className="mb-4 flex flex-wrap items-baseline justify-between gap-2">
          <h1 className="text-2xl font-bold">{title}</h1>
          <span className="text-sm text-muted">
            {t(dict.search.count, { n: result.total })}
          </span>
        </div>
        {result.corrected && (
          <p className="mb-4 text-sm text-muted">{t(dict.search.corrected, { q: `\u2068${result.corrected}\u2069` })}</p>
        )}
        {result.items.length === 0 ? (
          <div className="card p-6 text-center md:p-8">
            <p className="text-lg font-semibold">{query.car && !query.q ? dict.cars.soon : dict.search.none}</p>
            <p className="mt-2 text-sm text-muted">{query.car && !query.q ? dict.cars.soonHint : dict.search.noneHint}</p>
          </div>
        ) : (
          grid(result.items)
        )}
        {result.closest.length > 0 && (
          <section className="mt-8">
            <h2 className="text-lg font-bold">{dict.search.closest}</h2>
            <p className="mb-3 mt-1 text-sm text-muted">{dict.search.closestHint}</p>
            {grid(result.closest)}
          </section>
        )}
        {result.others.length > 0 && (
          <section className="mt-8">
            <h2 className="mb-3 text-lg font-bold">{dict.search.others}</h2>
            {grid(result.others)}
          </section>
        )}
        <Pagination page={result.page} pages={result.pages} hrefFor={hrefFor} dict={dict} />
      </section>
    </div>
    </div>
  );
}
