import Link from "next/link";
import type { Dict, Locale } from "@/lib/i18n";
import { pick, t } from "@/lib/i18n";
import { formatSar } from "@/lib/format";
import { isAvailable } from "@/lib/pricing";
import type { ProductCardData } from "@/lib/products";
import { splitPartName } from "@/lib/vehicles";

export function ProductImage({ src, alt, className = "" }: { src?: string | null; alt: string; className?: string }) {
  if (!src) {
    return (
      <div className={`flex items-center justify-center bg-paper text-muted ${className}`} aria-hidden>
        <svg viewBox="0 0 48 48" className="h-12 w-12 opacity-40" fill="none" stroke="currentColor" strokeWidth="2">
          <path d="M24 6 39.6 15v18L24 42 8.4 33V15Z" />
          <circle cx="24" cy="24" r="6" />
        </svg>
      </div>
    );
  }
  // eslint-disable-next-line @next/next/no-img-element -- supplier images come from many hosts
  return <img src={src} alt={alt} loading="lazy" className={`object-contain ${className}`} />;
}

/** Our own "where it sits in the car" drawings. Their lower part is small text that can't be read on a card. */
const isDrawing = (url?: string) => !!url && /^\/parts\/[^/]+\.png$/.test(url);

export function ProductCard({
  p,
  dict,
  locale,
  exact = false,
}: {
  p: ProductCardData;
  dict: Dict;
  locale: Locale;
  exact?: boolean;
}) {
  const name = pick(locale, p.nameAr, p.nameEn);
  const { part, car } = splitPartName(locale, name, p.fitments);
  const out = !isAvailable(p);
  const photo = p.images[0]?.url;
  const drawing = isDrawing(photo);
  return (
    <Link
      href={`/${locale}/p/${p.id}`}
      className="group card flex flex-col overflow-hidden transition hover:-translate-y-0.5 hover:border-ink/25 hover:shadow-sm"
    >
      {/* The same square for every picture, so the cards of a row line up */}
      <div className="relative flex aspect-square min-h-0 items-center bg-white p-3">
        {/* A drawing is cut to its upper part: the car and the part */}
        <ProductImage src={photo} alt={name} className={drawing ? "aspect-[7/5] w-full object-cover! object-top" : "h-full w-full"} />
        {drawing && <span className="absolute bottom-1.5 start-3 text-[11px] text-muted">{dict.product.drawing}</span>}
        {exact && (
          <span className="absolute start-2 top-2 rounded-md bg-ok px-2 py-0.5 text-[11px] font-semibold text-white">
            {dict.search.exactMatch}
          </span>
        )}
      </div>
      <div className="flex flex-1 flex-col gap-1.5 border-t border-line p-3">
        <div className="flex flex-wrap items-center justify-between gap-x-2 text-xs text-muted">
          <span className="oem max-w-full break-all">{p.oemNumber}</span>
          {p.brand && <span className="shrink-0 font-medium text-ink-2">{p.brand}</span>}
        </div>
        <h3 className="line-clamp-2 text-sm font-medium leading-snug group-hover:text-signal-dark">{part}</h3>
        {car && (
          <p className="text-xs font-medium leading-relaxed text-ink-2">
            {/* Keep "2018 إلى 2020" on one line */}
            {car.replace(/(\d{4}) إلى (\d{4})/g, "$1\u00a0إلى\u00a0$2")}
          </p>
        )}
        <div className="mt-auto flex items-end justify-between pt-1">
          {Number(p.price) > 0 && <span className="text-base font-bold">{formatSar(Number(p.price), locale)}</span>}
          <span className={out ? "rounded-md bg-bad/10 px-2 py-0.5 text-xs font-semibold text-bad" : "text-xs text-ok"}>
            {out
              ? dict.product.outOfStock
              : p.stock !== null && p.stock <= 3
                ? t(dict.product.lowStock, { n: p.stock })
                : dict.product.inStock}
          </span>
        </div>
      </div>
    </Link>
  );
}
