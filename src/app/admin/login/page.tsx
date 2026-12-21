import { redirect } from "next/navigation";
import { isAdmin } from "@/lib/session";
import { Logo } from "@/components/Logo";
import { LoginForm } from "./LoginForm";

export const dynamic = "force-dynamic";

export default async function AdminLogin() {
  if (await isAdmin()) redirect("/admin");
  const configured = !!process.env.ADMIN_PASSWORD && process.env.ADMIN_PASSWORD.length >= 10;
  return (
    <div className="flex min-h-dvh items-center justify-center p-4">
      <div className="card w-full max-w-sm space-y-6 p-8">
        <div className="space-y-2 text-center">
          <Logo name="سويد" className="justify-center" />
          <h1 className="text-lg font-bold">لوحة التحكم</h1>
        </div>
        {configured ? (
          <LoginForm />
        ) : (
          <p className="rounded-md bg-bad/5 p-3 text-sm text-bad">
            لم يتم ضبط ADMIN_PASSWORD (10 أحرف على الأقل) في متغيرات البيئة.
          </p>
        )}
      </div>
    </div>
  );
}
