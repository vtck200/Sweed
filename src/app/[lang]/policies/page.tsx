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
        ["الشحن", `نوصل لكل مدن المملكة. رسوم الشحن ${fee} لكل طلب${free ? `، والشحن مجاني للطلبات من ${free} وفوق` : ""}. نجهّز طلبك ونشحنه لك، وتلقى رقم التتبع في صفحة طلبك أول ما ينشحن.`],
        ["مدة التوصيل", "عادة من 2 إلى 7 أيام عمل حسب المدينة وتوفر القطعة."],
        ["الاسترجاع والاستبدال", "تقدر ترجع القطعة خلال 7 أيام من الاستلام إذا كانت بحالتها الأصلية وبتغليفها وما تم تركيبها. إذا وصلتك قطعة غير مطابقة لرقم القطعة المطلوب، نتحمل تكلفة الإرجاع بالكامل."],
        ["التأكد من القطعة", "مسؤولية مطابقة رقم القطعة لسيارتك على العميل. إذا مو متأكد، تواصل معنا قبل الطلب ونساعدك."],
        ["تسجيل الزيارات", "عشان نحسّن المتجر نسجل الصفحات والقطع اللي تنفتح، واللي ينضاف للسلة، والموقع اللي جيت منه، ونوع جهازك، ورقم الطلب إذا طلبت. نميّز الزيارات برقم عشوائي محفوظ في متصفحك، وما نسجل معها عنوان الإنترنت (IP)، ونحذفها بعد 6 شهور تقريبًا."],
      ]
    : [
        ["Shipping", `We deliver to all cities in Saudi Arabia. Shipping is ${fee} per order${free ? `, free for orders of ${free} or more` : ""}. We prepare and ship your order, and the tracking number appears on your order page once it ships.`],
        ["Delivery time", "Usually 2–7 business days depending on the city and part availability."],
        ["Returns & exchanges", "You can return a part within 7 days of delivery if it is unused, uninstalled and in its original packaging. If you receive a part that doesn't match the ordered part number, we cover the full return cost."],
        ["Checking the part", "Customers are responsible for matching the part number to their vehicle. Not sure? Contact us before ordering and we'll help."],
        ["Visit records", "To improve the store we record the pages and parts opened, what is added to the cart, the site you came from, your device type, and the order number if you order. Visits are told apart by a random number kept in your browser. We don't record your IP address with them, and we delete them after about 6 months."],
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
