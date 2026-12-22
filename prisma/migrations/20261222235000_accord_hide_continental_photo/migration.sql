-- Data update: hide the supplier photo of 43022-TVA-A51 (another brand's bag is visible in it);
-- the location drawing becomes the main image until a photo of the genuine part arrives.
-- The file stays in public/parts/supplier so this is easy to undo. Does nothing on an empty database.

DELETE FROM "ProductImage" i
USING "Product" p
WHERE i."productId" = p."id"
  AND i."url" = '/parts/supplier/43022-TVA-A51.jpg'
  AND p."oemNumber" = '43022-TVA-A51'
  AND p."brand" = 'HONDA'
  AND p."nameAr" LIKE '%أكورد%'
  AND EXISTS (SELECT 1 FROM "ProductImage" x WHERE x."productId" = p."id" AND x."url" = '/parts/43022-TVA-A51.png');
