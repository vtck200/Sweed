-- Searches that found nothing, for the admin's "بحثوا وما لقوا" page. New table only: no existing data is touched.
-- CreateTable
CREATE TABLE "MissedSearch" (
    "key" TEXT NOT NULL,
    "q" TEXT NOT NULL DEFAULT '',
    "make" TEXT,
    "model" TEXT,
    "year" INTEGER,
    "count" INTEGER NOT NULL DEFAULT 1,
    "firstAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "MissedSearch_pkey" PRIMARY KEY ("key")
);

-- CreateIndex
CREATE INDEX "MissedSearch_lastAt_idx" ON "MissedSearch"("lastAt");

