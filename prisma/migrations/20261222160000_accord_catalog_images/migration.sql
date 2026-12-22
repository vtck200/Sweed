-- Data update: attach the illustrative images (public/parts/<OEM>.png) to the
-- Honda Accord starter catalog, and add engine/trim to names that were duplicated.
-- Only touches Honda Accord catalog products; does nothing on an empty database.

INSERT INTO "ProductImage" ("id", "productId", "url", "sortOrder")
SELECT 'acc' || md5(p."id"), p."id", '/parts/' || p."oemNumber" || '.png', 0
FROM "Product" p
WHERE p."brand" = 'HONDA'
  AND p."nameAr" LIKE '%أكورد%'
  AND p."oemNumber" IN ('15400-PLM-A02', '94109-14000', '80292-SDA-407', '08200-9008', '08200-HCF2', 'OL999-9011', '08798-9008', '12290-6A0-A01', '42510-TVA-A00', '44600-TVA-A00', '42200-TVA-A61', '12341-59B-013', '19310-6A0-A01', '14400-RCA-A01', '12290-R70-A01', '43022-TA0-A81', '45251-TA5-A00', '45251-T2F-A51', '45022-TE0-A61', '45251-TA6-A00', '17220-64A-A00', '80292-TBA-A11', '45022-T54-T00', '43022-T38-A01', '45251-30A-A00', '76620-30A-A01', '76630-30A-A01', '76622-T6P-H03', '76632-TZ3-A04', '31110-5AG-Z01', '30520-59B-033', '31100-6NA-A01', '17220-6A0-A00', '17220-6B2-A00', '45022-TVA-A00', '45022-TVC-A51', '43022-TVA-A51', '45251-TVC-A00', '76620-TVA-A01', '76630-TVA-A01', '36531-6A0-A01', '36532-6A0-A01', '19200-6A0-A01', '19200-6B2-A01', '31100-5PA-A02', '44305-TVA-A51', '44306-TVA-A51', '12341-RPY-G01', '19310-5MS-H01', '17220-5A2-A00', '17220-5G0-A00', '12290-5A2-A02', '45022-T2G-A01', '45022-T2F-A01', '42510-T2F-A00', '44300-T2A-A51', '44300-T2A-A61', '42200-T2A-A51', '76620-T2F-A01', '76630-T2F-A01', '36531-5A2-A01', '36532-5A2-A01', '12341-5A2-A01', '19200-5A2-A01', '31100-5A2-A02', '44305-T2A-A21', '44306-T2A-A21', '17220-R40-A00', '17220-R70-A00', '12290-R40-A02', '45022-TA5-X01', '43022-TA0-A41', '42510-TA0-A02', '44300-TA0-A62', '42200-TA0-A51', '76620-TA0-A02', '76630-TA0-A02', '36531-R40-A01', '36532-R40-A01', '12341-R40-A00', '19200-R40-A01', '31100-R40-A01', '44305-TA0-A50', '44306-TA0-A50', '15400-PLC-004', '17220-RAA-A00', '17220-RAA-A01', '17220-RCA-A00', '17220-RDA-A00', '80292-SDA-A01', '9807B-5617W', '45022-SDA-A10', '45022-SDB-A11', '43022-SV4-G23', '42510-SDA-A00', '44300-TR4-A51', '42200-SDA-A51', '76620-SDA-A01', '76630-SDA-A01', '36531-RAA-A02', '36532-RAA-A02', '12341-RTA-000', '19200-RAA-A01', '19301-RAA-A02', '30520-RRA-007', '30520-RCA-S01', '31100-RAA-A05', '31100-RTA-033', '17220-PAA-A00', '17220-P8C-A00', '80291-S84-A01', '98079-5514N', '43022-SY8-A02', '45251-S84-A01', '42510-S84-A50', '44300-S84-A02', '42200-S84-C52', '76620-S84-A01', '76630-S84-A01', '12341-P0A-000', '12030-P0A-000', '19200-P0A-003', '14400-PAA-A02', '13405-PAA-A03', '14400-P8A-A02', '31100-P8C-A02')
  AND NOT EXISTS (SELECT 1 FROM "ProductImage" i WHERE i."productId" = p."id")
