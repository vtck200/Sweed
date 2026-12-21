"use client";
import { useState } from "react";
import Link from "next/link";
import { useCart } from "@/components/store/CartProvider";
import { useDict } from "@/components/store/DictProvider";
import { useQuote } from "@/components/store/useQuote";
import { Summary } from "@/components/store/Summary";
import { pick } from "@/lib/i18n";
import { formatSar } from "@/lib/format";

const CITIES_AR = ["الرياض", "جدة", "مكة المكرمة", "المدينة المنورة", "الدمام", "الخبر", "الظهران", "بريدة", "عنيزة", "حائل", "تبوك", "أبها", "خميس مشيط", "جازان", "نجران", "الطائف", "الأحساء", "الجبيل", "ينبع", "القطيف", "سكاكا", "عرعر", "الباحة"];
const CITIES_EN = ["Riyadh", "Jeddah", "Makkah", "Madinah", "Dammam", "Khobar", "Dhahran", "Buraydah", "Unaizah", "Hail", "Tabuk", "Abha", "Khamis Mushait", "Jazan", "Najran", "Taif", "Al Ahsa", "Jubail", "Yanbu", "Qatif", "Sakaka", "Arar", "Al Baha"];

type Errors = ReturnType<typeof useDict>["dict"]["checkout"]["errors"];

