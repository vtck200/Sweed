import type { Metadata } from "next";
import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import { getDict, isLocale } from "@/lib/i18n";
import { prisma } from "@/lib/db";
import { getCustomer } from "@/lib/session";
import { formatDate, formatSar, orderCode } from "@/lib/format";
import { displayPhone } from "@/lib/phone";
import { StatusBadge } from "@/components/StatusBadge";
import { ProfileForm } from "./ProfileForm";

export const dynamic = "force-dynamic";

export async function generateMetadata({ params }: PageProps<"/[lang]/account">): Promise<Metadata> {
  const { lang } = await params;
  return { title: getDict(isLocale(lang) ? lang : "ar").account.title, robots: { index: false } };
}

export default async function AccountPage({ params }: PageProps<"/[lang]/account">) {
  const { lang } = await params;
  if (!isLocale(lang)) notFound();
  const dict = getDict(lang);
  const customer = await getCustomer();
  if (!customer) redirect(`/${lang}/login?next=${encodeURIComponent(`/${lang}/account`)}`);
  const orders = await prisma.order.findMany({
    where: { customerId: customer.id },
    orderBy: { createdAt: "desc" },
    take: 50,
    include: { _count: { select: { items: true } } },
  });

  return (
    <div className="mx-auto max-w-4xl space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h1 className="text-2xl font-bold">{dict.account.title}</h1>
        <span className="num text-sm text-muted">{displayPhone(customer.phone)}</span>
      </div>

      <section className="card">
        <h2 className="border-b border-line p-4 font-semibold">{dict.account.orders}</h2>
        {orders.length === 0 ? (
          <p className="p-6 text-center text-muted">{dict.account.noOrders}</p>
        ) : (
          <ul className="divide-y divide-line">
            {orders.map((o) => (
              <li key={o.id}>
                <Link href={`/${lang}/orders/${o.number}`} className="flex flex-wrap items-center justify-between gap-3 p-4 hover:bg-paper">
                  <div>
                    <p className="oem font-semibold">{orderCode(o.number)}</p>
                    <p className="text-xs text-muted">{formatDate(o.createdAt, lang)}</p>
                  </div>
                  <StatusBadge status={o.status} label={dict.order.statuses[o.status]} />
                  <span className="font-semibold">{formatSar(Number(o.total), lang)}</span>
                </Link>
              </li>
            ))}
          </ul>
        )}
      </section>

      <ProfileForm name={customer.name || ""} email={customer.email || ""} />
    </div>
  );
}
