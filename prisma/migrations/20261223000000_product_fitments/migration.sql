-- CreateTable
CREATE TABLE "ProductFitment" (
    "id" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "make" TEXT NOT NULL,
    "model" TEXT NOT NULL,
    "yearFrom" INTEGER NOT NULL,
    "yearTo" INTEGER NOT NULL,

    CONSTRAINT "ProductFitment_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "ProductFitment_productId_make_model_yearFrom_yearTo_key" ON "ProductFitment"("productId", "make", "model", "yearFrom", "yearTo");

-- CreateIndex
CREATE INDEX "ProductFitment_make_model_yearFrom_yearTo_idx" ON "ProductFitment"("make", "model", "yearFrom", "yearTo");

-- AddForeignKey
ALTER TABLE "ProductFitment" ADD CONSTRAINT "ProductFitment_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- Data: link the existing Honda Accord parts to the car, using the model years in their names
-- ("... هوندا أكورد 2018 إلى 2022 ..." or "... هوندا أكورد 2024 ..."). Does nothing on an empty database.
INSERT INTO "ProductFitment" ("id", "productId", "make", "model", "yearFrom", "yearTo")
SELECT 'fit' || md5(t."id"), t."id", 'honda', 'accord', t.y1::int, COALESCE(t.y2, t.y1)::int
FROM (
  SELECT p."id",
         substring(p."nameAr" from 'هوندا أكورد ([0-9]{4})') AS y1,
         substring(p."nameAr" from 'هوندا أكورد [0-9]{4} إلى ([0-9]{4})') AS y2
  FROM "Product" p
  WHERE p."brand" = 'HONDA'
) t
WHERE t.y1 IS NOT NULL
ON CONFLICT DO NOTHING;
