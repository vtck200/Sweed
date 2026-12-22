import { ActionForm } from "@/components/admin/ActionForm";
import { Check, Field } from "@/components/admin/ui";
import { FitmentEditor } from "@/components/admin/FitmentEditor";
import type { Fitment } from "@/lib/vehicles";
import { saveProduct } from "../../actions";

type P = {
  id?: string;
  supplierId?: string;
  supplierSku?: string;
  oemNumber?: string;
  nameAr?: string;
  nameEn?: string | null;
  brand?: string | null;
  categoryId?: string | null;
  cost?: number;
  price?: number;
  stock?: number | null;
  descriptionAr?: string | null;
  descriptionEn?: string | null;
  active?: boolean;
  fitments?: Fitment[];
};

export function ProductForm({
  product = {},
  suppliers,
  categories,
  computedPrice,
}: {
  product?: P;
  suppliers: { id: string; name: string }[];
  categories: { id: string; nameAr: string }[];
  computedPrice?: number;
}) {
  const overridden = product.price !== undefined && computedPrice !== undefined && product.price !== computedPrice;
  return (
    <ActionForm action={saveProduct} className="card space-y-5 p-5">
      {product.id && <input type="hidden" name="id" value={product.id} />}
      <div className="grid gap-4 md:grid-cols-2">
        <div>
          <label className="label" htmlFor="f-supplierId">المورد <span className="text-bad">*</span></label>
          <select id="f-supplierId" name="supplierId" required defaultValue={product.supplierId ?? ""} className="input">
            <option value="" disabled>اختر</option>
            {suppliers.map((s) => <option key={s.id} value={s.id}>{s.name}</option>)}
          </select>
        </div>
        <div>
          <label className="label" htmlFor="f-categoryId">القسم</label>
          <select id="f-categoryId" name="categoryId" defaultValue={product.categoryId ?? ""} className="input">
            <option value="">بدون</option>
            {categories.map((c) => <option key={c.id} value={c.id}>{c.nameAr}</option>)}
          </select>
        </div>
        <Field label="رقم القطعة (OEM)" name="oemNumber" required dir="ltr" defaultValue={product.oemNumber} />
        <Field label="رمز المورد (SKU)" name="supplierSku" dir="ltr" defaultValue={product.supplierSku} hint="إذا تركته فاضي يصير نفس رقم القطعة" />
        <Field label="الاسم بالعربي" name="nameAr" required defaultValue={product.nameAr} />
        <Field label="الاسم بالإنجليزي" name="nameEn" dir="ltr" defaultValue={product.nameEn} />
        <Field label="الماركة" name="brand" defaultValue={product.brand} placeholder="TOYOTA، DENSO، BOSCH…" />
        <Field label="المخزون" name="stock" type="number" defaultValue={product.stock} hint="فاضي = متوفر بدون عدد محدد، 0 = غير متوفر" />
        <Field label="سعر التكلفة من المورد (ر.س)" name="cost" required type="number" step="0.01" defaultValue={product.cost || ""} />
        <Field
          label="سعر بيع مخصص (اختياري)"
          name="priceOverride"
          type="number"
          step="0.01"
          defaultValue={overridden ? product.price : ""}
          hint={computedPrice !== undefined ? `السعر حسب نسبة الربح: ${computedPrice} ر.س. السعر المخصص يرجع حسب النسبة إذا استوردت ملف المورد من جديد أو غيّرت نسبة الربح.` : "إذا تركته فاضي يُحسب من نسبة الربح."}
        />
      </div>
      <FitmentEditor initial={product.fitments ?? []} />
      <div>
        <label className="label" htmlFor="f-descriptionAr">الوصف بالعربي</label>
        <p className="mb-1.5 text-xs text-muted">ابدأ السطر بـ • عشان يطلع كقائمة، والسطر اللي فوق القائمة يصير عنوان. البحث يقرأ أول سطر فقط.</p>
        <textarea id="f-descriptionAr" name="descriptionAr" defaultValue={product.descriptionAr ?? ""} className="input min-h-64 leading-7" />
      </div>
      <div>
        <label className="label" htmlFor="f-descriptionEn">الوصف بالإنجليزي</label>
        <textarea id="f-descriptionEn" name="descriptionEn" dir="ltr" defaultValue={product.descriptionEn ?? ""} className="input min-h-64 leading-7" />
      </div>
      <Check label="ظاهر في المتجر" name="active" defaultChecked={product.active ?? true} />
    </ActionForm>
  );
}
