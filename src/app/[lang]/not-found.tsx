import Link from "next/link";
import { getDict } from "@/lib/i18n";

export default function NotFound() {
  const dict = getDict("ar");
  return (
    <div className="card mx-auto max-w-lg p-10 text-center">
      <p className="oem text-5xl font-bold text-signal">404</p>
      <h1 className="mt-4 text-xl font-bold">{dict.common.notFound}</h1>
      <p className="mt-2 text-muted">{dict.common.notFoundText}</p>
      <Link href="/" className="btn-primary mt-6">
        {dict.common.goHome}
      </Link>
    </div>
  );
}
