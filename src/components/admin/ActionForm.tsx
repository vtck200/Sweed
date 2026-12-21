"use client";
import { useActionState } from "react";

type State = { error?: string; ok?: string } | null;

export function ActionForm({
  action,
  children,
  className = "",
  submitLabel = "حفظ",
  submitClass = "btn-dark",
  hideSubmit = false,
}: {
  action: (state: State, fd: FormData) => Promise<State>;
  children: React.ReactNode;
  className?: string;
  submitLabel?: string;
  submitClass?: string;
  hideSubmit?: boolean;
}) {
  const [state, formAction, pending] = useActionState(action, null);
  return (
    <form action={formAction} className={className}>
      {children}
      <div className="flex flex-wrap items-center gap-3">
        {!hideSubmit && (
          <button className={submitClass} disabled={pending}>
            {pending ? "جاري الحفظ…" : submitLabel}
          </button>
        )}
        {state?.error && <span className="text-sm text-bad">{state.error}</span>}
        {state?.ok && !pending && <span className="text-sm text-ok">{state.ok}</span>}
      </div>
    </form>
  );
}
