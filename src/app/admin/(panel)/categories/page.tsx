import { prisma } from "@/lib/db";
import { ActionForm } from "@/components/admin/ActionForm";
import { ConfirmButton } from "@/components/admin/ConfirmButton";
import { Field, PageHeader } from "@/components/admin/ui";
import { deleteCategory, saveCategory } from "../../actions";

export default async function CategoriesPage() {
  const categories = await prisma.category.findMany({
    orderBy: [{ sortOrder: "asc" }, { nameAr: "asc" }],
    include: { _count: { select: { products: true } } },
  });
  return (
    <div className="max-w-5xl space-y-6">
      <PageHeader title="الأقسام" />
      <p className="text-sm text-muted">الأقسام تنضاف تلقائياً من عمود «القسم» في ملف الاستيراد، وتقدر تعدل أسماءها بالإنجليزي وترتيبها هنا.</p>
      <section className="card p-5">
        <h2 className="mb-4 font-semibold">قسم جديد</h2>
        <ActionForm action={saveCategory} className="grid gap-4 md:grid-cols-4" submitLabel="إضافة">
          <Field label="الاسم بالعربي" name="nameAr" required />
          <Field label="الاسم بالإنجليزي" name="nameEn" dir="ltr" />
          <Field label="الرابط (slug)" name="slug" dir="ltr" placeholder="filters" />
          <Field label="الترتيب" name="sortOrder" type="number" defaultValue={0} />
        </ActionForm>
      </section>
      <div className="card divide-y divide-line">
        {categories.map((c) => (
          <div key={c.id} className="flex flex-wrap items-end gap-3 p-4">
            <ActionForm action={saveCategory} className="grid flex-1 gap-3 md:grid-cols-5 md:items-end">
              <input type="hidden" name="id" value={c.id} />
              <Field label="عربي" name="nameAr" required defaultValue={c.nameAr} />
              <Field label="English" name="nameEn" dir="ltr" defaultValue={c.nameEn} />
              <Field label="slug" name="slug" dir="ltr" defaultValue={c.slug} />
              <Field label="الترتيب" name="sortOrder" type="number" defaultValue={c.sortOrder} />
            </ActionForm>
            <span className="text-sm text-muted">{c._count.products} منتج</span>
            <ConfirmButton action={deleteCategory.bind(null, c.id)} confirm={`حذف القسم «${c.nameAr}»؟ المنتجات تبقى بدون قسم.`}>
              حذف
            </ConfirmButton>
          </div>
        ))}
        {categories.length === 0 && <p className="p-6 text-center text-muted">لا توجد أقسام.</p>}
      </div>
    </div>
  );
}
