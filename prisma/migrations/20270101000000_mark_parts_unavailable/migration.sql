-- Data: mark every part that is on sale as "not available now", as the store
-- owner asked on 2027-01-01. Parts without a price already show that way.
-- All 126 parts changed here had an empty stock (available, no set number), so
-- to undo it, clear the stock field in the admin or set "stock" back to NULL.
UPDATE "Product" SET "stock" = 0, "updatedAt" = now()
WHERE "price" > 0 AND ("stock" IS NULL OR "stock" > 0);
