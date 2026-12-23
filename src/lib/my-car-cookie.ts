import "server-only";
import { cookies } from "next/headers";
import { MY_CAR_COOKIE, parseCar } from "./my-car";

export async function getMyCar() {
  return parseCar((await cookies()).get(MY_CAR_COOKIE)?.value);
}
