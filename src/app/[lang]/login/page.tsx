import type { Metadata } from "next";
import { redirect } from "next/navigation";
import { getDict, isLocale } from "@/lib/i18n";
import { getCustomer } from "@/lib/session";
import { LoginForm } from "./LoginForm";

export const dynamic = "force-dynamic";

export async function generateMetadata({ params }: PageProps<"/[lang]/login">): Promise<Metadata> {
  const { lang } = await params;
  return { title: getDict(isLocale(lang) ? lang : "ar").auth.title, robots: { index: false } };
}

function safeNext(lang: string, next: unknown) {
  return typeof next === "string" && next.startsWith(`/${lang}/`) && !next.startsWith("//") ? next : `/${lang}/account`;
}

export default async function LoginPage({ params, searchParams }: PageProps<"/[lang]/login">) {
  const { lang } = await params;
  const next = safeNext(lang, (await searchParams).next);
  if (await getCustomer()) redirect(next);
  return <LoginForm next={next} />;
}
