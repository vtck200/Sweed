-- Data update: supplier-confirmed part numbers for the Accord photos.
-- 1) undo the earlier sight-matched photos (back to the illustration),
-- 2) attach the supplier's photos (public/parts/supplier/<OEM>.jpg) as the first image.
-- Only touches Honda Accord catalog products; does nothing on an empty database.

UPDATE "ProductImage" i
SET "url" = '/parts/' || p."oemNumber" || '.png', "sortOrder" = 0
FROM "Product" p
WHERE i."productId" = p."id"
  AND i."id" = 'acc' || md5(p."id")
  AND i."url" = '/parts/photos/' || p."oemNumber" || '.jpg'
  AND p."brand" = 'HONDA'
  AND p."nameAr" LIKE '%أكورد%';

DELETE FROM "ProductImage" i
USING "Product" p
WHERE i."productId" = p."id"
  AND i."id" = 'acp' || md5(p."id")
  AND i."url" = '/parts/photos/' || p."oemNumber" || '.jpg'
  AND p."brand" = 'HONDA'
  AND p."nameAr" LIKE '%أكورد%';

UPDATE "ProductImage" i
SET "url" = '/parts/supplier/' || p."oemNumber" || '.jpg', "sortOrder" = -1
FROM "Product" p
WHERE i."productId" = p."id"
  AND i."id" = 'acc' || md5(p."id")
  AND i."url" = '/parts/' || p."oemNumber" || '.png'
  AND p."brand" = 'HONDA'
  AND p."nameAr" LIKE '%أكورد%'
  AND p."oemNumber" IN ('12030-P0A-000', '12290-5A2-A02', '12290-R40-A02', '12341-5A2-A01', '12341-P0A-000', '12341-R40-A00', '12341-RPY-G01', '12341-RTA-000', '13405-PAA-A03', '14400-P8A-A02', '14400-PAA-A02', '15400-PLC-004', '17220-5A2-A00', '17220-5G0-A00', '17220-6A0-A00', '17220-6B2-A00', '17220-P8C-A00', '17220-PAA-A00', '17220-R40-A00', '17220-R70-A00', '17220-RAA-A00', '17220-RAA-A01', '17220-RCA-A00', '17220-RDA-A00', '19200-5A2-A01', '19200-6A0-A01', '19200-6B2-A01', '19200-P0A-003', '19200-R40-A01', '19200-RAA-A01', '19301-RAA-A02', '19310-5MS-H01', '30520-RCA-S01', '30520-RRA-007', '31100-5A2-A02', '31100-P8C-A02', '31100-R40-A01', '31100-RAA-A05', '31100-RTA-033', '31110-5AG-Z01', '36531-5A2-A01', '36531-6A0-A01', '36531-R40-A01', '36531-RAA-A02', '36532-5A2-A01', '36532-6A0-A01', '36532-R40-A01', '36532-RAA-A02', '42200-S84-C52', '42200-SDA-A51', '42200-T2A-A51', '42200-TA0-A51', '42510-S84-A50', '42510-SDA-A00', '42510-T2F-A00', '42510-TA0-A02', '43022-SV4-G23', '43022-SY8-A02', '43022-TA0-A41', '43022-TA0-A81', '43022-TVA-A51', '44300-S84-A02', '44300-T2A-A51', '44300-T2A-A61', '44300-TA0-A62', '44300-TR4-A51', '44305-T2A-A21', '44305-TA0-A50', '44305-TVA-A51', '44306-T2A-A21', '44306-TA0-A50', '44306-TVA-A51', '45022-SDA-A10', '45022-SDB-A11', '45022-T2F-A01', '45022-T2G-A01', '45022-TA5-X01', '45022-TE0-A61', '45022-TVA-A00', '45022-TVC-A51', '45251-S84-A01', '45251-T2F-A51', '45251-TA5-A00', '76620-S84-A01', '76620-SDA-A01', '76620-T2F-A01', '76620-TA0-A02', '76620-TVA-A01', '76630-S84-A01', '76630-SDA-A01', '76630-T2F-A01', '76630-TA0-A02', '76630-TVA-A01', '76632-TZ3-A04', '80291-S84-A01', '80292-SDA-A01', '80292-TBA-A11', '98079-5514N', '9807B-5617W');

INSERT INTO "ProductImage" ("id", "productId", "url", "sortOrder")
SELECT 'acs' || md5(p."id"), p."id", '/parts/supplier/' || p."oemNumber" || '.jpg', -1
FROM "Product" p
WHERE p."brand" = 'HONDA'
  AND p."nameAr" LIKE '%أكورد%'
  AND p."oemNumber" IN ('12030-P0A-000', '12290-5A2-A02', '12290-R40-A02', '12341-5A2-A01', '12341-P0A-000', '12341-R40-A00', '12341-RPY-G01', '12341-RTA-000', '13405-PAA-A03', '14400-P8A-A02', '14400-PAA-A02', '15400-PLC-004', '17220-5A2-A00', '17220-5G0-A00', '17220-6A0-A00', '17220-6B2-A00', '17220-P8C-A00', '17220-PAA-A00', '17220-R40-A00', '17220-R70-A00', '17220-RAA-A00', '17220-RAA-A01', '17220-RCA-A00', '17220-RDA-A00', '19200-5A2-A01', '19200-6A0-A01', '19200-6B2-A01', '19200-P0A-003', '19200-R40-A01', '19200-RAA-A01', '19301-RAA-A02', '19310-5MS-H01', '30520-RCA-S01', '30520-RRA-007', '31100-5A2-A02', '31100-P8C-A02', '31100-R40-A01', '31100-RAA-A05', '31100-RTA-033', '31110-5AG-Z01', '36531-5A2-A01', '36531-6A0-A01', '36531-R40-A01', '36531-RAA-A02', '36532-5A2-A01', '36532-6A0-A01', '36532-R40-A01', '36532-RAA-A02', '42200-S84-C52', '42200-SDA-A51', '42200-T2A-A51', '42200-TA0-A51', '42510-S84-A50', '42510-SDA-A00', '42510-T2F-A00', '42510-TA0-A02', '43022-SV4-G23', '43022-SY8-A02', '43022-TA0-A41', '43022-TA0-A81', '43022-TVA-A51', '44300-S84-A02', '44300-T2A-A51', '44300-T2A-A61', '44300-TA0-A62', '44300-TR4-A51', '44305-T2A-A21', '44305-TA0-A50', '44305-TVA-A51', '44306-T2A-A21', '44306-TA0-A50', '44306-TVA-A51', '45022-SDA-A10', '45022-SDB-A11', '45022-T2F-A01', '45022-T2G-A01', '45022-TA5-X01', '45022-TE0-A61', '45022-TVA-A00', '45022-TVC-A51', '45251-S84-A01', '45251-T2F-A51', '45251-TA5-A00', '76620-S84-A01', '76620-SDA-A01', '76620-T2F-A01', '76620-TA0-A02', '76620-TVA-A01', '76630-S84-A01', '76630-SDA-A01', '76630-T2F-A01', '76630-TA0-A02', '76630-TVA-A01', '76632-TZ3-A04', '80291-S84-A01', '80292-SDA-A01', '80292-TBA-A11', '98079-5514N', '9807B-5617W')
  AND NOT EXISTS (
    SELECT 1 FROM "ProductImage" i
    WHERE i."productId" = p."id" AND i."url" = '/parts/supplier/' || p."oemNumber" || '.jpg'
  )
ON CONFLICT ("id") DO NOTHING;
