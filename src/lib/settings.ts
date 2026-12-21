import "server-only";
import { cache } from "react";
import { prisma } from "./db";
import type { PricingSettings, ShippingSettings } from "./pricing";

export type StoreSettings = PricingSettings &
  ShippingSettings & {
    bankName: string | null;
    bankAccountName: string | null;
    bankIban: string | null;
    storePhone: string | null;
    storeEmail: string | null;
    vatNumber: string | null;
  };

export const getSettings = cache(async (): Promise<StoreSettings> => {
  const s =
    (await prisma.settings.findUnique({ where: { id: 1 } })) ??
    (await prisma.settings.upsert({ where: { id: 1 }, create: { id: 1 }, update: {} }));
  return {
    markupPercent: Number(s.markupPercent),
    costIncludesVat: s.costIncludesVat,
    vatPercent: Number(s.vatPercent),
    roundPrices: s.roundPrices,
    shippingFee: Number(s.shippingFee),
    freeShippingThreshold: s.freeShippingThreshold === null ? null : Number(s.freeShippingThreshold),
    bankName: s.bankName,
    bankAccountName: s.bankAccountName,
    bankIban: s.bankIban,
    storePhone: s.storePhone,
    storeEmail: s.storeEmail,
    vatNumber: s.vatNumber,
  };
});
