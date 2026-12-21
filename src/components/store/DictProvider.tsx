"use client";
import { createContext, useContext } from "react";
import type { Dict, Locale } from "@/lib/i18n";

const Ctx = createContext<{ dict: Dict; locale: Locale } | null>(null);

export function DictProvider({ dict, locale, children }: { dict: Dict; locale: Locale; children: React.ReactNode }) {
  return <Ctx.Provider value={{ dict, locale }}>{children}</Ctx.Provider>;
}

export function useDict() {
  const v = useContext(Ctx);
  if (!v) throw new Error("useDict outside DictProvider");
  return v;
}
