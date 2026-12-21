import "server-only";

// Moyasar hosted invoices: we create an invoice, redirect the customer to its
// payment page (mada, Visa, Mastercard, Apple Pay), and confirm by fetching the
// invoice back from Moyasar's API with our secret key. We never trust data
// coming from the browser or from the webhook body alone.

const API = process.env.MOYASAR_API_BASE || "https://api.moyasar.com/v1";

export type MoyasarInvoice = {
  id: string;
  status: string; // initiated | paid | failed | expired | canceled ...
  amount: number; // halalas
  currency: string;
  url: string;
  metadata?: Record<string, string> | null;
  payments?: { id: string; status: string; amount: number }[];
};

export function moyasarEnabled() {
  return !!process.env.MOYASAR_SECRET_KEY;
}

function authHeader() {
  return "Basic " + Buffer.from(`${process.env.MOYASAR_SECRET_KEY}:`).toString("base64");
}

export async function createInvoice(input: {
  amountHalalas: number;
  description: string;
  successUrl: string;
  backUrl: string;
  callbackUrl: string;
  metadata: Record<string, string>;
}): Promise<MoyasarInvoice> {
  const res = await fetch(`${API}/invoices`, {
    method: "POST",
    headers: { Authorization: authHeader(), "Content-Type": "application/json" },
    body: JSON.stringify({
      amount: input.amountHalalas,
      currency: "SAR",
      description: input.description,
      success_url: input.successUrl,
      back_url: input.backUrl,
      callback_url: input.callbackUrl,
      metadata: input.metadata,
    }),
    signal: AbortSignal.timeout(15000),
  });
  if (!res.ok) throw new Error(`Moyasar create invoice failed: ${res.status} ${await res.text()}`);
  return (await res.json()) as MoyasarInvoice;
}

export async function fetchInvoice(id: string): Promise<MoyasarInvoice> {
  const res = await fetch(`${API}/invoices/${encodeURIComponent(id)}`, {
    headers: { Authorization: authHeader() },
    cache: "no-store",
    signal: AbortSignal.timeout(15000),
  });
  if (!res.ok) throw new Error(`Moyasar fetch invoice failed: ${res.status}`);
  return (await res.json()) as MoyasarInvoice;
}

/** True only when the invoice is paid, in SAR, for the exact amount and the same order. */
export function invoiceMatchesOrder(
  inv: MoyasarInvoice,
  order: { id: string; totalHalalas: number },
): boolean {
  return (
    inv.status === "paid" &&
    inv.currency === "SAR" &&
    inv.amount === order.totalHalalas &&
    (!inv.metadata?.order_id || inv.metadata.order_id === order.id)
  );
}
