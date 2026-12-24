import type { MetadataRoute } from "next";
import { prisma } from "@/lib/db";
import { OPEN_MAKES } from "@/lib/vehicles";
import { siteUrl } from "@/lib/site";

export const dynamic = "force-dynamic";

// Up to 50,000 URLs per sitemap (Google's limit); newest products first.
export default async function sitemap(): Promise<MetadataRoute.Sitemap> {
  const base = siteUrl();
  const products = await prisma.product.findMany({
    where: { active: true },
    select: { id: true, updatedAt: true },
    orderBy: { updatedAt: "desc" },
    take: 24_000,
  });
  const cats = await prisma.category.findMany({ where: { products: { some: { active: true } } }, select: { slug: true } });
  return [
    ...["ar", "en"].map((l) => ({ url: `${base}/${l}`, changeFrequency: "daily" as const, priority: 1 })),
    ...["ar", "en"].flatMap((l) => [`${base}/${l}/cars`, ...OPEN_MAKES.map((m) => `${base}/${l}/cars/${m}`)]).map((url) => ({ url })),
    ...cats.flatMap((c) => ["ar", "en"].map((l) => ({ url: `${base}/${l}/search?category=${encodeURIComponent(c.slug)}` }))),
    ...products.flatMap((p) => ["ar", "en"].map((l) => ({ url: `${base}/${l}/p/${p.id}`, lastModified: p.updatedAt }))),
  ];
}
