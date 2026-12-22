"use client";
import { useState } from "react";

/** Filters: collapsed behind a button on phones and tablets so results come first; always open on desktop. */
export function FilterPanel({ title, active, children }: { title: string; active: number; children: React.ReactNode }) {
  const [open, setOpen] = useState(false);
  return (
    <div className="card p-4 lg:sticky lg:top-4">
      <button
        type="button"
        onClick={() => setOpen((o) => !o)}
        aria-expanded={open}
        aria-controls="filters"
        className="flex w-full items-center justify-between font-semibold lg:hidden"
      >
        <span>
          {title}
          {active > 0 && <span className="num ms-2 rounded-full bg-signal px-2 py-0.5 text-xs text-white">{active}</span>}
        </span>
        <svg viewBox="0 0 20 20" className={`h-5 w-5 transition ${open ? "rotate-180" : ""}`} fill="none" stroke="currentColor" strokeWidth="2" aria-hidden>
          <path d="m5 8 5 5 5-5" />
        </svg>
      </button>
      <h2 className="hidden font-semibold lg:block">{title}</h2>
      <div id="filters" className={`${open ? "block" : "hidden"} mt-4 lg:block`}>
        {children}
      </div>
    </div>
  );
}
