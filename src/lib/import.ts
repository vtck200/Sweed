import "server-only";
import { randomUUID } from "node:crypto";
import { prisma } from "./db";
import { getSettings } from "./settings";
import { priceSqlExpression } from "./pricing";
import { slugify } from "./text";
import { fitmentSearchText, type Fitment } from "./vehicles";
import { cleanRow, type CleanRow, type MappedRow, type RowError } from "./import-rows";

export const IMPORT_CHUNK_SIZE = 500;
const MAX_ERRORS_STORED = 200;

/** English names for the categories we suggest in import files. */
const CATEGORY_EN: Record<string, string> = {
  "صدامات وشبوك": "Bumpers & Grilles",
  "كبوت ورفارف": "Hoods & Fenders",
  "شمعات واسطبات": "Lights",
  "مرايا": "Mirrors",
  "أبواب": "Doors",
  "فرامل": "Brakes",
  "فلاتر": "Filters",
  "محرك": "Engine",
  "تبريد": "Cooling",
  "مساحات": "Wipers",
  "تعليق ومحاور": "Suspension & Axles",
  "كهرباء وإشعال": "Electrical & Ignition",
  "زيوت وسوائل": "Oils & Fluids",
};

export { cleanRow, parseNumber } from "./import-rows";
export type { MappedRow, CleanRow, RowError } from "./import-rows";

async function resolveCategories(names: string[]): Promise<Map<string, string>> {
  const map = new Map<string, string>();
  const unique = [...new Set(names.map((n) => n.trim()).filter(Boolean))];
  if (!unique.length) return map;
  const existing = await prisma.category.findMany({
    where: {
      OR: [
        { nameAr: { in: unique, mode: "insensitive" } },
        { nameEn: { in: unique, mode: "insensitive" } },
      ],
    },
  });
  for (const name of unique) {
    const lower = name.toLowerCase();
    const found = existing.find((c) => c.nameAr.toLowerCase() === lower || c.nameEn.toLowerCase() === lower);
    if (found) {
      map.set(name, found.id);
      continue;
    }
    let slug = slugify(name);
    if (await prisma.category.findUnique({ where: { slug } })) slug = `${slug}-${randomUUID().slice(0, 6)}`;
    const created = await prisma.category.create({ data: { slug, nameAr: name, nameEn: CATEGORY_EN[name] ?? name } });
    map.set(name, created.id);
  }
  return map;
}

