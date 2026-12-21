"use client";
import { useState, useTransition } from "react";

/** Runs a server action after a confirm() prompt; shows the returned message if any. */
export function ConfirmButton({
  action,
  confirm: question,
  children,
  className = "btn-danger",
}: {
  action: () => Promise<unknown>;
  confirm?: string;
  children: React.ReactNode;
  className?: string;
}) {
  const [pending, start] = useTransition();
  const [msg, setMsg] = useState<string | null>(null);
  return (
    <span className="inline-flex items-center gap-2">
      <button
        type="button"
        className={className}
        disabled={pending}
        onClick={() => {
          if (question && !window.confirm(question)) return;
          start(async () => {
            const res = (await action()) as { error?: string; ok?: string } | undefined;
            setMsg(res?.error ?? res?.ok ?? null);
          });
        }}
      >
        {pending ? "…" : children}
      </button>
      {msg && <span className="text-xs text-muted">{msg}</span>}
    </span>
  );
}
