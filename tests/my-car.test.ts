import { describe, expect, it } from "vitest";
import { cleanCar, myCarHref, myCarLabel, parseCar, sameCar, serializeCar } from "@/lib/my-car";
import { MAKES } from "@/lib/vehicles";

describe("saved car", () => {
  it("every car survives being saved and read back", () => {
    for (const m of MAKES)
      for (const x of m.models)
        for (const year of [undefined, 2015]) {
          const car = { make: m.slug, model: x.slug, ...(year ? { year } : {}) };
          expect(parseCar(serializeCar(car))).toEqual(car);
        }
  });
  it("ignores a cookie that is not a car we know", () => {
    for (const v of [undefined, "", "honda", "honda.nope.2020", "x.y.z", "<script>.a.1"]) expect(parseCar(v)).toBeNull();
    expect(parseCar("honda.accord.99999")).toEqual({ make: "honda", model: "accord" });
    expect(cleanCar("honda", "", 2020)).toBeNull();
  });
  it("names and links the car", () => {
    const car = { make: "honda", model: "accord", year: 2020 };
    expect(myCarLabel("ar", car)).toBe("هوندا أكورد 2020");
    expect(myCarHref("ar", car)).toBe("/ar/search?make=honda&model=accord&year=2020");
    expect(sameCar(car, { ...car })).toBe(true);
    expect(sameCar(car, { make: "honda", model: "accord" })).toBe(false);
  });
});
