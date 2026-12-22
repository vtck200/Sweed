import Link from "next/link";
import { notFound } from "next/navigation";
import { prisma } from "@/lib/db";
import { getSettings } from "@/lib/settings";
import { computePrice } from "@/lib/pricing";
import { PageHeader } from "@/components/admin/ui";
import { ConfirmButton } from "@/components/admin/ConfirmButton";
import { ProductForm } from "../ProductForm";
import { ImageManager } from "./ImageManager";
import { deleteProduct } from "../../../actions";

export default async function EditProduct({ params, searchParams }: PageProps<"/admin/products/[id]">) {
  const { id } = await params;
  const sp = await searchParams;
  const [product, suppliers, categories, settings] = await Promise.all([
    prisma.product.findUnique({ where: { id }, include: { fitments: { orderBy: [{ make: "asc" }, { model: "asc" }, { yearFrom: "asc" }] }, images: { orderBy: { sortOrder: "asc" } }, _count: { select: { orderItems: true } } } }),
    prisma.supplier.findMany({ orderBy: { name: "asc" }, select: { id: true, name: true } }),
    prisma.category.findMany({ orderBy: { nameAr: "asc" }, select: { id: true, nameAr: true } }),
    getSettings(),
  ]);
  if (!product) notFound();
  const cost = Number(product.cost);
  return (
    <div className="max-w-4xl space-y-6">
      <PageHeader title={product.nameAr}>
        <Link href={`/ar/p/${product.id}`} target="_blank" className="btn-ghost">عرض في المتجر ↗</Link>
        <ConfirmButton action={deleteProduct.bind(null, product.id)} confirm="حذف المنتج نهائياً؟ الطلبات السابقة ما تتأثر.">
          حذف
        </ConfirmButton>
      </PageHeader>
      {sp.created === "1" && <p className="rounded-lg bg-ok/10 p-3 text-sm text-ok">تم إنشاء المنتج. تقدر تضيف الصور الحين.</p>}
      <ImageManager productId={product.id} images={product.images.map((i) => ({ id: i.id, url: i.url }))} />
      <ProductForm
        product={{
          ...product,
          cost,
          price: Number(product.price),
        }}
        computedPrice={computePrice(cost, settings)}
        suppliers={suppliers}
        categories={categories}
      />
      {product._count.orderItems > 0 && <p className="text-sm text-muted">هذا المنتج موجود في {product._count.orderItems} طلب.</p>}
    </div>
  );
}
