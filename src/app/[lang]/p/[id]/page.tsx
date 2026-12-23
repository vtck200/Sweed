import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { getDict, isLocale, pick, t } from "@/lib/i18n";
import { formatSar } from "@/lib/format";
import { isAvailable } from "@/lib/pricing";
import { getProduct, sameOem } from "@/lib/products";
import { getSettings } from "@/lib/settings";
import { fitmentLabel } from "@/lib/vehicles";
import { siteUrl } from "@/lib/site";
import { searchableDescription } from "@/lib/text";
import { whatsappLink } from "@/lib/phone";
import { ProductCard, ProductImage } from "@/components/store/ProductCard";
import { Description } from "@/components/store/Description";
import { Gallery } from "@/components/store/Gallery";
import { AddToCart } from "./AddToCart";

export const dynamic = "force-dynamic";

export async function generateMetadata({ params }: PageProps<"/[lang]/p/[id]">): Promise<Metadata> {
  const { lang, id } = await params;
  if (!isLocale(lang)) return {};
  const p = await getProduct(id);
  if (!p) return {};
  const name = pick(lang, p.nameAr, p.nameEn);
  const title = `${name} ${p.oemNumber}${p.brand ? ` - ${p.brand}` : ""}`;
  const desc = searchableDescription(pick(lang, p.descriptionAr || "", p.descriptionEn)) || `${name} - ${p.oemNumber}`;
  return {
    title,
    description: desc.slice(0, 160),
    alternates: { canonical: `/${lang}/p/${p.id}`, languages: { ar: `/ar/p/${p.id}`, en: `/en/p/${p.id}` } },
    openGraph: { title, description: desc.slice(0, 160), images: p.images[0] ? [p.images[0].url] : undefined },
  };
}

