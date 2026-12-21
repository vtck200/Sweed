import { getSettings } from "@/lib/settings";
import { computePrice } from "@/lib/pricing";
import { moyasarEnabled } from "@/lib/moyasar";
import { smsProvider } from "@/lib/sms";
import { ActionForm } from "@/components/admin/ActionForm";
import { Check, Field, PageHeader } from "@/components/admin/ui";
import { saveSettings } from "../../actions";

export default async function SettingsPage() {
  const s = await getSettings();
  const example = computePrice(100, s);
  const blob = !!process.env.BLOB_READ_WRITE_TOKEN;
  const sms = smsProvider();
  return (
    <div className="max-w-4xl space-y-6">
      <PageHeader title="الإعدادات" />

      <section className="card grid gap-3 p-5 text-sm sm:grid-cols-3">
        <Status ok={moyasarEnabled()} label="الدفع بالبطاقة (ميسّر)" hint={moyasarEnabled() ? (process.env.MOYASAR_SECRET_KEY?.startsWith("sk_test") ? "وضع الاختبار" : "مفعّل") : "أضف MOYASAR_SECRET_KEY"} />
        <Status ok={sms !== "console"} label="رسائل SMS" hint={sms === "console" ? "وضع التجربة: الرمز يظهر على الشاشة" : sms} />
        <Status ok={blob} label="تخزين الصور (Vercel Blob)" hint={blob ? "مفعّل" : "أضف BLOB_READ_WRITE_TOKEN"} />
      </section>

      <ActionForm action={saveSettings} className="space-y-6">
        <section className="card space-y-4 p-5">
          <h2 className="font-semibold">التسعير</h2>
          <div className="grid gap-4 md:grid-cols-2">
            <Field label="نسبة الربح على تكلفة المورد (%)" name="markupPercent" type="number" step="0.01" required defaultValue={s.markupPercent} />
          </div>
          <Check label="أسعار الموردين في الملفات شاملة الضريبة" name="costIncludesVat" defaultChecked={s.costIncludesVat} />
          <Check label="تقريب سعر البيع لأعلى ريال" name="roundPrices" defaultChecked={s.roundPrices} />
          <p className="rounded-md bg-paper p-3 text-sm">
            مثال بالإعدادات المحفوظة: قطعة تكلفتها 100 ر.س تنعرض بـ <strong className="num">{example}</strong> ر.س شامل الضريبة ({s.vatPercent}%).
          </p>
          <Check label="طبّق نسبة الربح الجديدة على كل المنتجات الحالية عند الحفظ" name="reprice" defaultChecked />
        </section>

        <section className="card space-y-4 p-5">
          <h2 className="font-semibold">الشحن</h2>
          <div className="grid gap-4 md:grid-cols-2">
            <Field label="رسم الشحن الثابت لكل المملكة (ر.س شامل الضريبة)" name="shippingFee" type="number" step="0.01" required defaultValue={s.shippingFee} />
            <Field label="شحن مجاني للطلبات من (ر.س)" name="freeShippingThreshold" type="number" step="0.01" defaultValue={s.freeShippingThreshold} hint="اتركه فاضي لإيقاف الشحن المجاني" />
          </div>
        </section>

        <section className="card space-y-4 p-5">
          <h2 className="font-semibold">التحويل البنكي</h2>
          <p className="text-sm text-muted">خيار التحويل البنكي يظهر للعميل فقط إذا عبّيت الآيبان.</p>
          <div className="grid gap-4 md:grid-cols-2">
            <Field label="اسم البنك" name="bankName" defaultValue={s.bankName} />
            <Field label="اسم صاحب الحساب" name="bankAccountName" defaultValue={s.bankAccountName} />
            <Field label="رقم الآيبان" name="bankIban" dir="ltr" defaultValue={s.bankIban} placeholder="SA00 0000 0000 0000 0000 0000" className="md:col-span-2" />
          </div>
        </section>

        <section className="card space-y-4 p-5">
          <h2 className="font-semibold">بيانات المتجر</h2>
          <div className="grid gap-4 md:grid-cols-3">
            <Field label="جوال التواصل" name="storePhone" dir="ltr" defaultValue={s.storePhone} />
            <Field label="البريد" name="storeEmail" dir="ltr" defaultValue={s.storeEmail} />
            <Field label="الرقم الضريبي" name="vatNumber" dir="ltr" defaultValue={s.vatNumber} />
          </div>
        </section>
      </ActionForm>
    </div>
  );
}

function Status({ ok, label, hint }: { ok: boolean; label: string; hint: string }) {
  return (
    <div className="flex items-start gap-2">
      <span className={`mt-1.5 h-2.5 w-2.5 shrink-0 rounded-full ${ok ? "bg-ok" : "bg-warn"}`} />
      <div>
        <p className="font-medium">{label}</p>
        <p className="text-xs text-muted">{hint}</p>
      </div>
    </div>
  );
}
