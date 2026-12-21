import type { Metadata } from "next";
import { isLocale, getDict } from "@/lib/i18n";
import { CartView } from "./CartView";

export async function generateMetadata({ params }: PageProps<"/[lang]/cart">): Promise<Metadata> {
  const { lang } = await params;
  return { title: getDict(isLocale(lang) ? lang : "ar").cart.title, robots: { index: false } };
}

export default function CartPage() {
  return <CartView />;
}
