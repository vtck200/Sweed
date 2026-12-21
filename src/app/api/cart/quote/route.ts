import { quoteCart, sanitizeCart } from "@/lib/orders";

export async function POST(req: Request) {
  const body = await req.json().catch(() => null);
  const cart = sanitizeCart(body?.items);
  if (!cart.length) {
    return Response.json({ lines: [], totals: { subtotal: 0, shippingFee: 0, total: 0, vatAmount: 0, freeShipping: false }, allAvailable: false, freeShippingThreshold: null });
  }
  return Response.json(await quoteCart(cart));
}
