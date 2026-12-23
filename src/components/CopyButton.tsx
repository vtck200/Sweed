"use client";
import { useState } from "react";

export function CopyButton({ text, label = "نسخ", doneLabel = "تم النسخ ✓" }: { text: string; label?: string; doneLabel?: string }) {
  const [done, setDone] = useState(false);
  return (
    <button
      type="button"
      className="btn-ghost py-1.5 text-xs"
      onClick={async () => {
        await navigator.clipboard.writeText(text);
        setDone(true);
        setTimeout(() => setDone(false), 1500);
      }}
    >
      {done ? doneLabel : label}
    </button>
  );
}
