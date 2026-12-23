"use server";
import { cookies } from "next/headers";
import { MY_CAR_COOKIE, cleanCar, serializeCar } from "@/lib/my-car";

// Set on the server: browsers such as Safari drop cookies set by page scripts after a few days.
export async function saveMyCar(make: string, model: string, year?: string) {
  const car = cleanCar(String(make), String(model), year ? String(year) : null);
  if (!car) return;
  (await cookies()).set(MY_CAR_COOKIE, serializeCar(car), {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production",
    path: "/",
    maxAge: 60 * 60 * 24 * 365,
  });
}

export async function clearMyCar() {
  (await cookies()).delete(MY_CAR_COOKIE);
}