export function CheckoutForm({
  cardEnabled,
  bankEnabled,
  defaults,
}: {
  cardEnabled: boolean;
  bankEnabled: boolean;
  defaults: { name: string; phone: string; city: string; district: string; address: string };
}) {
  const { lines, ready, clear } = useCart();
  const { dict, locale } = useDict();
  const { quote } = useQuote(lines, ready);
  const [form, setForm] = useState({ ...defaults, notes: "" });
  const [method, setMethod] = useState<"MOYASAR" | "BANK_TRANSFER">(cardEnabled ? "MOYASAR" : "BANK_TRANSFER");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<keyof Errors | null>(null);
  const set = (k: keyof typeof form) => (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) =>
    setForm((f) => ({ ...f, [k]: e.target.value }));

  if (ready && lines.length === 0) {
    return (
      <div className="card mx-auto max-w-lg p-10 text-center">
        <p className="text-muted">{dict.cart.empty}</p>
        <Link href={`/${locale}/search`} className="btn-primary mt-6">
          {dict.cart.continue}
        </Link>
      </div>
    );
  }

  async function submit(e: React.FormEvent) {
    e.preventDefault();
    if (!form.name || !form.phone || !form.city || !form.address) return setError("required");
    setBusy(true);
    setError(null);
    try {
      const res = await fetch("/api/checkout", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ items: lines, shipping: form, paymentMethod: method, locale }),
      });
      const json = await res.json();
      if (!json.ok) {
        if (json.error === "unauthorized") {
          window.location.href = `/${locale}/login?next=${encodeURIComponent(`/${locale}/checkout`)}`;
          return;
        }
        setError((json.error as keyof Errors) in dict.checkout.errors ? json.error : "generic");
        setBusy(false);
        return;
      }
      clear();
      window.location.href = json.redirect;
    } catch {
      setError("generic");
      setBusy(false);
    }
  }

  const cities = locale === "ar" ? CITIES_AR : CITIES_EN;

  return (
    <form onSubmit={submit} className="grid gap-6 lg:grid-cols-[1fr_360px]">
      <div className="space-y-6">
        <h1 className="text-2xl font-bold">{dict.checkout.title}</h1>
        <section className="card space-y-4 p-5">
          <h2 className="font-semibold">{dict.checkout.shippingAddress}</h2>
          <div className="grid gap-4 sm:grid-cols-2">
            <div>
              <label className="label" htmlFor="name">{dict.checkout.name}</label>
              <input id="name" className="input" autoComplete="name" required value={form.name} onChange={set("name")} />
            </div>
            <div>
              <label className="label" htmlFor="phone">{dict.checkout.phone}</label>
              <input id="phone" className="input num text-start" dir="ltr" type="tel" autoComplete="tel" required value={form.phone} onChange={set("phone")} />
            </div>
            <div>
              <label className="label" htmlFor="city">{dict.checkout.city}</label>
              <input id="city" className="input" list="cities" autoComplete="address-level2" required value={form.city} onChange={set("city")} />
              <datalist id="cities">
                {cities.map((c) => <option key={c} value={c} />)}
              </datalist>
            </div>
            <div>
              <label className="label" htmlFor="district">{dict.checkout.district}</label>
              <input id="district" className="input" autoComplete="address-level3" value={form.district} onChange={set("district")} />
            </div>
          </div>
          <div>
            <label className="label" htmlFor="address">{dict.checkout.address}</label>
            <input id="address" className="input" autoComplete="street-address" required value={form.address} onChange={set("address")} />
          </div>
          <div>
            <label className="label" htmlFor="notes">{dict.checkout.notes}</label>
            <textarea id="notes" className="input min-h-20" value={form.notes} onChange={set("notes")} />
          </div>
        </section>

        <section className="card space-y-3 p-5">
          <h2 className="font-semibold">{dict.checkout.payment}</h2>
          {cardEnabled && (
            <label className={`flex cursor-pointer gap-3 rounded-lg border p-4 ${method === "MOYASAR" ? "border-signal bg-signal-soft/50" : "border-line"}`}>
              <input type="radio" name="method" className="mt-1 accent-signal" checked={method === "MOYASAR"} onChange={() => setMethod("MOYASAR")} />
              <span>
                <span className="block font-medium">{dict.checkout.moyasar}</span>
                <span className="block text-sm text-muted">{dict.checkout.moyasarHint}</span>
              </span>
            </label>
          )}
          {bankEnabled && (
            <label className={`flex cursor-pointer gap-3 rounded-lg border p-4 ${method === "BANK_TRANSFER" ? "border-signal bg-signal-soft/50" : "border-line"}`}>
              <input type="radio" name="method" className="mt-1 accent-signal" checked={method === "BANK_TRANSFER"} onChange={() => setMethod("BANK_TRANSFER")} />
              <span>
                <span className="block font-medium">{dict.checkout.bank}</span>
                <span className="block text-sm text-muted">{dict.checkout.bankHint}</span>
              </span>
            </label>
          )}
          {!cardEnabled && !bankEnabled && <p className="text-sm text-bad">{dict.checkout.errors.payment_unavailable}</p>}
        </section>
      </div>

      <aside className="card h-fit space-y-4 p-5 lg:sticky lg:top-4">
        <h2 className="font-semibold">{dict.checkout.summary}</h2>
        {quote ? (
          <>
            <ul className="space-y-2 text-sm">
              {quote.lines.map((l) => (
                <li key={l.productId} className="flex justify-between gap-3">
                  <span className="min-w-0">
                    <span className="line-clamp-1">{l.product ? pick(locale, l.product.nameAr, l.product.nameEn) : "—"}</span>
                    <span className="num text-xs text-muted">× {l.quantity}</span>
                    {!l.available && <span className="block text-xs text-bad">{dict.cart.unavailable}</span>}
                  </span>
                  <span className="shrink-0">{formatSar(l.lineTotal, locale)}</span>
                </li>
              ))}
            </ul>
            <div className="border-t border-line pt-3">
              <Summary quote={quote} />
            </div>
          </>
        ) : (
          <p className="text-sm text-muted">{dict.cart.loading}</p>
        )}
        {error && (
          <p role="alert" className="rounded-md bg-bad/5 p-2 text-sm text-bad">
            {dict.checkout.errors[error]}
          </p>
        )}
        <button
          className="btn-primary w-full py-3 text-base"
          disabled={busy || !quote?.allAvailable || (!cardEnabled && !bankEnabled)}
        >
          {busy ? dict.checkout.placing : dict.checkout.placeOrder}
        </button>
        <p className="text-xs text-muted">{dict.checkout.agree}</p>
      </aside>
    </form>
  );
}