ON CONFLICT ("id") DO NOTHING;

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 2018 إلى 2022 (1.5 تيربو) - أصلي', "nameEn" = 'Honda Accord 2018-2022 Engine Air Filter (1.5T) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-6A0-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 2018 إلى 2022 (2.0 تيربو) - أصلي', "nameEn" = 'Honda Accord 2018-2022 Engine Air Filter (2.0T) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-6B2-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فحمات فرامل أمامية هوندا أكورد 2018 إلى 2022 (1.5 تيربو) - أصلي', "nameEn" = 'Honda Accord 2018-2022 Front Brake Pads (1.5T) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '45022-TVA-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فحمات فرامل أمامية هوندا أكورد 2018 إلى 2022 (2.0 تيربو وفئات Sport) - أصلي', "nameEn" = 'Honda Accord 2018-2022 Front Brake Pads (2.0T and Sport trims) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '45022-TVC-A51' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'طرمبة ماء هوندا أكورد 2018 إلى 2022 (1.5 تيربو) - أصلي', "nameEn" = 'Honda Accord 2018-2022 Water Pump (1.5T) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '19200-6A0-A01' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'طرمبة ماء هوندا أكورد 2018 إلى 2022 (2.0 تيربو) - أصلي', "nameEn" = 'Honda Accord 2018-2022 Water Pump (2.0T) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '19200-6B2-A01' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 2013 إلى 2017 (2.4 - 4 سلندر) - أصلي', "nameEn" = 'Honda Accord 2013-2017 Engine Air Filter (2.4L 4-cyl) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-5A2-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 2013 إلى 2017 (V6) - أصلي', "nameEn" = 'Honda Accord 2013-2017 Engine Air Filter (V6) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-5G0-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فحمات فرامل أمامية هوندا أكورد 2013 إلى 2017 (فئات EX و EX-L و V6 و Sport) - أصلي', "nameEn" = 'Honda Accord 2013-2017 Front Brake Pads (EX, EX-L, V6, Sport) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '45022-T2G-A01' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فحمات فرامل أمامية هوندا أكورد 2013 إلى 2017 (فئات LX و LX-S) - أصلي', "nameEn" = 'Honda Accord 2013-2017 Front Brake Pads (LX / LX-S) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '45022-T2F-A01' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 2008 إلى 2012 (2.4 - 4 سلندر) - أصلي', "nameEn" = 'Honda Accord 2008-2012 Engine Air Filter (2.4L 4-cyl) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-R40-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 2008 إلى 2012 (V6) - أصلي', "nameEn" = 'Honda Accord 2008-2012 Engine Air Filter (V6) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-R70-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 2003 إلى 2005 (4 سلندر) - أصلي', "nameEn" = 'Honda Accord 2003-2005 Engine Air Filter (4-cyl) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-RAA-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 2006 إلى 2007 (4 سلندر) - أصلي', "nameEn" = 'Honda Accord 2006-2007 Engine Air Filter (4-cyl) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-RAA-A01' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 2003 إلى 2005 (V6) - أصلي', "nameEn" = 'Honda Accord 2003-2005 Engine Air Filter (V6) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-RCA-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 2006 إلى 2007 (V6) - أصلي', "nameEn" = 'Honda Accord 2006-2007 Engine Air Filter (V6) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-RDA-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فحمات فرامل أمامية هوندا أكورد 2003 إلى 2007 (4 سلندر) - أصلي', "nameEn" = 'Honda Accord 2003-2007 Front Brake Pads (4-cyl) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '45022-SDA-A10' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فحمات فرامل أمامية هوندا أكورد 2003 إلى 2007 (V6) - أصلي', "nameEn" = 'Honda Accord 2003-2007 Front Brake Pads (V6) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '45022-SDB-A11' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'كويل إشعال هوندا أكورد 2003 إلى 2007 (4 سلندر) - أصلي', "nameEn" = 'Honda Accord 2003-2007 Ignition Coil (4-cyl) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '30520-RRA-007' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'كويل إشعال هوندا أكورد 2003 إلى 2007 (V6) - أصلي', "nameEn" = 'Honda Accord 2003-2007 Ignition Coil (V6) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '30520-RCA-S01' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 1998 إلى 2002 (4 سلندر) - أصلي', "nameEn" = 'Honda Accord 1998-2002 Engine Air Filter (4-cyl) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-PAA-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'فلتر هواء المكينة هوندا أكورد 1998 إلى 2002 (V6) - أصلي', "nameEn" = 'Honda Accord 1998-2002 Engine Air Filter (V6) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '17220-P8C-A00' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'سير تايمن هوندا أكورد 1998 إلى 2002 (4 سلندر) - أصلي', "nameEn" = 'Honda Accord 1998-2002 Timing Belt (4-cyl) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '14400-PAA-A02' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';

UPDATE "Product" SET "nameAr" = 'سير تايمن هوندا أكورد 1998 إلى 2002 (V6) - أصلي', "nameEn" = 'Honda Accord 1998-2002 Timing Belt (V6) (Genuine)', "updatedAt" = now()
WHERE "oemNumber" = '14400-P8A-A02' AND "brand" = 'HONDA' AND "nameAr" LIKE '%أكورد%';
