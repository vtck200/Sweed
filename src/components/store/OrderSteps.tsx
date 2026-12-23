import type { Dict } from "@/lib/i18n";
import { ORDER_STEPS } from "@/lib/order-steps";

/** The order's way from payment to delivery, as one row of circles. */
export function OrderSteps({ done, current, dict }: { done: number; current: number | null; dict: Dict }) {
  return (
    <ol className="grid grid-cols-4">
      {ORDER_STEPS.map((step, i) => {
        const isDone = i < done;
        const isCurrent = i === current;
        return (
          <li key={step} aria-current={isCurrent ? "step" : undefined} className="relative flex flex-col items-center gap-2 px-1 text-center">
            {i > 0 && (
              <span aria-hidden className={`absolute end-[calc(50%+0.875rem)] top-[0.8125rem] h-0.5 w-[calc(100%-1.75rem)] ${isDone || isCurrent ? "bg-ink" : "bg-line"}`} />
            )}
            <span
              aria-hidden
              className={`relative grid h-7 w-7 place-items-center rounded-full border-2 ${
                isDone ? "border-ink bg-ink text-white" : isCurrent ? "border-signal bg-signal" : "border-gray-300 bg-card"
              }`}
            >
              {isDone && (
                <svg viewBox="0 0 24 24" className="h-4 w-4" fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round">
                  <path d="M5 12.5l4.5 4.5L19 7.5" />
                </svg>
              )}
              {isCurrent && <span className="h-2 w-2 rounded-full bg-white" />}
            </span>
            <span className={`text-xs sm:text-sm ${isCurrent ? "font-bold" : isDone ? "font-medium" : "text-muted"}`}>
              {dict.order.steps[step]}
              {isDone && <span className="sr-only"> ({dict.order.stepDone})</span>}
            </span>
          </li>
        );
      })}
    </ol>
  );
}
