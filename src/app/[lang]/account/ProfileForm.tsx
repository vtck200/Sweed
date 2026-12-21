"use client";
import { useState } from "react";
import { useDict } from "@/components/store/DictProvider";

export function ProfileForm({ name, email }: { name: string; email: string }) {
  const { dict, locale } = useDict();
  const [form, setForm] = useState({ name, email });
  const [saved, setSaved] = useState(false);
  return (
    <section className="card space-y-4 p-5">
      <h2 className="font-semibold">{dict.account.profile}</h2>
      <form
        className="grid gap-4 sm:grid-cols-2"
        onSubmit={async (e) => {
          e.preventDefault();
          const res = await fetch("/api/account", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(form),
          });
          setSaved(res.ok);
        }}
      >
        <div>
          <label className="label" htmlFor="pname">{dict.account.name}</label>
          <input id="pname" className="input" value={form.name} onChange={(e) => setForm({ ...form, name: e.target.value })} />
        </div>
        <div>
          <label className="label" htmlFor="pemail">{dict.account.email}</label>
          <input id="pemail" type="email" dir="ltr" className="input" value={form.email} onChange={(e) => setForm({ ...form, email: e.target.value })} />
        </div>
        <div className="flex items-center gap-3 sm:col-span-2">
          <button className="btn-dark">{dict.account.save}</button>
          {saved && <span className="text-sm text-ok">{dict.account.saved}</span>}
          <button
            type="button"
            className="ms-auto text-sm text-bad hover:underline"
            onClick={async () => {
              await fetch("/api/auth/logout", { method: "POST" });
              window.location.href = `/${locale}`;
            }}
          >
            {dict.nav.logout}
          </button>
        </div>
      </form>
    </section>
  );
}
