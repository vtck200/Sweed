import { redirect } from "next/navigation";
import Link from "next/link";
import { isAdmin } from "@/lib/session";
import { prisma } from "@/lib/db";
import { LogoMark } from "@/components/Logo";
import { AdminNav } from "@/components/admin/Nav";
import { adminLogout } from "../actions";
import { otpDevMode } from "@/lib/otp";

export const dynamic = "force-dynamic";

export default async function PanelLayout({ children }: { children: React.ReactNode }) {
  if (!(await isAdmin())) redirect("/admin/login");
  const [toFulfil, toReview] = await Promise.all([
    prisma.order.count({ where: { status: "PAID" } }),
    prisma.order.count({ where: { status: "TRANSFER_SUBMITTED" } }),
  ]);
  return (
    <div className="lg:grid lg:min-h-dvh lg:grid-cols-[230px_1fr]">
      <aside className="bg-ink p-3 text-white lg:sticky lg:top-0 lg:h-dvh">
        <div className="mb-3 flex items-center justify-between gap-2 px-2 py-2">
          <Link href="/admin" className="flex items-center gap-2 font-bold">
            <LogoMark className="h-7 w-7" /> لوحة سويد
          </Link>
          <Link href="/ar" target="_blank" className="text-xs text-white/60 hover:text-white">
            المتجر ↗
          </Link>
        </div>
        <AdminNav badges={{ "/admin/orders": toFulfil + toReview }} />
        <form action={adminLogout} className="mt-3 hidden px-2 lg:block">
          <button className="text-sm text-white/60 hover:text-white">تسجيل الخروج</button>
        </form>
      </aside>
      <main className="min-w-0 p-4 md:p-8">
        {otpDevMode() && (
          <div className="mb-6 rounded-lg border border-bad/40 bg-bad/5 p-3 text-sm text-bad">
            <strong>وضع التجربة مفعّل:</strong> رمز الدخول يظهر على الشاشة لأي رقم جوال بدل ما ينرسل برسالة. اربط شركة الرسائل
            (تقنيات أو يونيفونك) قبل إطلاق المتجر للناس، والوضع يتوقف تلقائياً.
          </div>
        )}
        {children}
      </main>
    </div>
  );
}
