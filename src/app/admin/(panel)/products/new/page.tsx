import Link from "next/link";
import { prisma } from "@/lib/db";
import { PageHeader } from "@/components/admin/ui";
import { ProductForm } from "../ProductForm";

export default async function NewProduct() {
  const [suppliers, categories] = await Promise.all([
    prisma.supplier.findMany({ orderBy: { name: "asc" }, select: { id: true, name: true } }),
    prisma.category.findMany({ orderBy: { nameAr: "asc" }, select: { id: true, nameAr: true } }),
  ]);
  return (
    <div className="max-w-4xl">
      <PageHeader title="منتج جديد" />
      {suppliers.length === 0 ? (
        <p className="card p-5">أضف مورد أول من <Link href="/admin/suppliers" className="underline">صفحة الموردين</Link>.</p>
      ) : (
        <ProductForm suppliers={suppliers} categories={categories} />
      )}
    </div>
  );
}
