"use client";
import { useEffect, useState } from "react";
import { useDict } from "@/components/store/DictProvider";
import { t } from "@/lib/i18n";
import { toWesternDigits } from "@/lib/text";

type Err = keyof ReturnType<typeof useDict>["dict"]["auth"]["errors"];

export function LoginForm({ next }: { next: string }) {
  const { dict, locale } = useDict();
  const [step, setStep] = useState<"phone" | "code">("phone");
  const [phone, setPhone] = useState("");
  const [code, setCode] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<Err | null>(null);
  const [devCode, setDevCode] = useState<string | null>(null);
  const [cooldown, setCooldown] = useState(0);

  useEffect(() => {
    if (cooldown <= 0) return;
    const id = setTimeout(() => setCooldown((c) => c - 1), 1000);
    return () => clearTimeout(id);
  }, [cooldown]);

  async function send() {
    setBusy(true);
    setError(null);
    try {
      const res = await fetch("/api/auth/otp/request", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ phone, locale }),
      });
      const json = await res.json();
      if (!json.ok) {
        setError((json.error as Err) || "generic");
        if (json.error === "wait") {
          setStep("code");
          setCooldown(60);
        }
        return;
      }
      setDevCode(json.devCode ?? null);
      setStep("code");
      setCooldown(60);
    } catch {
      setError("generic");
    } finally {
      setBusy(false);
    }
  }

  async function verify() {
    setBusy(true);
    setError(null);
    try {
      const res = await fetch("/api/auth/otp/verify", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({ phone, code }),
      });
      const json = await res.json();
      if (!json.ok) {
        setError((json.error as Err) || "generic");
        return;
      }
      window.location.href = next;
    } catch {
      setError("generic");
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="card mx-auto max-w-md space-y-5 p-6 md:p-8">
      <div className="space-y-1">
        <h1 className="text-2xl font-bold">{dict.auth.title}</h1>
        <p className="text-sm text-muted">{dict.auth.subtitle}</p>
      </div>

      {step === "phone" ? (
        <form
          className="space-y-4"
          onSubmit={(e) => {
            e.preventDefault();
            void send();
          }}
        >
          <div>
            <label className="label" htmlFor="phone">
              {dict.auth.phone}
            </label>
            <input
              id="phone"
              type="tel"
              inputMode="tel"
              autoComplete="tel"
              dir="ltr"
              required
              className="input num text-start"
              placeholder={dict.auth.phonePlaceholder}
              value={phone}
              onChange={(e) => setPhone(e.target.value)}
            />
          </div>
          <button className="btn-primary w-full py-3" disabled={busy || phone.trim().length < 9}>
            {dict.auth.sendCode}
          </button>
        </form>
      ) : (
        <form
          className="space-y-4"
          onSubmit={(e) => {
            e.preventDefault();
            void verify();
          }}
        >
          <p className="text-sm">
            {t(dict.auth.codeSent, { phone: "" })}
            <span className="num font-semibold">{phone}</span>{" "}
            <button
              type="button"
              className="text-signal-dark underline"
              onClick={() => {
                setStep("phone");
                setCode("");
                setError(null);
              }}
            >
              {dict.auth.changePhone}
            </button>
          </p>
          {devCode && (
            <p className="rounded-md border border-dashed border-warn/50 bg-warn/5 p-2 text-sm text-warn">
              {t(dict.auth.devCode, { code: devCode })}
            </p>
          )}
          <div>
            <label className="label" htmlFor="code">
              {dict.auth.code}
            </label>
            <input
              id="code"
              inputMode="numeric"
              autoComplete="one-time-code"
              dir="ltr"
              maxLength={6}
              required
              autoFocus
              className="input num text-center text-xl tracking-[0.5em]"
              value={code}
              onChange={(e) => setCode(toWesternDigits(e.target.value).replace(/\D/g, "").slice(0, 6))}
            />
          </div>
          <button className="btn-primary w-full py-3" disabled={busy || code.length !== 6}>
            {dict.auth.verify}
          </button>
          <button
            type="button"
            className="w-full text-center text-sm text-muted disabled:opacity-50"
            disabled={cooldown > 0 || busy}
            onClick={() => void send()}
          >
            {cooldown > 0 ? t(dict.auth.resendIn, { s: cooldown }) : dict.auth.resend}
          </button>
        </form>
      )}

      {error && (
        <p role="alert" className="rounded-md bg-bad/5 p-2 text-sm text-bad">
          {dict.auth.errors[error] ?? dict.auth.errors.generic}
        </p>
      )}
    </div>
  );
}
