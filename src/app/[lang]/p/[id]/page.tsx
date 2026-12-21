import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { getDict, isLocale, pick, t } from "@/lib/i18n";
import { formatSar } from "@/lib/format";
import { getProduct, isAvailable, sameOem } from "@/lib/products";
import { ProductCard, ProductImage } from "@/components/store/ProductCard";
import { AddToCart } from "./AddToCart";

export const dynamic = "force-dynamic";

export async function generateMetadata({ params }: PageProps<"/[lang]/p/[id]">): Promise<Metadata> {
  const { lang, id } = await params;
  if (!isLocale(lang)) return {};
  const p = await getProduct(id);
  if (!p) return {};
  const name = pick(lang, p.nameAr, p.nameEn);
  const title = `${name} ${p.oemNumber}${p.brand ? ` - ${p.brand}` : ""}`;
  const desc = pick(lang, p.descriptionAr || "", p.descriptionEn) || `${name} - ${p.oemNumber}`;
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
  const others = await sameOem(p.oemNormalized, p.id);
  const name = pick(lang, p.nameAr, p.nameEn);
  const description = pick(lang, p.descriptionAr || "", p.descriptionEn);
  const available = isAvailable(p.stock);
  const site = process.env.NEXT_PUBLIC_SITE_URL || "";

  const jsonLd = {
    "@context": "https://schema.org",
    "@type": "Product",
    name,
    sku: p.oemNumber,
    mpn: p.oemNumber,
    brand: p.brand ? { "@type": "Brand", name: p.brand } : undefined,
    image: p.images.map((i) => i.url),
    description: description || undefined,
    offers: {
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
        <div className="space-y-3">
          <div className="card aspect-square overflow-hidden bg-white p-6">
            <ProductImage src={p.images[0]?.url} alt={name} className="h-full w-full" />
          </div>
          {p.images.length > 1 && (
            <div className="grid grid-cols-5 gap-2">
              {p.images.slice(1, 6).map((img) => (
                <a key={img.id} href={img.url} target="_blank" rel="noreferrer" className="card aspect-square overflow-hidden bg-white p-1">
                  <ProductImage src={img.url} alt={name} className="h-full w-full" />
                </a>
              ))}
            </div>
          )}
        </div>

        <div className="space-y-5">
          <div className="space-y-2">
            {p.brand && <p className="text-sm font-semibold uppercase tracking-wide text-signal-dark">{p.brand}</p>}
            <h1 className="text-2xl font-bold leading-snug md:text-3xl">{name}</h1>
          </div>

          <dl className="card divide-y divide-line text-sm">
            <div className="flex justify-between gap-4 p-3">
              <dt className="text-muted">{dict.product.oem}</dt>
              <dd className="oem font-semibold">{p.oemNumber}</dd>
            </div>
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
          </dl>

          <div className="space-y-1">
            <p className="text-3xl font-bold">{formatSar(Number(p.price), lang)}</p>
            <p className="text-xs text-muted">{dict.product.vatIncluded}</p>
            <p className={`text-sm font-medium ${available ? "text-ok" : "text-bad"}`}>
              {!available
                ? dict.product.outOfStock
                : p.stock !== null && p.stock <= 3
                  ? t(dict.product.lowStock, { n: p.stock })
                  : dict.product.inStock}
            </p>
          </div>

          {available && <AddToCart productId={p.id} maxQty={p.stock ?? 20} />}

          <p className="rounded-lg bg-signal-soft p-3 text-sm text-ink-2">{dict.product.checkFitment}</p>

          {description && (
            <section className="space-y-2">
              <h2 className="font-semibold">{dict.product.description}</h2>
              <p className="whitespace-pre-line text-sm leading-7 text-ink-2">{description}</p>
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
