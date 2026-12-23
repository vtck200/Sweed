"use client";
import { useState } from "react";
import { PanelToggle } from "./PanelToggle";

/** Filters: collapsed behind a button on phones and tablets so results come first; always open on desktop. */
export function FilterPanel({ title, active, children }: { title: string; active: number; children: React.ReactNode }) {
  const [open, setOpen] = useState(false);
  return (
    <div className="card p-4 lg:sticky lg:top-4">
      <PanelToggle open={open} onToggle={() => setOpen((o) => !o)} controls="filters" className="lg:hidden">
        {title}
        {active > 0 && <span className="num ms-2 rounded-full bg-signal px-2 py-0.5 text-xs text-white">{active}</span>}
      </PanelToggle>
      <h2 className="hidden font-semibold lg:block">{title}</h2>
      <div id="filters" className={`${open ? "block" : "hidden"} mt-1 lg:mt-4 lg:block`}>
        {children}
      </div>
    </div>
  );
}
