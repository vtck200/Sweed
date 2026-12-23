-- Visits and the parts seen in them, for the admin's "الزوار" page. New tables only: no existing data is touched.
-- CreateTable
CREATE TABLE "Visit" (
    "id" TEXT NOT NULL,
    "visitorId" TEXT NOT NULL,
    "startedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "pages" INTEGER NOT NULL DEFAULT 1,
    "landing" TEXT NOT NULL,
    "lastPath" TEXT NOT NULL,
    "source" TEXT NOT NULL,
    "device" TEXT NOT NULL,
    "cartCount" INTEGER NOT NULL DEFAULT 0,
    "cartAt" TIMESTAMP(3),
    "checkoutAt" TIMESTAMP(3),
    "orderedAt" TIMESTAMP(3),
    "orderId" TEXT,

    CONSTRAINT "Visit_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "VisitPart" (
    "visitId" TEXT NOT NULL,
    "productId" TEXT NOT NULL,
    "views" INTEGER NOT NULL DEFAULT 0,
    "inCart" BOOLEAN NOT NULL DEFAULT false,
    "cartedAt" TIMESTAMP(3),
    "orderedAt" TIMESTAMP(3),

    CONSTRAINT "VisitPart_pkey" PRIMARY KEY ("visitId","productId")
);

-- CreateIndex
CREATE INDEX "Visit_startedAt_idx" ON "Visit"("startedAt");

-- CreateIndex
CREATE INDEX "Visit_visitorId_lastAt_idx" ON "Visit"("visitorId", "lastAt");

-- CreateIndex
CREATE INDEX "Visit_orderId_idx" ON "Visit"("orderId");

-- CreateIndex
CREATE INDEX "VisitPart_productId_idx" ON "VisitPart"("productId");

-- AddForeignKey
ALTER TABLE "Visit" ADD CONSTRAINT "Visit_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "Order"("id") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VisitPart" ADD CONSTRAINT "VisitPart_visitId_fkey" FOREIGN KEY ("visitId") REFERENCES "Visit"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "VisitPart" ADD CONSTRAINT "VisitPart_productId_fkey" FOREIGN KEY ("productId") REFERENCES "Product"("id") ON DELETE CASCADE ON UPDATE CASCADE;

