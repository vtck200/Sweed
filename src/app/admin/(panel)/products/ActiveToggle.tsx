"use client";
import { useOptimistic, useTransition } from "react";
import { setProductActive } from "../../actions";

export function ActiveToggle({ id, active, disabled = false }: { id: string; active: boolean; disabled?: boolean }) {
  const [optimistic, setOptimistic] = useOptimistic(active);
  const [pending, start] = useTransition();
  return (
    <button
      type="button"
      role="switch"
      aria-checked={optimistic}
      disabled={pending || disabled}
      title={disabled ? "حط السعر أول" : undefined}
      onClick={() =>
        start(async () => {
          setOptimistic(!optimistic);
          await setProductActive(id, !optimistic);
        })
      }
      className={`relative h-6 w-11 rounded-full transition disabled:opacity-50 ${optimistic ? "bg-ok" : "bg-line"}`}
    >
      <span className={`absolute top-0.5 h-5 w-5 rounded-full bg-white shadow transition-all ${optimistic ? "start-[22px]" : "start-0.5"}`} />
    </button>
  );
}
