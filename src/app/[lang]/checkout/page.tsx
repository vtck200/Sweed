import type { Metadata } from "next";
import { redirect } from "next/navigation";
import { getDict, isLocale } from "@/lib/i18n";
import { getCustomer } from "@/lib/session";
import { moyasarEnabled } from "@/lib/moyasar";
import { displayPhone } from "@/lib/phone";
import { getSettings } from "@/lib/settings";
import { CheckoutForm } from "./CheckoutForm";

export const dynamic = "force-dynamic";

export async function generateMetadata({ params }: PageProps<"/[lang]/checkout">): Promise<Metadata> {
  const { lang } = await params;
  return { title: getDict(isLocale(lang) ? lang : "ar").checkout.title, robots: { index: false } };
}

export default async function CheckoutPage({ params }: PageProps<"/[lang]/checkout">) {
  const { lang } = await params;
  const customer = await getCustomer();
  if (!customer) redirect(`/${lang}/login?next=${encodeURIComponent(`/${lang}/checkout`)}`);
  const settings = await getSettings();
  return (
    <CheckoutForm
      cardEnabled={moyasarEnabled()}
      bankEnabled={!!settings.bankIban}
      defaults={{
        name: customer.name || "",
        phone: displayPhone(customer.phone),
        city: customer.city || "",
        district: customer.district || "",
        address: customer.address || "",
      }}
    />
  );
}