/** Upserts one chunk of rows for a supplier in a single SQL statement. */
export async function importChunk(supplierId: string, rows: MappedRow[], jobId: string | null = null) {
  const errors: RowError[] = [];
  const carWarnings: RowError[] = []; // imported, but the car was not recognised
  const bySku = new Map<string, CleanRow>();
  for (const r of rows) {
    const res = cleanRow(r);
    if (!res.ok) errors.push(res.error);
    else {
      bySku.set(res.row.supplierSku, res.row); // duplicates in the same chunk: last one wins
      for (const c of res.row.unknownCars) carWarnings.push({ row: r.row, message: `القطعة انضافت، بس السيارة غير معروفة: ${c}` });
    }
  }
  const clean = [...bySku.values()];
  if (!clean.length) return { created: 0, updated: 0, drafts: 0, skipped: errors.length, errors };

  const settings = await getSettings();
  const categories = await resolveCategories(clean.map((r) => r.category || ""));

  // Cars from the file, or the ones already linked, also go into the search text.
  const stored = await prisma.productFitment.findMany({
    where: { product: { supplierId, supplierSku: { in: clean.filter((r) => !r.fitments).map((r) => r.supplierSku) } } },
    select: { make: true, model: true, yearFrom: true, yearTo: true, product: { select: { supplierSku: true } } },
  });
  const storedBySku = new Map<string, Fitment[]>();
  for (const { product, ...f } of stored) storedBySku.set(product.supplierSku, [...(storedBySku.get(product.supplierSku) ?? []), f]);
  const carText = (r: CleanRow) => fitmentSearchText(r.fitments ?? storedBySku.get(r.supplierSku) ?? []);

  const cols = {
    id: clean.map(() => `p${randomUUID().replace(/-/g, "").slice(0, 24)}`),
    sku: clean.map((r) => r.supplierSku),
    oem: clean.map((r) => r.oemNumber),
    oemn: clean.map((r) => r.oemNormalized),
    nameAr: clean.map((r) => r.nameAr),
    nameEn: clean.map((r) => r.nameEn),
    brand: clean.map((r) => r.brand),
    cat: clean.map((r) => (r.category ? categories.get(r.category) ?? null : null)),
    cost: clean.map((r) => r.cost.toFixed(2)),
    stock: clean.map((r) => r.stock),
    descAr: clean.map((r) => r.descriptionAr),
    descEn: clean.map((r) => r.descriptionEn),
    search: clean.map((r) => [r.searchText, carText(r)].filter(Boolean).join(" ")),
    sell: clean.map((r) => (r.sellPrice === null ? null : r.sellPrice.toFixed(2))),
  };

  const price = priceSqlExpression("d.cost", settings);
  const sql = `
    WITH d AS (
      SELECT * FROM unnest(
        $2::text[], $3::text[], $4::text[], $5::text[], $6::text[], $7::text[], $8::text[],
        $9::text[], $10::numeric[], $11::int[], $12::text[], $13::text[], $14::text[], $16::numeric[]
      ) AS t(id, sku, oem, oemn, name_ar, name_en, brand, cat, cost, stock, desc_ar, desc_en, search, sell)
    )
    INSERT INTO "Product" ("id","supplierId","supplierSku","oemNumber","oemNormalized","nameAr","nameEn","brand",
      "categoryId","cost","price","stock","descriptionAr","descriptionEn","searchText","lastImportId","active","createdAt","updatedAt")
    SELECT d.id, $1, d.sku, d.oem, d.oemn, d.name_ar, d.name_en, d.brand, d.cat, d.cost, COALESCE(d.sell, CASE WHEN d.cost > 0 THEN ${price} ELSE 0 END), d.stock,
      d.desc_ar, d.desc_en, d.search, $15, (d.cost > 0 OR d.sell IS NOT NULL), now(), now()
    FROM d
    ON CONFLICT ("supplierId","supplierSku") DO UPDATE SET
      "oemNumber" = EXCLUDED."oemNumber",
      "oemNormalized" = EXCLUDED."oemNormalized",
      "nameAr" = EXCLUDED."nameAr",
      "nameEn" = COALESCE(EXCLUDED."nameEn", "Product"."nameEn"),
      "brand" = COALESCE(EXCLUDED."brand", "Product"."brand"),
      "categoryId" = COALESCE(EXCLUDED."categoryId", "Product"."categoryId"),
      "descriptionAr" = COALESCE(EXCLUDED."descriptionAr", "Product"."descriptionAr"),
      "descriptionEn" = COALESCE(EXCLUDED."descriptionEn", "Product"."descriptionEn"),
      "cost" = CASE WHEN EXCLUDED."cost" > 0 THEN EXCLUDED."cost" ELSE "Product"."cost" END,
      "price" = CASE WHEN EXCLUDED."price" > 0 THEN EXCLUDED."price" ELSE "Product"."price" END,
      "active" = CASE WHEN "Product"."price" = 0 AND EXCLUDED."price" > 0 THEN true ELSE "Product"."active" END,
      "stock" = EXCLUDED."stock",
      "searchText" = EXCLUDED."searchText",
      "lastImportId" = EXCLUDED."lastImportId",
      "updatedAt" = now()
    RETURNING "id", "supplierSku", (xmax = 0) AS inserted, ("price" = 0) AS draft`;

  const result = await prisma.$queryRawUnsafe<{ id: string; supplierSku: string; inserted: boolean; draft: boolean }[]>(
    sql,
    supplierId,
    cols.id,
    cols.sku,
    cols.oem,
    cols.oemn,
    cols.nameAr,
    cols.nameEn,
    cols.brand,
    cols.cat,
    cols.cost,
    cols.stock,
    cols.descAr,
    cols.descEn,
    cols.search,
    jobId,
    cols.sell,
  );

  const withCars = result.flatMap((r) => {
    const fits = bySku.get(r.supplierSku)?.fitments;
    return fits ? [{ productId: r.id, fits }] : [];
  });
  if (withCars.length) {
    await prisma.$transaction([
      prisma.productFitment.deleteMany({ where: { productId: { in: withCars.map((w) => w.productId) } } }),
      prisma.productFitment.createMany({ data: withCars.flatMap((w) => w.fits.map((f) => ({ productId: w.productId, ...f }))), skipDuplicates: true }),
    ]);
  }

  // Attach image URLs to products that have no image yet.
  const imgPairs = result
    .map((r) => ({ productId: r.id, url: bySku.get(r.supplierSku)?.imageUrl }))
    .filter((p): p is { productId: string; url: string } => !!p.url);
  if (imgPairs.length) {
    await prisma.$executeRawUnsafe(
      `INSERT INTO "ProductImage" ("id","productId","url","sortOrder")
       SELECT 'i' || md5(random()::text || t.pid), t.pid, t.url, 0
       FROM unnest($1::text[], $2::text[]) AS t(pid, url)
       WHERE NOT EXISTS (SELECT 1 FROM "ProductImage" pi WHERE pi."productId" = t.pid)`,
      imgPairs.map((p) => p.productId),
      imgPairs.map((p) => p.url),
    );
  }

  const created = result.filter((r) => r.inserted).length;
  return {
    created,
    updated: result.length - created,
    drafts: result.filter((r) => r.draft).length, // hidden: no price yet
    skipped: errors.length + (rows.length - errors.length - clean.length),
    errors: [...errors, ...carWarnings],
  };
}

export async function recordChunk(
  jobId: string,
  res: { created: number; updated: number; skipped: number; errors: RowError[] },
  processed: number,
) {
  const job = await prisma.importJob.findUnique({ where: { id: jobId }, select: { errors: true } });
  const prev = Array.isArray(job?.errors) ? (job!.errors as RowError[]) : [];
  const errors = [...prev, ...res.errors].slice(0, MAX_ERRORS_STORED);
  return prisma.importJob.update({
    where: { id: jobId },
    data: {
      processedRows: { increment: processed },
      created: { increment: res.created },
      updated: { increment: res.updated },
      skipped: { increment: res.skipped },
      errors,
    },
  });
}

/** Hides this supplier's products that were not in the finished import file. */
export async function deactivateMissing(supplierId: string, jobId: string) {
  return prisma.product.updateMany({
    where: { supplierId, active: true, OR: [{ lastImportId: null }, { lastImportId: { not: jobId } }] },
    data: { active: false },
  });
}

/** Re-applies the current markup to every product (after settings change). */
export async function repriceAll() {
  const settings = await getSettings();
  return prisma.$executeRawUnsafe(
    `UPDATE "Product" SET "price" = ${priceSqlExpression('"cost"', settings)}, "updatedAt" = now() WHERE "cost" > 0`,
  );
}
