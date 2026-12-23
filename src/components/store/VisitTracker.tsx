"use client";
import { useEffect, useRef } from "react";
import { usePathname } from "next/navigation";
import { useCart } from "./CartProvider";

// One at a time, so the first answer sets the visitor cookie before the next request.
let queue: Promise<unknown> = Promise.resolve();
function send(body: object) {
  const post = () =>
    fetch("/api/visit", {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify(body),
      keepalive: true,
    }).catch(() => {});
  queue = queue.then(post);
}

/** Tells the server which page is open and what the cart holds (admin page "الزوار"). */
export function VisitTracker() {
  const path = usePathname();
  const { lines, ready } = useCart();
  const sent = useRef<{ path: string; cart: string } | null>(null);

  useEffect(() => {
    if (!ready) return;
    const cart = JSON.stringify(lines);
    const last = sent.current;
    if (last?.path === path && last.cart === cart) return;
    sent.current = { path, cart };
    send({
      path,
      view: last?.path !== path,
      items: lines,
      // Only the first request of a page load knows where the visitor came from.
      ...(last ? {} : { referrer: document.referrer, utm: new URLSearchParams(window.location.search).get("utm_source") ?? "" }),
    });
  }, [path, lines, ready]);

  useEffect(() => {
    const onHide = () => {
      if (document.visibilityState === "hidden") send({ hide: true });
    };
    document.addEventListener("visibilitychange", onHide);
    return () => document.removeEventListener("visibilitychange", onHide);
  }, []);

  return null;
}
