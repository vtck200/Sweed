import Link from "next/link";
import type { Prisma } from "@/generated/prisma/client";
import { prisma } from "@/lib/db";
import { formatSar } from "@/lib/format";
import { getDict } from "@/lib/i18n";
import { normalizeOem, normalizeSearch } from "@/lib/text";
import { PageHeader } from "@/components/admin/ui";
import { Pagination } from "@/components/store/Pagination";
import { ProductImage } from "@/components/store/ProductCard";
import { ActiveToggle } from "./ActiveToggle";

const PAGE = 50;

export default async function ProductsPage({ searchParams }: PageProps<"/admin/products">) {
  const sp = await searchParams;
  const q = typeof sp.q === "string" ? sp.q.trim() : "";
  const supplier = typeof sp.supplier === "string" ? sp.supplier : "";
  const state = typeof sp.state === "string" ? sp.state : "";
  const page = Math.max(1, Number(sp.page) || 1);

  const and: Prisma.ProductWhereInput[] = [];
  if (q) {
    // A part number typed without its dashes; a year inside a sentence is not one.
    const oem = /^[A-Za-z0-9٠-٩\-\s./]+$/.test(q) ? normalizeOem(q).toLowerCase() : "";
    const words = normalizeSearch(q).split(" ").filter(Boolean).slice(0, 6); // any order
    and.push({
      OR: [
        { AND: words.map((w) => ({ searchText: { contains: w } })) },
        ...(oem.length >= 3 ? [{ searchText: { contains: oem } }] : []),
      ],
    });
  }
  if (supplier) and.push({ supplierId: supplier });
  if (state === "active") and.push({ active: true });
  if (state === "hidden") and.push({ active: false });
  if (state === "noprice") and.push({ price: { lte: 0 } });
  if (state === "noimage") and.push({ images: { none: {} } });
  const where: Prisma.ProductWhereInput = and.length ? { AND: and } : {};

  const [products, total, suppliers] = await Promise.all([
    prisma.product.findMany({
      where,
      orderBy: { updatedAt: "desc" },
      skip: (page - 1) * PAGE,
      take: PAGE,
      include: { supplier: { select: { name: true } }, images: { take: 1, orderBy: { sortOrder: "asc" } } },
    }),
    prisma.product.count({ where }),
    prisma.supplier.findMany({ orderBy: { name: "asc" } }),
  ]);
  const href = (p: number) =>
    `/admin/products?${new URLSearchParams({ ...(q ? { q } : {}), ...(supplier ? { supplier } : {}), ...(state ? { state } : {}), page: String(p) })}`;

  return (
    <div>
      <PageHeader title={`المنتجات (${total.toLocaleString("en")})`}>
        <Link href="/admin/import" className="btn-ghost">استيراد Excel</Link>
        <Link href="/admin/images" className="btn-ghost">رفع الصور</Link>
        <Link href="/admin/products/new" className="btn-primary">منتج جديد</Link>
      </PageHeader>
      <form className="mb-4 flex flex-wrap gap-2">
        <input name="q" defaultValue={q} placeholder="رقم القطعة أو الاسم أو الماركة" className="input max-w-xs" />
        <select name="supplier" defaultValue={supplier} className="input w-auto">
          <option value="">كل الموردين</option>
          {suppliers.map((s) => <option key={s.id} value={s.id}>{s.name}</option>)}
        </select>
        <select name="state" defaultValue={state} className="input w-auto">
          <option value="">الكل</option>
          <option value="active">الظاهرة</option>
          <option value="hidden">المخفية</option>
          <option value="noimage">بدون صورة</option>
          <option value="noprice">بدون سعر</option>
        </select>
        <button className="btn-dark">تصفية</button>
      </form>
      <div className="card overflow-x-auto">
        <table className="w-full min-w-[820px] text-sm">
          <thead className="border-b border-line bg-paper text-muted">
            <tr>
              <th className="p-3 text-start font-medium">المنتج</th>
              <th className="p-3 text-start font-medium">رقم القطعة</th>
              <th className="p-3 text-start font-medium">المورد</th>
              <th className="p-3 text-start font-medium">التكلفة</th>
              <th className="p-3 text-start font-medium">سعر البيع</th>
              <th className="p-3 text-start font-medium">المخزون</th>
              <th className="p-3 text-start font-medium">ظاهر</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-line">
            {products.map((p) => (
              <tr key={p.id} className="hover:bg-paper">
                <td className="p-3">
                  <Link href={`/admin/products/${p.id}`} className="flex items-center gap-3 hover:underline">
                    <ProductImage src={p.images[0]?.url} alt="" className="h-10 w-10 shrink-0 rounded bg-white" />
                    <span className="line-clamp-2">{p.nameAr}</span>
                  </Link>
                </td>
                <td className="p-3"><span className="oem">{p.oemNumber}</span>{p.brand && <span className="block text-xs text-muted">{p.brand}</span>}</td>
                <td className="p-3">{p.supplier.name}</td>
                <td className="p-3">{Number(p.cost) > 0 ? formatSar(Number(p.cost), "ar") : "—"}</td>
                <td className="p-3 font-semibold">{Number(p.price) > 0 ? formatSar(Number(p.price), "ar") : <span className="text-warn">بدون سعر{p.active && <span className="block text-xs font-normal text-muted">تظهر: غير متوفرة الآن</span>}</span>}</td>
                <td className="num p-3">{p.stock ?? "—"}</td>
                <td className="p-3"><ActiveToggle id={p.id} active={p.active} /></td>
              </tr>
            ))}
            {products.length === 0 && (
              <tr><td colSpan={7} className="p-8 text-center text-muted">لا توجد منتجات.</td></tr>
            )}
          </tbody>
        </table>
      </div>
      <Pagination page={page} pages={Math.max(1, Math.ceil(total / PAGE))} hrefFor={href} dict={getDict("ar")} />
    </div>
  );
}