export default async function ProductPage({ params }: PageProps<"/[lang]/p/[id]">) {
  const { lang, id } = await params;
  if (!isLocale(lang)) notFound();
  const dict = getDict(lang);
  const p = await getProduct(id);
  if (!p) notFound();
  const [others, settings] = await Promise.all([sameOem(p.oemNormalized, p.id), getSettings()]);
  const name = pick(lang, p.nameAr, p.nameEn);
  const description = pick(lang, p.descriptionAr || "", p.descriptionEn);
  const available = isAvailable(p);
  const priced = Number(p.price) > 0;
  const site = siteUrl();
  const ask = settings.storePhone
    ? whatsappLink(settings.storePhone, t(available ? dict.product.askMessage : dict.product.askStockMessage, { oem: p.oemNumber, name }))
    : null;

  const jsonLd = {
    "@context": "https://schema.org",
    "@type": "Product",
    name,
    sku: p.oemNumber,
    mpn: p.oemNumber,
    brand: p.brand ? { "@type": "Brand", name: p.brand } : undefined,
    image: p.images.map((i) => new URL(i.url, site).toString()),
    description: description || undefined,
    offers: priced && {
      "@type": "Offer",
      priceCurrency: "SAR",
      price: Number(p.price).toFixed(2),
      availability: available ? "https://schema.org/InStock" : "https://schema.org/OutOfStock",
      url: `${site}/${lang}/p/${p.id}`,
    },
  };

  return (
    <div className="space-y-10">
      <script type="application/ld+json" dangerouslySetInnerHTML={{ __html: JSON.stringify(jsonLd).replace(/</g, "\\u003c") }} />
      <nav className="text-sm text-muted" aria-label="breadcrumb">
        <Link href={`/${lang}`} className="hover:underline">
          {dict.nav.home}
        </Link>
        {p.category && (
          <>
            <span className="mx-2">/</span>
            <Link href={`/${lang}/search?category=${encodeURIComponent(p.category.slug)}`} className="hover:underline">
              {pick(lang, p.category.nameAr, p.category.nameEn)}
            </Link>
          </>
        )}
      </nav>

      <div className="grid gap-8 md:grid-cols-2">
        {p.images.length > 0 ? (
          <Gallery images={p.images.map((i) => i.url)} name={name} />
        ) : (
          <div className="card aspect-[5/4] overflow-hidden bg-white p-4 md:aspect-square md:p-6">
            <ProductImage alt={name} className="h-full w-full" />
          </div>
        )}

        <div className="space-y-5">
          <div className="space-y-2">
            {p.brand && <p className="text-sm font-semibold uppercase tracking-wide text-signal-dark">{p.brand}</p>}
            <h1 className="text-2xl font-bold leading-snug md:text-3xl">{name}</h1>
            <p className="text-sm text-muted">
              {dict.product.oem}: <span className="oem text-base font-semibold text-ink">{p.oemNumber}</span>
            </p>
          </div>

          <div className="space-y-1">
            {priced && (
              <>
                <p className="text-3xl font-bold">{formatSar(Number(p.price), lang)}</p>
                <p className="text-xs text-muted">{dict.product.vatIncluded}</p>
              </>
            )}
            <p className={available ? "text-sm font-medium text-ok" : "inline-block rounded-lg bg-bad/10 px-4 py-2 text-lg font-bold text-bad"}>
              {!available
                ? dict.product.outOfStock
                : p.stock !== null && p.stock <= 3
                  ? t(dict.product.lowStock, { n: p.stock })
                  : dict.product.inStock}
            </p>
          </div>

          {available && <AddToCart productId={p.id} maxQty={p.stock ?? 20} price={formatSar(Number(p.price), lang)} />}
          {!available && ask && (
            <a href={ask} target="_blank" rel="noreferrer" className="btn-primary w-full py-3.5 text-base">
              <svg viewBox="0 0 24 24" className="h-5 w-5 shrink-0" fill="none" stroke="currentColor" strokeWidth="2" strokeLinejoin="round" aria-hidden>
                <path d="M4 20l1.3-4A8 8 0 1 1 8.2 18.9Z" />
              </svg>
              {dict.product.askWhatsapp}
            </a>
          )}

          <div className="space-y-2 rounded-lg bg-signal-soft p-3 text-sm text-ink-2">
            <p>{dict.product.checkFitment}</p>
            {available && ask && (
              <a href={ask} target="_blank" rel="noreferrer" className="inline-block font-semibold text-signal-dark hover:underline">
                {dict.product.askWhatsapp}
              </a>
            )}
          </div>

          {(p.brand || p.category || p.fitments.length > 0) && (
            <dl className="card divide-y divide-line text-sm">
              {p.brand && (
                <div className="flex justify-between gap-4 p-3">
                  <dt className="text-muted">{dict.product.brand}</dt>
                  <dd className="font-medium">{p.brand}</dd>
                </div>
              )}
              {p.category && (
                <div className="flex justify-between gap-4 p-3">
                  <dt className="text-muted">{dict.product.category}</dt>
                  <dd className="font-medium">{pick(lang, p.category.nameAr, p.category.nameEn)}</dd>
                </div>
              )}
              {p.fitments.length > 0 && (
                <div className="flex justify-between gap-4 p-3">
                  <dt className="shrink-0 text-muted">{dict.cars.fits}</dt>
                  <dd className="space-y-1 text-end font-medium">
                    {p.fitments.map((f) => (
                      <Link key={f.id} href={`/${lang}/search?make=${f.make}&model=${f.model}`} className="block hover:text-signal-dark hover:underline">
                        {fitmentLabel(lang, f)}
                      </Link>
                    ))}
                  </dd>
                </div>
              )}
            </dl>
          )}

          {description && (
            <section className="space-y-3 border-t border-line pt-5">
              <h2 className="text-lg font-bold">{dict.product.description}</h2>
              <Description text={description} locale={lang} />
            </section>
          )}
        </div>
      </div>

      {others.length > 0 && (
        <section className="space-y-4">
          <h2 className="text-xl font-bold">
            {dict.product.related} <span className="oem text-base text-muted">{p.oemNumber}</span>
          </h2>
          <div className="grid grid-cols-2 gap-3 md:grid-cols-4">
            {others.map((o) => (
              <ProductCard key={o.id} p={o} dict={dict} locale={lang} />
            ))}
          </div>
        </section>
      )}
    </div>
  );
}
