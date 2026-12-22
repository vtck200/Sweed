-- Data update: hide 8 supplier photos that show used/rusty parts; the location drawing
-- becomes the main image again. The files stay in public/parts/supplier so this is easy to undo.
-- Only touches Honda Accord catalog products; does nothing on an empty database.

DELETE FROM "ProductImage" i
USING "Product" p
WHERE i."productId" = p."id"
  AND i."url" = '/parts/supplier/' || p."oemNumber" || '.jpg'
  AND p."brand" = 'HONDA'
  AND p."nameAr" LIKE '%أكورد%'
  AND p."oemNumber" IN ('42510-TA0-A02', '44306-T2A-A21', '44306-TVA-A51', '19310-5MS-H01', '42200-S84-C52', '44305-TA0-A50', '31100-P8C-A02', '31100-R40-A01')
  AND EXISTS (SELECT 1 FROM "ProductImage" x WHERE x."productId" = p."id" AND x."url" = '/parts/' || p."oemNumber" || '.png');
