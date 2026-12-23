"use client";
import { createContext, useContext } from "react";
import type { MyCar } from "@/lib/my-car";

const Ctx = createContext<MyCar | null>(null);

export function MyCarProvider({ car, children }: { car: MyCar | null; children: React.ReactNode }) {
  return <Ctx.Provider value={car}>{children}</Ctx.Provider>;
}

export const useMyCar = () => useContext(Ctx);
