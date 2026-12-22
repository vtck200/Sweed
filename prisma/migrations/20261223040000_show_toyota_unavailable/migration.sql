-- Data: show the Toyota parts that have no price yet. The store lists them as
-- "not available now" and they can't be ordered until they get a price.
UPDATE "Product" SET "active" = true, "updatedAt" = now()
WHERE "brand" = 'TOYOTA' AND "price" = 0 AND NOT "active";
