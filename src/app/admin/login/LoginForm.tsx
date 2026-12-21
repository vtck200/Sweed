"use client";
import { useActionState } from "react";
import { adminLogin } from "../actions";

export function LoginForm() {
  const [state, action, pending] = useActionState(adminLogin, null);
  return (
    <form action={action} className="space-y-4">
      <div>
        <label className="label" htmlFor="u">اسم المستخدم</label>
        <input id="u" name="username" dir="ltr" className="input" autoComplete="username" required defaultValue="admin" />
      </div>
      <div>
        <label className="label" htmlFor="p">كلمة المرور</label>
        <input id="p" name="password" type="password" dir="ltr" className="input" autoComplete="current-password" required />
      </div>
      {state?.error && <p className="rounded-md bg-bad/5 p-2 text-sm text-bad">{state.error}</p>}
      <button className="btn-dark w-full py-3" disabled={pending}>
        دخول
      </button>
    </form>
  );
}
