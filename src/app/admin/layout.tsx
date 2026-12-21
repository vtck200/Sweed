import "../globals.css";
import type { Metadata } from "next";

export const metadata: Metadata = {
  title: { default: "لوحة تحكم سويد", template: "%s | لوحة سويد" },
  robots: { index: false, follow: false },
};

export default function AdminRootLayout({ children }: { children: React.ReactNode }) {
  return (
    <html lang="ar" dir="rtl">
      <body className="min-h-dvh bg-paper antialiased">{children}</body>
    </html>
  );
}
