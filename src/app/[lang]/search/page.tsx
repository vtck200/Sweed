import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { getDict, isLocale, pick, t } from "@/lib/i18n";
import { prisma } from "@/lib/db";
import { getBrands, searchProducts, storeCategories, type SearchParams } from "@/lib/products";
import { ProductCard } from "@/components/store/ProductCard";
import { FilterPanel } from "@/components/store/FilterPanel";
import { Pagination } from "@/components/store/Pagination";

export const dynamic = "force-dynamic";

type SP = Record<string, string | string[] | undefined>;
const one = (v: string | string[] | undefined) => (Array.isArray(v) ? v[0] : v) || "";

export async function generateMetadata({ params, searchParams }: PageProps<"/[lang]/search">): Promise<Metadata> {
  const { lang } = await params;
  if (!isLocale(lang)) return {};
  const dict = getDict(lang);
  const q = one((await searchParams).q as string | undefined);
  return {
    title: q ? t(dict.search.resultsFor, { q: `\u2068${q}\u2069` }) : dict.search.allProducts,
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
    inStock: one(sp.stock) === "1",
    sort: (["relevance", "price_asc", "price_desc", "newest"] as const).find((s) => s === sortRaw),
    page: Number(one(sp.page)) || 1,
  };
  const [result, categories, brands] = await Promise.all([
    searchProducts(query),
    storeCategories(),
    getBrands(),
  ]);
  const currentCat =
    categories.find((c) => c.slug === query.category) ??
    (query.category ? await prisma.category.findUnique({ where: { slug: query.category } }) : null);
  const title = query.q
    ? t(dict.search.resultsFor, { q: `\u2068${query.q}\u2069` }) // isolate: keeps part numbers in order inside Arabic
    : currentCat
      ? pick(lang, currentCat.nameAr, currentCat.nameEn)
      : dict.search.allProducts;

  const hrefFor = (page: number) => {
    const u = new URLSearchParams();
    for (const [k, v] of Object.entries(sp)) if (k !== "page" && one(v)) u.set(k, one(v));
    if (page > 1) u.set("page", String(page));
    return `/${lang}/search?${u.toString()}`;
  };

  return (
    <div className="grid gap-6 lg:grid-cols-[240px_1fr]">
      <aside>
        <FilterPanel
          title={dict.search.filters}
          active={[query.category, query.brand, query.inStock, query.sort && query.sort !== "relevance"].filter(Boolean).length}
        >
        <form method="get" action={`/${lang}/search`} className="space-y-4">
          {query.q && <input type="hidden" name="q" value={query.q} />}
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
        {result.items.length === 0 ? (
          <div className="card p-10 text-center">
            <p className="text-lg font-semibold">{dict.search.none}</p>
            <p className="mt-2 text-sm text-muted">{dict.search.noneHint}</p>
          </div>
        ) : (
          <div className="grid grid-cols-2 gap-3 md:grid-cols-3 xl:grid-cols-4">
            {result.items.map((p) => (
              <ProductCard key={p.id} p={p} dict={dict} locale={lang} exact={result.exactIds.has(p.id)} />
            ))}
          </div>
        )}
        <Pagination page={result.page} pages={result.pages} hrefFor={hrefFor} dict={dict} />
      </section>
    </div>
  );
}
