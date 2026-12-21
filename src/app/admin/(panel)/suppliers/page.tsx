import Link from "next/link";
import { prisma } from "@/lib/db";
import { displayPhone } from "@/lib/phone";
import { ActionForm } from "@/components/admin/ActionForm";
import { ConfirmButton } from "@/components/admin/ConfirmButton";
import { Check, Field, PageHeader } from "@/components/admin/ui";
import { deleteSupplier, deleteSupplierProducts, saveSupplier } from "../../actions";

export default async function SuppliersPage() {
  const suppliers = await prisma.supplier.findMany({
    orderBy: { name: "asc" },
    include: { _count: { select: { products: true } } },
  });
  return (
    <div className="max-w-5xl space-y-6">
      <PageHeader title="الموردين" />
      <section className="card p-5">
        <h2 className="mb-4 font-semibold">مورد جديد</h2>
        <ActionForm action={saveSupplier} className="grid gap-4 md:grid-cols-2" submitLabel="إضافة">
          <Field label="اسم المورد" name="name" required />
          <Field label="اسم المسؤول" name="contactName" />
          <Field label="الجوال (للواتساب)" name="phone" dir="ltr" placeholder="05XXXXXXXX" />
          <Field label="البريد" name="email" type="email" dir="ltr" />
          <Field label="ملاحظات" name="notes" className="md:col-span-2" />
        </ActionForm>
      </section>

      {suppliers.map((s) => (
        <details key={s.id} className="card group">
          <summary className="flex cursor-pointer list-none flex-wrap items-center justify-between gap-3 p-4">
            <span className="font-semibold">
              {s.name} {!s.active && <span className="ms-2 rounded bg-line px-2 text-xs">معطل</span>}
            </span>
            <span className="text-sm text-muted">
              {s.phone && <span className="num me-3">{displayPhone(s.phone)}</span>}
              <Link href={`/admin/products?supplier=${s.id}`} className="underline">{s._count.products} منتج</Link>
            </span>
          </summary>
          <div className="space-y-4 border-t border-line p-4">
            <ActionForm action={saveSupplier} className="grid gap-4 md:grid-cols-2">
              <input type="hidden" name="id" value={s.id} />
              <Field label="اسم المورد" name="name" required defaultValue={s.name} />
              <Field label="اسم المسؤول" name="contactName" defaultValue={s.contactName} />
              <Field label="الجوال" name="phone" dir="ltr" defaultValue={s.phone ? displayPhone(s.phone) : ""} />
              <Field label="البريد" name="email" type="email" dir="ltr" defaultValue={s.email} />
              <Field label="ملاحظات" name="notes" defaultValue={s.notes} className="md:col-span-2" />
              <input type="hidden" name="hasActive" value="1" />
              <Check label="نشط" name="active" defaultChecked={s.active} />
            </ActionForm>
            <div className="flex flex-wrap gap-2 border-t border-line pt-4">
              {s._count.products > 0 && (
                <ConfirmButton action={deleteSupplierProducts.bind(null, s.id)} confirm={`حذف كل منتجات ${s.name} (${s._count.products})؟ لا يمكن التراجع.`}>
                  حذف كل منتجاته
                </ConfirmButton>
              )}
              <ConfirmButton action={deleteSupplier.bind(null, s.id)} confirm={`حذف المورد ${s.name}؟`}>
                حذف المورد
              </ConfirmButton>
            </div>
          </div>
        </details>
      ))}
    </div>
  );
}
