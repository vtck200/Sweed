import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { getDict, isLocale } from "@/lib/i18n";
import { getSettings } from "@/lib/settings";
import { formatSar } from "@/lib/format";

export const dynamic = "force-dynamic";

export async function generateMetadata({ params }: PageProps<"/[lang]/policies">): Promise<Metadata> {
  const { lang } = await params;
  return { title: getDict(isLocale(lang) ? lang : "ar").policies.title };
}

// Placeholder policy text: the store owner should review and edit it before launch.
export default async function Policies({ params }: PageProps<"/[lang]/policies">) {
  const { lang } = await params;
  if (!isLocale(lang)) notFound();
  const dict = getDict(lang);
  const s = await getSettings();
  const fee = formatSar(s.shippingFee, lang);
  const free = s.freeShippingThreshold ? formatSar(s.freeShippingThreshold, lang) : null;
  const ar = lang === "ar";
  const sections = ar
    ? [
        ["الشحن", `نوصل لكل مدن المملكة. رسوم الشحن ${fee} لكل طلب${free ? `، والشحن مجاني للطلبات من ${free} وفوق` : ""}. يتم تجهيز الطلب وشحنه من المورد مباشرة، وتوصلك رسالة برقم التتبع أول ما ينشحن.`],
        ["مدة التوصيل", "عادة من 2 إلى 7 أيام عمل حسب المدينة وتوفر القطعة عند المورد."],
        ["الاسترجاع والاستبدال", "تقدر ترجع القطعة خلال 7 أيام من الاستلام إذا كانت بحالتها الأصلية وبتغليفها وما تم تركيبها. إذا وصلتك قطعة غير مطابقة لرقم القطعة المطلوب، نتحمل تكلفة الإرجاع بالكامل."],
        ["التأكد من القطعة", "مسؤولية مطابقة رقم القطعة لسيارتك على العميل. إذا مو متأكد، تواصل معنا قبل الطلب ونساعدك."],
      ]
    : [
        ["Shipping", `We deliver to all cities in Saudi Arabia. Shipping is ${fee} per order${free ? `, free for orders of ${free} or more` : ""}. Orders are prepared and shipped by the supplier, and you get a tracking number once shipped.`],
        ["Delivery time", "Usually 2–7 business days depending on the city and supplier availability."],
        ["Returns & exchanges", "You can return a part within 7 days of delivery if it is unused, uninstalled and in its original packaging. If you receive a part that doesn't match the ordered part number, we cover the full return cost."],
        ["Checking the part", "Customers are responsible for matching the part number to their vehicle. Not sure? Contact us before ordering and we'll help."],
      ];
  return (
    <article className="card mx-auto max-w-3xl space-y-6 p-6 md:p-10">
      <h1 className="text-2xl font-bold">{dict.policies.title}</h1>
      {sections.map(([h, p]) => (
        <section key={h} className="space-y-2">
          <h2 className="text-lg font-semibold">{h}</h2>
          <p className="leading-8 text-ink-2">{p}</p>
        </section>
      ))}
    </article>
  );
}
