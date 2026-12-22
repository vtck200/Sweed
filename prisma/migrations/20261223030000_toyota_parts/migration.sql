-- Data: 235 genuine Toyota parts (Land Cruiser, Camry, Corolla, Yaris, Prado) from the store
-- owner's sheets, with our own location drawings (public/parts/<OEM>.png).
-- They have no price yet, so they are added hidden; a price in the admin or in an import shows them.
-- Safe on any database: skips part numbers that already exist, does nothing on an empty one.

-- 1) Categories
INSERT INTO "Category" ("id", "slug", "nameAr", "nameEn")
SELECT 'cat' || md5(v.slug), v.slug, v.ar, v.en
FROM (VALUES
  ('صدامات-وشبوك', 'صدامات وشبوك', 'Bumpers & Grilles'),
  ('شمعات-واسطبات', 'شمعات واسطبات', 'Lights'),
  ('كبوت-ورفارف', 'كبوت ورفارف', 'Hoods & Fenders'),
  ('فرامل', 'فرامل', 'Brakes'),
  ('فلاتر', 'فلاتر', 'Filters'),
  ('كهرباء-واشعال', 'كهرباء وإشعال', 'Electrical & Ignition'),
  ('محرك', 'محرك', 'Engine'),
  ('تبريد', 'تبريد', 'Cooling'),
  ('تعليق-ومحاور', 'تعليق ومحاور', 'Suspension & Axles')
) AS v(slug, ar, en)
WHERE EXISTS (SELECT 1 FROM "Product" WHERE "brand" = 'HONDA')
  AND NOT EXISTS (SELECT 1 FROM "Category" c WHERE c."nameAr" = v.ar)
ON CONFLICT ("slug") DO NOTHING;

-- 2) Parts, under the supplier of the existing parts, so importing the same sheet with costs updates them.
INSERT INTO "Product" ("id", "supplierId", "supplierSku", "oemNumber", "oemNormalized", "nameAr", "nameEn", "brand",
  "categoryId", "cost", "price", "stock", "descriptionAr", "descriptionEn", "searchText", "active", "createdAt", "updatedAt")
SELECT 'toy' || md5(v.oem), s.id, v.oem, v.oem, v.oemn, v.ar, v.en, 'TOYOTA',
  (SELECT c."id" FROM "Category" c WHERE c."nameAr" = v.cat ORDER BY c."createdAt" LIMIT 1), 0, 0, NULL, v.d_ar, v.d_en, v.search, false, now(), now()
FROM (VALUES
  ('52119-60904', '5211960904', 'صدام أمامي تويوتا لاندكروزر 100 2000 - أصلي', 'Toyota Land Cruiser 100 2000 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا لاندكروزر 100 2000.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2000
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• الرقم مأخوذ من كتالوج موديل 2000، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Land Cruiser 100 2000.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Land Cruiser 100 2000
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• The number comes from the 2000 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211960904 52119-60904 5211960904 صدام امامي تويوتا لاندكروزر 100 2000 - اصلي toyota land cruiser 100 2000 front bumper cover (genuine) toyota صدام امامي لتويوتا لاندكروزر 100 2000. front bumper cover for toyota land cruiser 100 2000. تويوتا لاندكروزر toyota land cruiser 2000'),
  ('52110-60010', '5211060010', 'حديدة الصدام الأمامي تويوتا لاندكروزر 100 2000 - أصلي', 'Toyota Land Cruiser 100 2000 Front Bumper Reinforcement (Genuine)', 'صدامات وشبوك', 'حديدة الصدام الأمامي لتويوتا لاندكروزر 100 2000.

الحديدة اللي ورا غلاف الصدام. تمتص قوة الصدمة وتحمي هيكل السيارة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2000
• الكمية: قطعة وحدة

قبل ما تطلب
• افحصها بعد أي حادث حتى لو الصدام من برا سليم
• الرقم مأخوذ من كتالوج موديل 2000، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Reinforcement for Toyota Land Cruiser 100 2000.

The metal beam behind the bumper cover. It takes the impact and protects the body.

Part details
• Models: Toyota Land Cruiser 100 2000
• Quantity: One piece

Before you order
• Check it after any accident, even if the bumper looks fine from outside
• The number comes from the 2000 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211060010 52110-60010 5211060010 حديده الصدام الامامي تويوتا لاندكروزر 100 2000 - اصلي toyota land cruiser 100 2000 front bumper reinforcement (genuine) toyota حديده الصدام الامامي لتويوتا لاندكروزر 100 2000. front bumper reinforcement for toyota land cruiser 100 2000. تويوتا لاندكروزر toyota land cruiser 2000'),
  ('52197-60010', '5219760010', 'دعامة ذراع الصدام الأمامي تويوتا لاندكروزر 100 2000 - أصلي', 'Toyota Land Cruiser 100 2000 Front Bumper Arm Support (Genuine)', 'صدامات وشبوك', 'دعامة ذراع الصدام الأمامي لتويوتا لاندكروزر 100 2000.

تثبّت الصدام في مكانه وتخلي أطرافه راكبة على الرفرف بدون فراغ.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2000
• الكمية: قطعة وحدة

قبل ما تطلب
• إذا الصدام مرتخي أو طالع من طرفه، غالباً هذي هي المكسورة
• الرقم مأخوذ من كتالوج موديل 2000، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Arm Support for Toyota Land Cruiser 100 2000.

Holds the bumper in place and keeps its edges flush with the fender.

Part details
• Models: Toyota Land Cruiser 100 2000
• Quantity: One piece

Before you order
• If the bumper is loose or sticking out at one end, this is often the broken part
• The number comes from the 2000 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5219760010 52197-60010 5219760010 دعامه ذراع الصدام الامامي تويوتا لاندكروزر 100 2000 - اصلي toyota land cruiser 100 2000 front bumper arm support (genuine) toyota دعامه ذراع الصدام الامامي لتويوتا لاندكروزر 100 2000. front bumper arm support for toyota land cruiser 100 2000. تويوتا لاندكروزر toyota land cruiser 2000'),
  ('52611-60010', '5261160010', 'فلين الصدام الأمامي تويوتا لاندكروزر 100 2000 - أصلي', 'Toyota Land Cruiser 100 2000 Front Bumper Energy Absorber (Genuine)', 'صدامات وشبوك', 'فلين الصدام الأمامي لتويوتا لاندكروزر 100 2000.

طبقة بين غلاف الصدام والحديدة تخفف الصدمات الخفيفة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2000
• الكمية: قطعة وحدة

قبل ما تطلب
• تتغير مع الصدام إذا كانت مكسورة أو مفتتة
• الرقم مأخوذ من كتالوج موديل 2000، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Energy Absorber for Toyota Land Cruiser 100 2000.

A layer between the bumper cover and the beam that softens light impacts.

Part details
• Models: Toyota Land Cruiser 100 2000
• Quantity: One piece

Before you order
• Replace it with the bumper if it is broken or crumbling
• The number comes from the 2000 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5261160010 52611-60010 5261160010 فلين الصدام الامامي تويوتا لاندكروزر 100 2000 - اصلي toyota land cruiser 100 2000 front bumper energy absorber (genuine) toyota فلين الصدام الامامي لتويوتا لاندكروزر 100 2000. front bumper energy absorber for toyota land cruiser 100 2000. تويوتا لاندكروزر toyota land cruiser 2000'),
  ('52116-60110', '5211660110', 'قاعدة جنب الصدام يسار تويوتا لاندكروزر 100 2000 - أصلي', 'Toyota Land Cruiser 100 2000 Bumper Side Support, Left (Genuine)', 'صدامات وشبوك', 'قاعدة جنب الصدام يسار لتويوتا لاندكروزر 100 2000.

تثبّت الصدام في مكانه وتخلي أطرافه راكبة على الرفرف بدون فراغ.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2000
• الكمية: قطعة وحدة

قبل ما تطلب
• إذا الصدام مرتخي أو طالع من طرفه، غالباً هذي هي المكسورة
• الرقم مأخوذ من كتالوج موديل 2000، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Bumper Side Support, Left for Toyota Land Cruiser 100 2000.

Holds the bumper in place and keeps its edges flush with the fender.

Part details
• Models: Toyota Land Cruiser 100 2000
• Quantity: One piece

Before you order
• If the bumper is loose or sticking out at one end, this is often the broken part
• The number comes from the 2000 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211660110 52116-60110 5211660110 قاعده جنب الصدام يسار تويوتا لاندكروزر 100 2000 - اصلي toyota land cruiser 100 2000 bumper side support, left (genuine) toyota قاعده جنب الصدام يسار لتويوتا لاندكروزر 100 2000. bumper side support, left for toyota land cruiser 100 2000. تويوتا لاندكروزر toyota land cruiser 2000'),
  ('52147-60050', '5214760050', 'كرسي تثبيت الصدام تويوتا لاندكروزر 100 2000 - أصلي', 'Toyota Land Cruiser 100 2000 Bumper Mounting Cushion (Genuine)', 'صدامات وشبوك', 'كرسي تثبيت الصدام لتويوتا لاندكروزر 100 2000.

تثبّت الصدام في مكانه وتخلي أطرافه راكبة على الرفرف بدون فراغ.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2000
• الكمية: قطعة وحدة

قبل ما تطلب
• إذا الصدام مرتخي أو طالع من طرفه، غالباً هذي هي المكسورة
• الرقم مأخوذ من كتالوج موديل 2000، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Bumper Mounting Cushion for Toyota Land Cruiser 100 2000.

Holds the bumper in place and keeps its edges flush with the fender.

Part details
• Models: Toyota Land Cruiser 100 2000
• Quantity: One piece

Before you order
• If the bumper is loose or sticking out at one end, this is often the broken part
• The number comes from the 2000 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5214760050 52147-60050 5214760050 كرسي تثبيت الصدام تويوتا لاندكروزر 100 2000 - اصلي toyota land cruiser 100 2000 bumper mounting cushion (genuine) toyota كرسي تثبيت الصدام لتويوتا لاندكروزر 100 2000. bumper mounting cushion for toyota land cruiser 100 2000. تويوتا لاندكروزر toyota land cruiser 2000'),
  ('52119-60918', '5211960918', 'صدام أمامي تويوتا لاندكروزر 100 2002 إلى 2007 - أصلي', 'Toyota Land Cruiser 100 2002-2007 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا لاندكروزر 100 2002 إلى 2007.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2002 إلى 2007
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Land Cruiser 100 2002-2007.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Land Cruiser 100 2002-2007
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211960918 52119-60918 5211960918 صدام امامي تويوتا لاندكروزر 100 2002 الي 2007 - اصلي toyota land cruiser 100 2002-2007 front bumper cover (genuine) toyota صدام امامي لتويوتا لاندكروزر 100 2002 الي 2007. front bumper cover for toyota land cruiser 100 2002-2007. 2002 2003 2004 2005 2006 2007 تويوتا لاندكروزر toyota land cruiser 2002 2003 2004 2005 2006 2007'),
  ('52021-60120', '5202160120', 'حديدة الصدام الأمامي تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Bumper Reinforcement (Genuine)', 'صدامات وشبوك', 'حديدة الصدام الأمامي لتويوتا لاندكروزر 100 2006.

الحديدة اللي ورا غلاف الصدام. تمتص قوة الصدمة وتحمي هيكل السيارة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: قطعة وحدة

قبل ما تطلب
• افحصها بعد أي حادث حتى لو الصدام من برا سليم
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Reinforcement for Toyota Land Cruiser 100 2006.

The metal beam behind the bumper cover. It takes the impact and protects the body.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One piece

Before you order
• Check it after any accident, even if the bumper looks fine from outside
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5202160120 52021-60120 5202160120 حديده الصدام الامامي تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front bumper reinforcement (genuine) toyota حديده الصدام الامامي لتويوتا لاندكروزر 100 2006. front bumper reinforcement for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('81010-60070', '8101060070', 'شمعة أمامية يمين كاملة تويوتا لاندكروزر 100 2000 - أصلي', 'Toyota Land Cruiser 100 2000 Headlight Assembly, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين كاملة لتويوتا لاندكروزر 100 2000.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2000
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2000، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Assembly, Right for Toyota Land Cruiser 100 2000.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Land Cruiser 100 2000
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• The number comes from the 2000 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8101060070 81010-60070 8101060070 شمعه اماميه يمين كامله تويوتا لاندكروزر 100 2000 - اصلي toyota land cruiser 100 2000 headlight assembly, right (genuine) toyota شمعه اماميه يمين كامله لتويوتا لاندكروزر 100 2000. headlight assembly, right for toyota land cruiser 100 2000. تويوتا لاندكروزر toyota land cruiser 2000'),
  ('81050-60070', '8105060070', 'شمعة أمامية يسار كاملة تويوتا لاندكروزر 100 2000 - أصلي', 'Toyota Land Cruiser 100 2000 Headlight Assembly, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار كاملة لتويوتا لاندكروزر 100 2000.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2000
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2000، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Assembly, Left for Toyota Land Cruiser 100 2000.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Land Cruiser 100 2000
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• The number comes from the 2000 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8105060070 81050-60070 8105060070 شمعه اماميه يسار كامله تويوتا لاندكروزر 100 2000 - اصلي toyota land cruiser 100 2000 headlight assembly, left (genuine) toyota شمعه اماميه يسار كامله لتويوتا لاندكروزر 100 2000. headlight assembly, left for toyota land cruiser 100 2000. تويوتا لاندكروزر toyota land cruiser 2000'),
  ('81019-60070', '8101960070', 'وحدة الشمعة يمين تويوتا لاندكروزر 100 2000 - أصلي', 'Toyota Land Cruiser 100 2000 Headlight Unit, Right (Genuine)', 'شمعات واسطبات', 'وحدة الشمعة يمين لتويوتا لاندكروزر 100 2000.

وحدة الشمعة الأمامية: العدسة والعاكس.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2000
• الكمية: وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك لأن الأرقام تختلف
• اللمبات تنطلب لحالها إذا ما جت معها
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2000، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Unit, Right for Toyota Land Cruiser 100 2000.

The headlight unit: lens and reflector.

Part details
• Models: Toyota Land Cruiser 100 2000
• Quantity: One unit, for one side

Before you order
• Check your headlight type: the numbers differ
• Bulbs may need to be ordered separately
• Have the beam aimed after fitting
• The number comes from the 2000 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8101960070 81019-60070 8101960070 وحده الشمعه يمين تويوتا لاندكروزر 100 2000 - اصلي toyota land cruiser 100 2000 headlight unit, right (genuine) toyota وحده الشمعه يمين لتويوتا لاندكروزر 100 2000. headlight unit, right for toyota land cruiser 100 2000. تويوتا لاندكروزر toyota land cruiser 2000'),
  ('81059-60070', '8105960070', 'وحدة الشمعة يسار تويوتا لاندكروزر 100 2000 - أصلي', 'Toyota Land Cruiser 100 2000 Headlight Unit, Left (Genuine)', 'شمعات واسطبات', 'وحدة الشمعة يسار لتويوتا لاندكروزر 100 2000.

وحدة الشمعة الأمامية: العدسة والعاكس.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2000
• الكمية: وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك لأن الأرقام تختلف
• اللمبات تنطلب لحالها إذا ما جت معها
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2000، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Unit, Left for Toyota Land Cruiser 100 2000.

The headlight unit: lens and reflector.

Part details
• Models: Toyota Land Cruiser 100 2000
• Quantity: One unit, for one side

Before you order
• Check your headlight type: the numbers differ
• Bulbs may need to be ordered separately
• Have the beam aimed after fitting
• The number comes from the 2000 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8105960070 81059-60070 8105960070 وحده الشمعه يسار تويوتا لاندكروزر 100 2000 - اصلي toyota land cruiser 100 2000 headlight unit, left (genuine) toyota وحده الشمعه يسار لتويوتا لاندكروزر 100 2000. headlight unit, left for toyota land cruiser 100 2000. تويوتا لاندكروزر toyota land cruiser 2000'),
  ('81010-60071', '8101060071', 'شمعة أمامية يمين كاملة تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Headlight Assembly, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين كاملة لتويوتا لاندكروزر 100 2006.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Assembly, Right for Toyota Land Cruiser 100 2006.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8101060071 81010-60071 8101060071 شمعه اماميه يمين كامله تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 headlight assembly, right (genuine) toyota شمعه اماميه يمين كامله لتويوتا لاندكروزر 100 2006. headlight assembly, right for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('81050-60071', '8105060071', 'شمعة أمامية يسار كاملة تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Headlight Assembly, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار كاملة لتويوتا لاندكروزر 100 2006.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Assembly, Left for Toyota Land Cruiser 100 2006.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8105060071 81050-60071 8105060071 شمعه اماميه يسار كامله تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 headlight assembly, left (genuine) toyota شمعه اماميه يسار كامله لتويوتا لاندكروزر 100 2006. headlight assembly, left for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('81130-60B20', '8113060B20', 'وحدة الشمعة يمين تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Headlight Unit, Right (Genuine)', 'شمعات واسطبات', 'وحدة الشمعة يمين لتويوتا لاندكروزر 100 2006.

وحدة الشمعة الأمامية: العدسة والعاكس.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك لأن الأرقام تختلف
• اللمبات تنطلب لحالها إذا ما جت معها
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Unit, Right for Toyota Land Cruiser 100 2006.

The headlight unit: lens and reflector.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One unit, for one side

Before you order
• Check your headlight type: the numbers differ
• Bulbs may need to be ordered separately
• Have the beam aimed after fitting
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8113060b20 81130-60b20 8113060b20 وحده الشمعه يمين تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 headlight unit, right (genuine) toyota وحده الشمعه يمين لتويوتا لاندكروزر 100 2006. headlight unit, right for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('81130-60B21', '8113060B21', 'وحدة الشمعة يمين تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Headlight Unit, Right (Genuine)', 'شمعات واسطبات', 'وحدة الشمعة يمين لتويوتا لاندكروزر 100 2006.

وحدة الشمعة الأمامية: العدسة والعاكس.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك لأن الأرقام تختلف
• اللمبات تنطلب لحالها إذا ما جت معها
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Unit, Right for Toyota Land Cruiser 100 2006.

The headlight unit: lens and reflector.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One unit, for one side

Before you order
• Check your headlight type: the numbers differ
• Bulbs may need to be ordered separately
• Have the beam aimed after fitting
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8113060b21 81130-60b21 8113060b21 وحده الشمعه يمين تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 headlight unit, right (genuine) toyota وحده الشمعه يمين لتويوتا لاندكروزر 100 2006. headlight unit, right for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('81170-60B10', '8117060B10', 'وحدة الشمعة يسار تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Headlight Unit, Left (Genuine)', 'شمعات واسطبات', 'وحدة الشمعة يسار لتويوتا لاندكروزر 100 2006.

وحدة الشمعة الأمامية: العدسة والعاكس.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك لأن الأرقام تختلف
• اللمبات تنطلب لحالها إذا ما جت معها
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Unit, Left for Toyota Land Cruiser 100 2006.

The headlight unit: lens and reflector.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One unit, for one side

Before you order
• Check your headlight type: the numbers differ
• Bulbs may need to be ordered separately
• Have the beam aimed after fitting
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8117060b10 81170-60b10 8117060b10 وحده الشمعه يسار تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 headlight unit, left (genuine) toyota وحده الشمعه يسار لتويوتا لاندكروزر 100 2006. headlight unit, left for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('81170-60B11', '8117060B11', 'وحدة الشمعة يسار تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Headlight Unit, Left (Genuine)', 'شمعات واسطبات', 'وحدة الشمعة يسار لتويوتا لاندكروزر 100 2006.

وحدة الشمعة الأمامية: العدسة والعاكس.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك لأن الأرقام تختلف
• اللمبات تنطلب لحالها إذا ما جت معها
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Unit, Left for Toyota Land Cruiser 100 2006.

The headlight unit: lens and reflector.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One unit, for one side

Before you order
• Check your headlight type: the numbers differ
• Bulbs may need to be ordered separately
• Have the beam aimed after fitting
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8117060b11 81170-60b11 8117060b11 وحده الشمعه يسار تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 headlight unit, left (genuine) toyota وحده الشمعه يسار لتويوتا لاندكروزر 100 2006. headlight unit, left for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('53111-60340', '5311160340', 'الشبك الأمامي تويوتا لاندكروزر 100 2000 - أصلي', 'Toyota Land Cruiser 100 2000 Front Grille (Genuine)', 'صدامات وشبوك', 'الشبك الأمامي لتويوتا لاندكروزر 100 2000.

يدخّل الهواء للرديتر ويعطي مقدمة السيارة شكلها.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2000
• الكمية: شبك واحد

قبل ما تطلب
• شكل الشبك يختلف بين الفئات، فتأكد من الرقم
• تأكد إذا العلامة تجي معه أو تنطلب لحالها
• الرقم مأخوذ من كتالوج موديل 2000، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Grille for Toyota Land Cruiser 100 2000.

Lets air through to the radiator and gives the front of the car its look.

Part details
• Models: Toyota Land Cruiser 100 2000
• Quantity: One grille

Before you order
• The grille design differs between trims, so check the number
• Check whether the emblem is included or ordered separately
• The number comes from the 2000 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5311160340 53111-60340 5311160340 الشبك الامامي تويوتا لاندكروزر 100 2000 - اصلي toyota land cruiser 100 2000 front grille (genuine) toyota الشبك الامامي لتويوتا لاندكروزر 100 2000. front grille for toyota land cruiser 100 2000. تويوتا لاندكروزر toyota land cruiser 2000'),
  ('53101-60270', '5310160270', 'الشبك الأمامي تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Grille (Genuine)', 'صدامات وشبوك', 'الشبك الأمامي لتويوتا لاندكروزر 100 2006.

يدخّل الهواء للرديتر ويعطي مقدمة السيارة شكلها.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: شبك واحد

قبل ما تطلب
• شكل الشبك يختلف بين الفئات، فتأكد من الرقم
• تأكد إذا العلامة تجي معه أو تنطلب لحالها
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Grille for Toyota Land Cruiser 100 2006.

Lets air through to the radiator and gives the front of the car its look.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One grille

Before you order
• The grille design differs between trims, so check the number
• Check whether the emblem is included or ordered separately
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5310160270 53101-60270 5310160270 الشبك الامامي تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front grille (genuine) toyota الشبك الامامي لتويوتا لاندكروزر 100 2006. front grille for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('53101-60360', '5310160360', 'الشبك الأمامي تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Grille (Genuine)', 'صدامات وشبوك', 'الشبك الأمامي لتويوتا لاندكروزر 100 2006.

يدخّل الهواء للرديتر ويعطي مقدمة السيارة شكلها.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: شبك واحد

قبل ما تطلب
• شكل الشبك يختلف بين الفئات، فتأكد من الرقم
• تأكد إذا العلامة تجي معه أو تنطلب لحالها
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Grille for Toyota Land Cruiser 100 2006.

Lets air through to the radiator and gives the front of the car its look.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One grille

Before you order
• The grille design differs between trims, so check the number
• Check whether the emblem is included or ordered separately
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5310160360 53101-60360 5310160360 الشبك الامامي تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front grille (genuine) toyota الشبك الامامي لتويوتا لاندكروزر 100 2006. front grille for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('53301-60510', '5330160510', 'الكبوت تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Hood (Genuine)', 'كبوت ورفارف', 'الكبوت لتويوتا لاندكروزر 100 2006.

غطاء حوض المكينة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: كبوت واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• الشحن يحتاج تغليف خاص بسبب حجمه
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Hood for Toyota Land Cruiser 100 2006.

The cover over the engine bay.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One hood

Before you order
• Needs painting in your car’s colour before fitting
• Needs special packing because of its size
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5330160510 53301-60510 5330160510 الكبوت تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 hood (genuine) toyota الكبوت لتويوتا لاندكروزر 100 2006. hood for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('53801-60A40', '5380160A40', 'رفرف أمامي يمين تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Fender, Right (Genuine)', 'كبوت ورفارف', 'رفرف أمامي يمين لتويوتا لاندكروزر 100 2006.

الصاجة اللي فوق العجلة الأمامية، بين الصدام والباب.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: رفرف واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحة الإشارة إذا كانت موجودة في رفرفك
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender, Right for Toyota Land Cruiser 100 2006.

The body panel over the front wheel, between the bumper and the door.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One fender

Before you order
• Needs painting in your car’s colour before fitting
• Check for a side-marker opening if yours has one
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5380160a40 53801-60a40 5380160a40 رفرف امامي يمين تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front fender, right (genuine) toyota رفرف امامي يمين لتويوتا لاندكروزر 100 2006. front fender, right for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('53801-6A011', '538016A011', 'رفرف أمامي يمين تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Fender, Right (Genuine)', 'كبوت ورفارف', 'رفرف أمامي يمين لتويوتا لاندكروزر 100 2006.

الصاجة اللي فوق العجلة الأمامية، بين الصدام والباب.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: رفرف واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحة الإشارة إذا كانت موجودة في رفرفك
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender, Right for Toyota Land Cruiser 100 2006.

The body panel over the front wheel, between the bumper and the door.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One fender

Before you order
• Needs painting in your car’s colour before fitting
• Check for a side-marker opening if yours has one
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '538016a011 53801-6a011 538016a011 رفرف امامي يمين تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front fender, right (genuine) toyota رفرف امامي يمين لتويوتا لاندكروزر 100 2006. front fender, right for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('53802-60A40', '5380260A40', 'رفرف أمامي يسار تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Fender, Left (Genuine)', 'كبوت ورفارف', 'رفرف أمامي يسار لتويوتا لاندكروزر 100 2006.

الصاجة اللي فوق العجلة الأمامية، بين الصدام والباب.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: رفرف واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحة الإشارة إذا كانت موجودة في رفرفك
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender, Left for Toyota Land Cruiser 100 2006.

The body panel over the front wheel, between the bumper and the door.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One fender

Before you order
• Needs painting in your car’s colour before fitting
• Check for a side-marker opening if yours has one
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5380260a40 53802-60a40 5380260a40 رفرف امامي يسار تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front fender, left (genuine) toyota رفرف امامي يسار لتويوتا لاندكروزر 100 2006. front fender, left for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('53875-60021', '5387560021', 'بطانة رفرف أمامي يمين تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Fender Liner, Right (Genuine)', 'كبوت ورفارف', 'بطانة رفرف أمامي يمين لتويوتا لاندكروزر 100 2006.

تحمي الرفرف وحوض المكينة من الطين والحصى اللي ترميه العجلة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: قطعة وحدة

قبل ما تطلب
• افحص الكبسات (الأزارير) وغيّر المكسور منها مع التركيب
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender Liner, Right for Toyota Land Cruiser 100 2006.

Protects the fender and engine bay from mud and stones thrown up by the wheel.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One piece

Before you order
• Check the clips and replace broken ones when fitting
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5387560021 53875-60021 5387560021 بطانه رفرف امامي يمين تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front fender liner, right (genuine) toyota بطانه رفرف امامي يمين لتويوتا لاندكروزر 100 2006. front fender liner, right for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('53876-60021', '5387660021', 'بطانة رفرف أمامي يسار تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Fender Liner, Left (Genuine)', 'كبوت ورفارف', 'بطانة رفرف أمامي يسار لتويوتا لاندكروزر 100 2006.

تحمي الرفرف وحوض المكينة من الطين والحصى اللي ترميه العجلة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: قطعة وحدة

قبل ما تطلب
• افحص الكبسات (الأزارير) وغيّر المكسور منها مع التركيب
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender Liner, Left for Toyota Land Cruiser 100 2006.

Protects the fender and engine bay from mud and stones thrown up by the wheel.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One piece

Before you order
• Check the clips and replace broken ones when fitting
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5387660021 53876-60021 5387660021 بطانه رفرف امامي يسار تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front fender liner, left (genuine) toyota بطانه رفرف امامي يسار لتويوتا لاندكروزر 100 2006. front fender liner, left for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('76621-60070', '7662160070', 'طينية أمامية يمين تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Mud Flap, Right (Genuine)', 'كبوت ورفارف', 'طينية أمامية يمين لتويوتا لاندكروزر 100 2006.

تحمي الرفرف وحوض المكينة من الطين والحصى اللي ترميه العجلة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: قطعة وحدة

قبل ما تطلب
• افحص الكبسات (الأزارير) وغيّر المكسور منها مع التركيب
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Mud Flap, Right for Toyota Land Cruiser 100 2006.

Protects the fender and engine bay from mud and stones thrown up by the wheel.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One piece

Before you order
• Check the clips and replace broken ones when fitting
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '7662160070 76621-60070 7662160070 طينيه اماميه يمين تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front mud flap, right (genuine) toyota طينيه اماميه يمين لتويوتا لاندكروزر 100 2006. front mud flap, right for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('76622-60060', '7662260060', 'طينية أمامية يسار تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Mud Flap, Left (Genuine)', 'كبوت ورفارف', 'طينية أمامية يسار لتويوتا لاندكروزر 100 2006.

تحمي الرفرف وحوض المكينة من الطين والحصى اللي ترميه العجلة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: قطعة وحدة

قبل ما تطلب
• افحص الكبسات (الأزارير) وغيّر المكسور منها مع التركيب
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Mud Flap, Left for Toyota Land Cruiser 100 2006.

Protects the fender and engine bay from mud and stones thrown up by the wheel.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One piece

Before you order
• Check the clips and replace broken ones when fitting
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '7662260060 76622-60060 7662260060 طينيه اماميه يسار تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front mud flap, left (genuine) toyota طينيه اماميه يسار لتويوتا لاندكروزر 100 2006. front mud flap, left for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('52506-60061', '5250660061', 'الصدر الأمامي تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Panel (Genuine)', 'كبوت ورفارف', 'الصدر الأمامي لتويوتا لاندكروزر 100 2006.

الصاجة اللي تثبّت عليها الشمعات والرديتر وقفل الكبوت.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: قطعة وحدة

قبل ما تطلب
• التركيب عند ورشة سمكرة، لأن أي ميلان يأثر على ركبة الشمعات والكبوت
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Panel for Toyota Land Cruiser 100 2006.

The panel that carries the headlights, radiator and hood latch.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One piece

Before you order
• Have it fitted by a body shop: any misalignment affects the headlights and hood
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5250660061 52506-60061 5250660061 الصدر الامامي تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front panel (genuine) toyota الصدر الامامي لتويوتا لاندكروزر 100 2006. front panel for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('53903-60080', '5390360080', 'لوح المقدمة يمين تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Panel, Right (Genuine)', 'كبوت ورفارف', 'لوح المقدمة يمين لتويوتا لاندكروزر 100 2006.

الصاجة اللي تثبّت عليها الشمعات والرديتر وقفل الكبوت.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: قطعة وحدة

قبل ما تطلب
• التركيب عند ورشة سمكرة، لأن أي ميلان يأثر على ركبة الشمعات والكبوت
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Panel, Right for Toyota Land Cruiser 100 2006.

The panel that carries the headlights, radiator and hood latch.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One piece

Before you order
• Have it fitted by a body shop: any misalignment affects the headlights and hood
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5390360080 53903-60080 5390360080 لوح المقدمه يمين تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front panel, right (genuine) toyota لوح المقدمه يمين لتويوتا لاندكروزر 100 2006. front panel, right for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('53904-60010', '5390460010', 'لوح المقدمة يسار تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Front Panel, Left (Genuine)', 'كبوت ورفارف', 'لوح المقدمة يسار لتويوتا لاندكروزر 100 2006.

الصاجة اللي تثبّت عليها الشمعات والرديتر وقفل الكبوت.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: قطعة وحدة

قبل ما تطلب
• التركيب عند ورشة سمكرة، لأن أي ميلان يأثر على ركبة الشمعات والكبوت
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Panel, Left for Toyota Land Cruiser 100 2006.

The panel that carries the headlights, radiator and hood latch.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One piece

Before you order
• Have it fitted by a body shop: any misalignment affects the headlights and hood
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5390460010 53904-60010 5390460010 لوح المقدمه يسار تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 front panel, left (genuine) toyota لوح المقدمه يسار لتويوتا لاندكروزر 100 2006. front panel, left for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('53381-60041', '5338160041', 'جلدة الكبوت مع الرديتر تويوتا لاندكروزر 100 2006 - أصلي', 'Toyota Land Cruiser 100 2006 Hood to Radiator Support Seal (Genuine)', 'كبوت ورفارف', 'جلدة الكبوت مع الرديتر لتويوتا لاندكروزر 100 2006.

ربلة تسد الفراغ وتمنع الغبار والماء والصوت.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2006
• الكمية: قطعة وحدة

قبل ما تطلب
• نظّف مكانها زين قبل التركيب
• الرقم مأخوذ من كتالوج موديل 2006، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Hood to Radiator Support Seal for Toyota Land Cruiser 100 2006.

A rubber seal that closes the gap and keeps out dust, water and noise.

Part details
• Models: Toyota Land Cruiser 100 2006
• Quantity: One piece

Before you order
• Clean the surface well before fitting
• The number comes from the 2006 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5338160041 53381-60041 5338160041 جلده الكبوت مع الرديتر تويوتا لاندكروزر 100 2006 - اصلي toyota land cruiser 100 2006 hood to radiator support seal (genuine) toyota جلده الكبوت مع الرديتر لتويوتا لاندكروزر 100 2006. hood to radiator support seal for toyota land cruiser 100 2006. تويوتا لاندكروزر toyota land cruiser 2006'),
  ('52119-60990', '5211960990', 'صدام أمامي تويوتا لاندكروزر 200 2010 - أصلي', 'Toyota Land Cruiser 200 2010 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا لاندكروزر 200 2010.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2010
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• الرقم مأخوذ من كتالوج موديل 2010، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Land Cruiser 200 2010.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Land Cruiser 200 2010
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• The number comes from the 2010 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211960990 52119-60990 5211960990 صدام امامي تويوتا لاندكروزر 200 2010 - اصلي toyota land cruiser 200 2010 front bumper cover (genuine) toyota صدام امامي لتويوتا لاندكروزر 200 2010. front bumper cover for toyota land cruiser 200 2010. تويوتا لاندكروزر toyota land cruiser 2010'),
  ('52119-6A910', '521196A910', 'صدام أمامي تويوتا لاندكروزر 200 2010 - أصلي', 'Toyota Land Cruiser 200 2010 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا لاندكروزر 200 2010.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2010
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• الرقم مأخوذ من كتالوج موديل 2010، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Land Cruiser 200 2010.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Land Cruiser 200 2010
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• The number comes from the 2010 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '521196a910 52119-6a910 521196a910 صدام امامي تويوتا لاندكروزر 200 2010 - اصلي toyota land cruiser 200 2010 front bumper cover (genuine) toyota صدام امامي لتويوتا لاندكروزر 200 2010. front bumper cover for toyota land cruiser 200 2010. تويوتا لاندكروزر toyota land cruiser 2010'),
  ('52119-60988', '5211960988', 'صدام أمامي تويوتا لاندكروزر 200 2010 - أصلي', 'Toyota Land Cruiser 200 2010 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا لاندكروزر 200 2010.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2010
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• الرقم مأخوذ من كتالوج موديل 2010، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Land Cruiser 200 2010.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Land Cruiser 200 2010
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• The number comes from the 2010 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211960988 52119-60988 5211960988 صدام امامي تويوتا لاندكروزر 200 2010 - اصلي toyota land cruiser 200 2010 front bumper cover (genuine) toyota صدام امامي لتويوتا لاندكروزر 200 2010. front bumper cover for toyota land cruiser 200 2010. تويوتا لاندكروزر toyota land cruiser 2010'),
  ('53112-60040', '5311260040', 'شبك الصدام السفلي (وسط) تويوتا لاندكروزر 200 2010 - أصلي', 'Toyota Land Cruiser 200 2010 Lower Bumper Grille, Center (Genuine)', 'صدامات وشبوك', 'شبك الصدام السفلي (وسط) لتويوتا لاندكروزر 200 2010.

يدخّل الهواء للرديتر ويعطي مقدمة السيارة شكلها.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2010
• الكمية: شبك واحد

قبل ما تطلب
• شكل الشبك يختلف بين الفئات، فتأكد من الرقم
• تأكد إذا العلامة تجي معه أو تنطلب لحالها
• الرقم مأخوذ من كتالوج موديل 2010، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Lower Bumper Grille, Center for Toyota Land Cruiser 200 2010.

Lets air through to the radiator and gives the front of the car its look.

Part details
• Models: Toyota Land Cruiser 200 2010
• Quantity: One grille

Before you order
• The grille design differs between trims, so check the number
• Check whether the emblem is included or ordered separately
• The number comes from the 2010 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5311260040 53112-60040 5311260040 شبك الصدام السفلي (وسط) تويوتا لاندكروزر 200 2010 - اصلي toyota land cruiser 200 2010 lower bumper grille, center (genuine) toyota شبك الصدام السفلي (وسط) لتويوتا لاندكروزر 200 2010. lower bumper grille, center for toyota land cruiser 200 2010. تويوتا لاندكروزر toyota land cruiser 2010'),
  ('53113-60030', '5311360030', 'شبك الصدام السفلي يسار تويوتا لاندكروزر 200 2010 - أصلي', 'Toyota Land Cruiser 200 2010 Lower Bumper Grille, Left (Genuine)', 'صدامات وشبوك', 'شبك الصدام السفلي يسار لتويوتا لاندكروزر 200 2010.

يدخّل الهواء للرديتر ويعطي مقدمة السيارة شكلها.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2010
• الكمية: شبك واحد

قبل ما تطلب
• شكل الشبك يختلف بين الفئات، فتأكد من الرقم
• تأكد إذا العلامة تجي معه أو تنطلب لحالها
• الرقم مأخوذ من كتالوج موديل 2010، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Lower Bumper Grille, Left for Toyota Land Cruiser 200 2010.

Lets air through to the radiator and gives the front of the car its look.

Part details
• Models: Toyota Land Cruiser 200 2010
• Quantity: One grille

Before you order
• The grille design differs between trims, so check the number
• Check whether the emblem is included or ordered separately
• The number comes from the 2010 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5311360030 53113-60030 5311360030 شبك الصدام السفلي يسار تويوتا لاندكروزر 200 2010 - اصلي toyota land cruiser 200 2010 lower bumper grille, left (genuine) toyota شبك الصدام السفلي يسار لتويوتا لاندكروزر 200 2010. lower bumper grille, left for toyota land cruiser 200 2010. تويوتا لاندكروزر toyota land cruiser 2010'),
  ('52115-60141', '5211560141', 'قاعدة جنب الصدام يمين تويوتا لاندكروزر 200 2010 - أصلي', 'Toyota Land Cruiser 200 2010 Bumper Side Support, Right (Genuine)', 'صدامات وشبوك', 'قاعدة جنب الصدام يمين لتويوتا لاندكروزر 200 2010.

تثبّت الصدام في مكانه وتخلي أطرافه راكبة على الرفرف بدون فراغ.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2010
• الكمية: قطعة وحدة

قبل ما تطلب
• إذا الصدام مرتخي أو طالع من طرفه، غالباً هذي هي المكسورة
• الرقم مأخوذ من كتالوج موديل 2010، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Bumper Side Support, Right for Toyota Land Cruiser 200 2010.

Holds the bumper in place and keeps its edges flush with the fender.

Part details
• Models: Toyota Land Cruiser 200 2010
• Quantity: One piece

Before you order
• If the bumper is loose or sticking out at one end, this is often the broken part
• The number comes from the 2010 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211560141 52115-60141 5211560141 قاعده جنب الصدام يمين تويوتا لاندكروزر 200 2010 - اصلي toyota land cruiser 200 2010 bumper side support, right (genuine) toyota قاعده جنب الصدام يمين لتويوتا لاندكروزر 200 2010. bumper side support, right for toyota land cruiser 200 2010. تويوتا لاندكروزر toyota land cruiser 2010'),
  ('52116-60181', '5211660181', 'قاعدة جنب الصدام يسار تويوتا لاندكروزر 200 2010 - أصلي', 'Toyota Land Cruiser 200 2010 Bumper Side Support, Left (Genuine)', 'صدامات وشبوك', 'قاعدة جنب الصدام يسار لتويوتا لاندكروزر 200 2010.

تثبّت الصدام في مكانه وتخلي أطرافه راكبة على الرفرف بدون فراغ.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2010
• الكمية: قطعة وحدة

قبل ما تطلب
• إذا الصدام مرتخي أو طالع من طرفه، غالباً هذي هي المكسورة
• الرقم مأخوذ من كتالوج موديل 2010، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Bumper Side Support, Left for Toyota Land Cruiser 200 2010.

Holds the bumper in place and keeps its edges flush with the fender.

Part details
• Models: Toyota Land Cruiser 200 2010
• Quantity: One piece

Before you order
• If the bumper is loose or sticking out at one end, this is often the broken part
• The number comes from the 2010 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211660181 52116-60181 5211660181 قاعده جنب الصدام يسار تويوتا لاندكروزر 200 2010 - اصلي toyota land cruiser 200 2010 bumper side support, left (genuine) toyota قاعده جنب الصدام يسار لتويوتا لاندكروزر 200 2010. bumper side support, left for toyota land cruiser 200 2010. تويوتا لاندكروزر toyota land cruiser 2010'),
  ('52119-6B948', '521196B948', 'صدام أمامي تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا لاندكروزر 200 2018.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Land Cruiser 200 2018.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '521196b948 52119-6b948 521196b948 صدام امامي تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 front bumper cover (genuine) toyota صدام امامي لتويوتا لاندكروزر 200 2018. front bumper cover for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('52611-60130', '5261160130', 'فلين الصدام الأمامي تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Front Bumper Energy Absorber (Genuine)', 'صدامات وشبوك', 'فلين الصدام الأمامي لتويوتا لاندكروزر 200 2018.

طبقة بين غلاف الصدام والحديدة تخفف الصدمات الخفيفة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: قطعة وحدة

قبل ما تطلب
• تتغير مع الصدام إذا كانت مكسورة أو مفتتة
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Energy Absorber for Toyota Land Cruiser 200 2018.

A layer between the bumper cover and the beam that softens light impacts.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One piece

Before you order
• Replace it with the bumper if it is broken or crumbling
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5261160130 52611-60130 5261160130 فلين الصدام الامامي تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 front bumper energy absorber (genuine) toyota فلين الصدام الامامي لتويوتا لاندكروزر 200 2018. front bumper energy absorber for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('52611-60140', '5261160140', 'فلين الصدام الأمامي تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Front Bumper Energy Absorber (Genuine)', 'صدامات وشبوك', 'فلين الصدام الأمامي لتويوتا لاندكروزر 200 2018.

طبقة بين غلاف الصدام والحديدة تخفف الصدمات الخفيفة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: قطعة وحدة

قبل ما تطلب
• تتغير مع الصدام إذا كانت مكسورة أو مفتتة
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Energy Absorber for Toyota Land Cruiser 200 2018.

A layer between the bumper cover and the beam that softens light impacts.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One piece

Before you order
• Replace it with the bumper if it is broken or crumbling
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5261160140 52611-60140 5261160140 فلين الصدام الامامي تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 front bumper energy absorber (genuine) toyota فلين الصدام الامامي لتويوتا لاندكروزر 200 2018. front bumper energy absorber for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('52115-60250', '5211560250', 'قاعدة جنب الصدام يمين تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Bumper Side Support, Right (Genuine)', 'صدامات وشبوك', 'قاعدة جنب الصدام يمين لتويوتا لاندكروزر 200 2018.

تثبّت الصدام في مكانه وتخلي أطرافه راكبة على الرفرف بدون فراغ.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: قطعة وحدة

قبل ما تطلب
• إذا الصدام مرتخي أو طالع من طرفه، غالباً هذي هي المكسورة
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Bumper Side Support, Right for Toyota Land Cruiser 200 2018.

Holds the bumper in place and keeps its edges flush with the fender.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One piece

Before you order
• If the bumper is loose or sticking out at one end, this is often the broken part
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211560250 52115-60250 5211560250 قاعده جنب الصدام يمين تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 bumper side support, right (genuine) toyota قاعده جنب الصدام يمين لتويوتا لاندكروزر 200 2018. bumper side support, right for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('53103-60010', '5310360010', 'شبك الصدام السفلي يمين تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Lower Bumper Grille, Right (Genuine)', 'صدامات وشبوك', 'شبك الصدام السفلي يمين لتويوتا لاندكروزر 200 2018.

يدخّل الهواء للرديتر ويعطي مقدمة السيارة شكلها.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: شبك واحد

قبل ما تطلب
• شكل الشبك يختلف بين الفئات، فتأكد من الرقم
• تأكد إذا العلامة تجي معه أو تنطلب لحالها
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Lower Bumper Grille, Right for Toyota Land Cruiser 200 2018.

Lets air through to the radiator and gives the front of the car its look.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One grille

Before you order
• The grille design differs between trims, so check the number
• Check whether the emblem is included or ordered separately
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5310360010 53103-60010 5310360010 شبك الصدام السفلي يمين تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 lower bumper grille, right (genuine) toyota شبك الصدام السفلي يمين لتويوتا لاندكروزر 200 2018. lower bumper grille, right for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('53104-60010', '5310460010', 'شبك الصدام السفلي يسار تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Lower Bumper Grille, Left (Genuine)', 'صدامات وشبوك', 'شبك الصدام السفلي يسار لتويوتا لاندكروزر 200 2018.

يدخّل الهواء للرديتر ويعطي مقدمة السيارة شكلها.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: شبك واحد

قبل ما تطلب
• شكل الشبك يختلف بين الفئات، فتأكد من الرقم
• تأكد إذا العلامة تجي معه أو تنطلب لحالها
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Lower Bumper Grille, Left for Toyota Land Cruiser 200 2018.

Lets air through to the radiator and gives the front of the car its look.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One grille

Before you order
• The grille design differs between trims, so check the number
• Check whether the emblem is included or ordered separately
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5310460010 53104-60010 5310460010 شبك الصدام السفلي يسار تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 lower bumper grille, left (genuine) toyota شبك الصدام السفلي يسار لتويوتا لاندكروزر 200 2018. lower bumper grille, left for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('81130-60D32', '8113060D32', 'وحدة الشمعة يمين تويوتا لاندكروزر 200 2010 - أصلي', 'Toyota Land Cruiser 200 2010 Headlight Unit, Right (Genuine)', 'شمعات واسطبات', 'وحدة الشمعة يمين لتويوتا لاندكروزر 200 2010.

وحدة الشمعة الأمامية: العدسة والعاكس.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2010
• الكمية: وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك لأن الأرقام تختلف
• اللمبات تنطلب لحالها إذا ما جت معها
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2010، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Unit, Right for Toyota Land Cruiser 200 2010.

The headlight unit: lens and reflector.

Part details
• Models: Toyota Land Cruiser 200 2010
• Quantity: One unit, for one side

Before you order
• Check your headlight type: the numbers differ
• Bulbs may need to be ordered separately
• Have the beam aimed after fitting
• The number comes from the 2010 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8113060d32 81130-60d32 8113060d32 وحده الشمعه يمين تويوتا لاندكروزر 200 2010 - اصلي toyota land cruiser 200 2010 headlight unit, right (genuine) toyota وحده الشمعه يمين لتويوتا لاندكروزر 200 2010. headlight unit, right for toyota land cruiser 200 2010. تويوتا لاندكروزر toyota land cruiser 2010'),
  ('81130-60D33', '8113060D33', 'وحدة الشمعة يمين تويوتا لاندكروزر 200 2010 - أصلي', 'Toyota Land Cruiser 200 2010 Headlight Unit, Right (Genuine)', 'شمعات واسطبات', 'وحدة الشمعة يمين لتويوتا لاندكروزر 200 2010.

وحدة الشمعة الأمامية: العدسة والعاكس.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2010
• الكمية: وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك لأن الأرقام تختلف
• اللمبات تنطلب لحالها إذا ما جت معها
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2010، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Unit, Right for Toyota Land Cruiser 200 2010.

The headlight unit: lens and reflector.

Part details
• Models: Toyota Land Cruiser 200 2010
• Quantity: One unit, for one side

Before you order
• Check your headlight type: the numbers differ
• Bulbs may need to be ordered separately
• Have the beam aimed after fitting
• The number comes from the 2010 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8113060d33 81130-60d33 8113060d33 وحده الشمعه يمين تويوتا لاندكروزر 200 2010 - اصلي toyota land cruiser 200 2010 headlight unit, right (genuine) toyota وحده الشمعه يمين لتويوتا لاندكروزر 200 2010. headlight unit, right for toyota land cruiser 200 2010. تويوتا لاندكروزر toyota land cruiser 2010'),
  ('81170-60D02', '8117060D02', 'وحدة الشمعة يسار تويوتا لاندكروزر 200 2010 - أصلي', 'Toyota Land Cruiser 200 2010 Headlight Unit, Left (Genuine)', 'شمعات واسطبات', 'وحدة الشمعة يسار لتويوتا لاندكروزر 200 2010.

وحدة الشمعة الأمامية: العدسة والعاكس.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2010
• الكمية: وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك لأن الأرقام تختلف
• اللمبات تنطلب لحالها إذا ما جت معها
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2010، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Unit, Left for Toyota Land Cruiser 200 2010.

The headlight unit: lens and reflector.

Part details
• Models: Toyota Land Cruiser 200 2010
• Quantity: One unit, for one side

Before you order
• Check your headlight type: the numbers differ
• Bulbs may need to be ordered separately
• Have the beam aimed after fitting
• The number comes from the 2010 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8117060d02 81170-60d02 8117060d02 وحده الشمعه يسار تويوتا لاندكروزر 200 2010 - اصلي toyota land cruiser 200 2010 headlight unit, left (genuine) toyota وحده الشمعه يسار لتويوتا لاندكروزر 200 2010. headlight unit, left for toyota land cruiser 200 2010. تويوتا لاندكروزر toyota land cruiser 2010'),
  ('81170-60D03', '8117060D03', 'وحدة الشمعة يسار تويوتا لاندكروزر 200 2010 - أصلي', 'Toyota Land Cruiser 200 2010 Headlight Unit, Left (Genuine)', 'شمعات واسطبات', 'وحدة الشمعة يسار لتويوتا لاندكروزر 200 2010.

وحدة الشمعة الأمامية: العدسة والعاكس.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2010
• الكمية: وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك لأن الأرقام تختلف
• اللمبات تنطلب لحالها إذا ما جت معها
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2010، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Unit, Left for Toyota Land Cruiser 200 2010.

The headlight unit: lens and reflector.

Part details
• Models: Toyota Land Cruiser 200 2010
• Quantity: One unit, for one side

Before you order
• Check your headlight type: the numbers differ
• Bulbs may need to be ordered separately
• Have the beam aimed after fitting
• The number comes from the 2010 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8117060d03 81170-60d03 8117060d03 وحده الشمعه يسار تويوتا لاندكروزر 200 2010 - اصلي toyota land cruiser 200 2010 headlight unit, left (genuine) toyota وحده الشمعه يسار لتويوتا لاندكروزر 200 2010. headlight unit, left for toyota land cruiser 200 2010. تويوتا لاندكروزر toyota land cruiser 2010'),
  ('81140-60K62', '8114060K62', 'وحدة الشمعة يمين تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Headlight Unit, Right (Genuine)', 'شمعات واسطبات', 'وحدة الشمعة يمين لتويوتا لاندكروزر 200 2018.

وحدة الشمعة الأمامية: العدسة والعاكس.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك لأن الأرقام تختلف
• اللمبات تنطلب لحالها إذا ما جت معها
• اضبط اتجاه النور بعد التركيب
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight Unit, Right for Toyota Land Cruiser 200 2018.

The headlight unit: lens and reflector.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One unit, for one side

Before you order
• Check your headlight type: the numbers differ
• Bulbs may need to be ordered separately
• Have the beam aimed after fitting
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8114060k62 81140-60k62 8114060k62 وحده الشمعه يمين تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 headlight unit, right (genuine) toyota وحده الشمعه يمين لتويوتا لاندكروزر 200 2018. headlight unit, right for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('53801-60D50', '5380160D50', 'رفرف أمامي يمين تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Front Fender, Right (Genuine)', 'كبوت ورفارف', 'رفرف أمامي يمين لتويوتا لاندكروزر 200 2018.

الصاجة اللي فوق العجلة الأمامية، بين الصدام والباب.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: رفرف واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحة الإشارة إذا كانت موجودة في رفرفك
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender, Right for Toyota Land Cruiser 200 2018.

The body panel over the front wheel, between the bumper and the door.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One fender

Before you order
• Needs painting in your car’s colour before fitting
• Check for a side-marker opening if yours has one
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5380160d50 53801-60d50 5380160d50 رفرف امامي يمين تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 front fender, right (genuine) toyota رفرف امامي يمين لتويوتا لاندكروزر 200 2018. front fender, right for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('53875-60160', '5387560160', 'بطانة رفرف أمامي يمين تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Front Fender Liner, Right (Genuine)', 'كبوت ورفارف', 'بطانة رفرف أمامي يمين لتويوتا لاندكروزر 200 2018.

تحمي الرفرف وحوض المكينة من الطين والحصى اللي ترميه العجلة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: قطعة وحدة

قبل ما تطلب
• افحص الكبسات (الأزارير) وغيّر المكسور منها مع التركيب
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender Liner, Right for Toyota Land Cruiser 200 2018.

Protects the fender and engine bay from mud and stones thrown up by the wheel.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One piece

Before you order
• Check the clips and replace broken ones when fitting
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5387560160 53875-60160 5387560160 بطانه رفرف امامي يمين تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 front fender liner, right (genuine) toyota بطانه رفرف امامي يمين لتويوتا لاندكروزر 200 2018. front fender liner, right for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('53876-60130', '5387660130', 'بطانة رفرف أمامي يسار تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Front Fender Liner, Left (Genuine)', 'كبوت ورفارف', 'بطانة رفرف أمامي يسار لتويوتا لاندكروزر 200 2018.

تحمي الرفرف وحوض المكينة من الطين والحصى اللي ترميه العجلة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: قطعة وحدة

قبل ما تطلب
• افحص الكبسات (الأزارير) وغيّر المكسور منها مع التركيب
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender Liner, Left for Toyota Land Cruiser 200 2018.

Protects the fender and engine bay from mud and stones thrown up by the wheel.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One piece

Before you order
• Check the clips and replace broken ones when fitting
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5387660130 53876-60130 5387660130 بطانه رفرف امامي يسار تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 front fender liner, left (genuine) toyota بطانه رفرف امامي يسار لتويوتا لاندكروزر 200 2018. front fender liner, left for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('53828-60040', '5382860040', 'حماية جنب الرفرف يسار تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Fender Side Protector, Left (Genuine)', 'كبوت ورفارف', 'حماية جنب الرفرف يسار لتويوتا لاندكروزر 200 2018.

تحمي الرفرف وحوض المكينة من الطين والحصى اللي ترميه العجلة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: قطعة وحدة

قبل ما تطلب
• افحص الكبسات (الأزارير) وغيّر المكسور منها مع التركيب
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Fender Side Protector, Left for Toyota Land Cruiser 200 2018.

Protects the fender and engine bay from mud and stones thrown up by the wheel.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One piece

Before you order
• Check the clips and replace broken ones when fitting
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5382860040 53828-60040 5382860040 حمايه جنب الرفرف يسار تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 fender side protector, left (genuine) toyota حمايه جنب الرفرف يسار لتويوتا لاندكروزر 200 2018. fender side protector, left for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('81551-60B90', '8155160B90', 'اسطب خلفي يمين تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Tail Light, Right (Genuine)', 'شمعات واسطبات', 'اسطب خلفي يمين لتويوتا لاندكروزر 200 2018.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Tail Light, Right for Toyota Land Cruiser 200 2018.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8155160b90 81551-60b90 8155160b90 اسطب خلفي يمين تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 tail light, right (genuine) toyota اسطب خلفي يمين لتويوتا لاندكروزر 200 2018. tail light, right for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('81561-60B90', '8156160B90', 'اسطب خلفي يسار تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Tail Light, Left (Genuine)', 'شمعات واسطبات', 'اسطب خلفي يسار لتويوتا لاندكروزر 200 2018.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Tail Light, Left for Toyota Land Cruiser 200 2018.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8156160b90 81561-60b90 8156160b90 اسطب خلفي يسار تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 tail light, left (genuine) toyota اسطب خلفي يسار لتويوتا لاندكروزر 200 2018. tail light, left for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('81581-60391', '8158160391', 'اسطب باب الشنطة يمين تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Tail Light on Trunk Door, Right (Genuine)', 'شمعات واسطبات', 'اسطب باب الشنطة يمين لتويوتا لاندكروزر 200 2018.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Tail Light on Trunk Door, Right for Toyota Land Cruiser 200 2018.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8158160391 81581-60391 8158160391 اسطب باب الشنطه يمين تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 tail light on trunk door, right (genuine) toyota اسطب باب الشنطه يمين لتويوتا لاندكروزر 200 2018. tail light on trunk door, right for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('81591-60391', '8159160391', 'اسطب باب الشنطة يسار تويوتا لاندكروزر 200 2018 - أصلي', 'Toyota Land Cruiser 200 2018 Tail Light on Trunk Door, Left (Genuine)', 'شمعات واسطبات', 'اسطب باب الشنطة يسار لتويوتا لاندكروزر 200 2018.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2018
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• الرقم مأخوذ من كتالوج موديل 2018، وممكن يركب على سنوات ثانية من نفس الجيل. تأكد برقم الهيكل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Tail Light on Trunk Door, Left for Toyota Land Cruiser 200 2018.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Land Cruiser 200 2018
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• The number comes from the 2018 catalogue and may fit other years of the same generation. Confirm by VIN
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8159160391 81591-60391 8159160391 اسطب باب الشنطه يسار تويوتا لاندكروزر 200 2018 - اصلي toyota land cruiser 200 2018 tail light on trunk door, left (genuine) toyota اسطب باب الشنطه يسار لتويوتا لاندكروزر 200 2018. tail light on trunk door, left for toyota land cruiser 200 2018. تويوتا لاندكروزر toyota land cruiser 2018'),
  ('04465-60120', '0446560120', 'فحمات فرامل أمامية تويوتا لاندكروزر 100 1998 إلى 1999 - أصلي', 'Toyota Land Cruiser 100 1998-1999 Front Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل أمامية لتويوتا لاندكروزر 100 1998 إلى 1999.

تضغط على الهوب الأمامي وتوقف السيارة. إذا خلصت، مسافة الوقوف تطول والهوب يتلف.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 1998 إلى 1999
• الكمية: طقم للعجلتين الأماميتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن وقت الفرملة
• افحص الهوبات معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Toyota Land Cruiser 100 1998-1999.

Press on the front brake discs to stop the car. Worn pads mean longer stopping distances and damaged discs.

Part details
• Models: Toyota Land Cruiser 100 1998-1999
• Quantity: One set for both front wheels

Before you order
• Replace them if you hear squealing or metal grinding when braking
• Check the discs too
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446560120 04465-60120 0446560120 فحمات فرامل اماميه تويوتا لاندكروزر 100 1998 الي 1999 - اصلي toyota land cruiser 100 1998-1999 front brake pads (genuine) toyota فحمات فرامل اماميه لتويوتا لاندكروزر 100 1998 الي 1999. front brake pads for toyota land cruiser 100 1998-1999. 1998 1999 تويوتا لاندكروزر toyota land cruiser 1998 1999'),
  ('04465-60150', '0446560150', 'فحمات فرامل أمامية تويوتا لاندكروزر 100 1998 إلى 2000 - أصلي', 'Toyota Land Cruiser 100 1998-2000 Front Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل أمامية لتويوتا لاندكروزر 100 1998 إلى 2000.

تضغط على الهوب الأمامي وتوقف السيارة. إذا خلصت، مسافة الوقوف تطول والهوب يتلف.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 1998 إلى 2000
• الكمية: طقم للعجلتين الأماميتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن وقت الفرملة
• افحص الهوبات معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Toyota Land Cruiser 100 1998-2000.

Press on the front brake discs to stop the car. Worn pads mean longer stopping distances and damaged discs.

Part details
• Models: Toyota Land Cruiser 100 1998-2000
• Quantity: One set for both front wheels

Before you order
• Replace them if you hear squealing or metal grinding when braking
• Check the discs too
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446560150 04465-60150 0446560150 فحمات فرامل اماميه تويوتا لاندكروزر 100 1998 الي 2000 - اصلي toyota land cruiser 100 1998-2000 front brake pads (genuine) toyota فحمات فرامل اماميه لتويوتا لاندكروزر 100 1998 الي 2000. front brake pads for toyota land cruiser 100 1998-2000. 1998 1999 2000 تويوتا لاندكروزر toyota land cruiser 1998 1999 2000'),
  ('04465-60151', '0446560151', 'فحمات فرامل أمامية تويوتا لاندكروزر 100 1999 إلى 2002 - أصلي', 'Toyota Land Cruiser 100 1999-2002 Front Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل أمامية لتويوتا لاندكروزر 100 1999 إلى 2002.

تضغط على الهوب الأمامي وتوقف السيارة. إذا خلصت، مسافة الوقوف تطول والهوب يتلف.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 1999 إلى 2002
• الكمية: طقم للعجلتين الأماميتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن وقت الفرملة
• افحص الهوبات معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Toyota Land Cruiser 100 1999-2002.

Press on the front brake discs to stop the car. Worn pads mean longer stopping distances and damaged discs.

Part details
• Models: Toyota Land Cruiser 100 1999-2002
• Quantity: One set for both front wheels

Before you order
• Replace them if you hear squealing or metal grinding when braking
• Check the discs too
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446560151 04465-60151 0446560151 فحمات فرامل اماميه تويوتا لاندكروزر 100 1999 الي 2002 - اصلي toyota land cruiser 100 1999-2002 front brake pads (genuine) toyota فحمات فرامل اماميه لتويوتا لاندكروزر 100 1999 الي 2002. front brake pads for toyota land cruiser 100 1999-2002. 1999 2000 2001 2002 تويوتا لاندكروزر toyota land cruiser 1999 2000 2001 2002'),
  ('04465-60190', '0446560190', 'فحمات فرامل أمامية تويوتا لاندكروزر 100 2001 إلى 2003 - أصلي', 'Toyota Land Cruiser 100 2001-2003 Front Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل أمامية لتويوتا لاندكروزر 100 2001 إلى 2003.

تضغط على الهوب الأمامي وتوقف السيارة. إذا خلصت، مسافة الوقوف تطول والهوب يتلف.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2001 إلى 2003
• الكمية: طقم للعجلتين الأماميتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن وقت الفرملة
• افحص الهوبات معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Toyota Land Cruiser 100 2001-2003.

Press on the front brake discs to stop the car. Worn pads mean longer stopping distances and damaged discs.

Part details
• Models: Toyota Land Cruiser 100 2001-2003
• Quantity: One set for both front wheels

Before you order
• Replace them if you hear squealing or metal grinding when braking
• Check the discs too
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446560190 04465-60190 0446560190 فحمات فرامل اماميه تويوتا لاندكروزر 100 2001 الي 2003 - اصلي toyota land cruiser 100 2001-2003 front brake pads (genuine) toyota فحمات فرامل اماميه لتويوتا لاندكروزر 100 2001 الي 2003. front brake pads for toyota land cruiser 100 2001-2003. 2001 2002 2003 تويوتا لاندكروزر toyota land cruiser 2001 2002 2003'),
  ('04465-60230', '0446560230', 'فحمات فرامل أمامية تويوتا لاندكروزر 100 2001 إلى 2007 - أصلي', 'Toyota Land Cruiser 100 2001-2007 Front Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل أمامية لتويوتا لاندكروزر 100 2001 إلى 2007.

تضغط على الهوب الأمامي وتوقف السيارة. إذا خلصت، مسافة الوقوف تطول والهوب يتلف.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 2001 إلى 2007
• الكمية: طقم للعجلتين الأماميتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن وقت الفرملة
• افحص الهوبات معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Toyota Land Cruiser 100 2001-2007.

Press on the front brake discs to stop the car. Worn pads mean longer stopping distances and damaged discs.

Part details
• Models: Toyota Land Cruiser 100 2001-2007
• Quantity: One set for both front wheels

Before you order
• Replace them if you hear squealing or metal grinding when braking
• Check the discs too
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446560230 04465-60230 0446560230 فحمات فرامل اماميه تويوتا لاندكروزر 100 2001 الي 2007 - اصلي toyota land cruiser 100 2001-2007 front brake pads (genuine) toyota فحمات فرامل اماميه لتويوتا لاندكروزر 100 2001 الي 2007. front brake pads for toyota land cruiser 100 2001-2007. 2001 2002 2003 2004 2005 2006 2007 تويوتا لاندكروزر toyota land cruiser 2001 2002 2003 2004 2005 2006 2007'),
  ('04466-60070', '0446660070', 'فحمات فرامل خلفية تويوتا لاندكروزر 100 1998 إلى 2007 - أصلي', 'Toyota Land Cruiser 100 1998-2007 Rear Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل خلفية لتويوتا لاندكروزر 100 1998 إلى 2007.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 1998 إلى 2007
• الكمية: طقم للعجلتين الخلفيتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن من ورا
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Toyota Land Cruiser 100 1998-2007.

Press on the rear brake discs and help the car stop steadily.

Part details
• Models: Toyota Land Cruiser 100 1998-2007
• Quantity: One set for both rear wheels

Before you order
• Replace them if you hear squealing or metal grinding from the rear
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446660070 04466-60070 0446660070 فحمات فرامل خلفيه تويوتا لاندكروزر 100 1998 الي 2007 - اصلي toyota land cruiser 100 1998-2007 rear brake pads (genuine) toyota فحمات فرامل خلفيه لتويوتا لاندكروزر 100 1998 الي 2007. rear brake pads for toyota land cruiser 100 1998-2007. 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007 تويوتا لاندكروزر toyota land cruiser 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007'),
  ('04465-60280', '0446560280', 'فحمات فرامل أمامية تويوتا لاندكروزر 200 2008 إلى 2020 - أصلي', 'Toyota Land Cruiser 200 2008-2020 Front Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل أمامية لتويوتا لاندكروزر 200 2008 إلى 2020.

تضغط على الهوب الأمامي وتوقف السيارة. إذا خلصت، مسافة الوقوف تطول والهوب يتلف.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2008 إلى 2020
• الكمية: طقم للعجلتين الأماميتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن وقت الفرملة
• افحص الهوبات معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Toyota Land Cruiser 200 2008-2020.

Press on the front brake discs to stop the car. Worn pads mean longer stopping distances and damaged discs.

Part details
• Models: Toyota Land Cruiser 200 2008-2020
• Quantity: One set for both front wheels

Before you order
• Replace them if you hear squealing or metal grinding when braking
• Check the discs too
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446560280 04465-60280 0446560280 فحمات فرامل اماميه تويوتا لاندكروزر 200 2008 الي 2020 - اصلي toyota land cruiser 200 2008-2020 front brake pads (genuine) toyota فحمات فرامل اماميه لتويوتا لاندكروزر 200 2008 الي 2020. front brake pads for toyota land cruiser 200 2008-2020. 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 تويوتا لاندكروزر toyota land cruiser 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020'),
  ('04465-60281', '0446560281', 'فحمات فرامل أمامية تويوتا لاندكروزر 200 2019 إلى 2021 - أصلي', 'Toyota Land Cruiser 200 2019-2021 Front Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل أمامية لتويوتا لاندكروزر 200 2019 إلى 2021.

تضغط على الهوب الأمامي وتوقف السيارة. إذا خلصت، مسافة الوقوف تطول والهوب يتلف.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2019 إلى 2021
• الكمية: طقم للعجلتين الأماميتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن وقت الفرملة
• افحص الهوبات معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Toyota Land Cruiser 200 2019-2021.

Press on the front brake discs to stop the car. Worn pads mean longer stopping distances and damaged discs.

Part details
• Models: Toyota Land Cruiser 200 2019-2021
• Quantity: One set for both front wheels

Before you order
• Replace them if you hear squealing or metal grinding when braking
• Check the discs too
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446560281 04465-60281 0446560281 فحمات فرامل اماميه تويوتا لاندكروزر 200 2019 الي 2021 - اصلي toyota land cruiser 200 2019-2021 front brake pads (genuine) toyota فحمات فرامل اماميه لتويوتا لاندكروزر 200 2019 الي 2021. front brake pads for toyota land cruiser 200 2019-2021. 2019 2020 2021 تويوتا لاندكروزر toyota land cruiser 2019 2020 2021'),
  ('04466-60120', '0446660120', 'فحمات فرامل خلفية تويوتا لاندكروزر 200 2008 إلى 2013 - أصلي', 'Toyota Land Cruiser 200 2008-2013 Rear Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل خلفية لتويوتا لاندكروزر 200 2008 إلى 2013.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2008 إلى 2013
• الكمية: طقم للعجلتين الخلفيتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن من ورا
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Toyota Land Cruiser 200 2008-2013.

Press on the rear brake discs and help the car stop steadily.

Part details
• Models: Toyota Land Cruiser 200 2008-2013
• Quantity: One set for both rear wheels

Before you order
• Replace them if you hear squealing or metal grinding from the rear
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446660120 04466-60120 0446660120 فحمات فرامل خلفيه تويوتا لاندكروزر 200 2008 الي 2013 - اصلي toyota land cruiser 200 2008-2013 rear brake pads (genuine) toyota فحمات فرامل خلفيه لتويوتا لاندكروزر 200 2008 الي 2013. rear brake pads for toyota land cruiser 200 2008-2013. 2008 2009 2010 2011 2012 2013 تويوتا لاندكروزر toyota land cruiser 2008 2009 2010 2011 2012 2013'),
  ('04466-60160', '0446660160', 'فحمات فرامل خلفية تويوتا لاندكروزر 200 2012 إلى 2020 - أصلي', 'Toyota Land Cruiser 200 2012-2020 Rear Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل خلفية لتويوتا لاندكروزر 200 2012 إلى 2020.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2012 إلى 2020
• الكمية: طقم للعجلتين الخلفيتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن من ورا
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Toyota Land Cruiser 200 2012-2020.

Press on the rear brake discs and help the car stop steadily.

Part details
• Models: Toyota Land Cruiser 200 2012-2020
• Quantity: One set for both rear wheels

Before you order
• Replace them if you hear squealing or metal grinding from the rear
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446660160 04466-60160 0446660160 فحمات فرامل خلفيه تويوتا لاندكروزر 200 2012 الي 2020 - اصلي toyota land cruiser 200 2012-2020 rear brake pads (genuine) toyota فحمات فرامل خلفيه لتويوتا لاندكروزر 200 2012 الي 2020. rear brake pads for toyota land cruiser 200 2012-2020. 2012 2013 2014 2015 2016 2017 2018 2019 2020 تويوتا لاندكروزر toyota land cruiser 2012 2013 2014 2015 2016 2017 2018 2019 2020'),
  ('04466-60161', '0446660161', 'فحمات فرامل خلفية تويوتا لاندكروزر 200 2019 إلى 2021 - أصلي', 'Toyota Land Cruiser 200 2019-2021 Rear Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل خلفية لتويوتا لاندكروزر 200 2019 إلى 2021.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2019 إلى 2021
• الكمية: طقم للعجلتين الخلفيتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن من ورا
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Toyota Land Cruiser 200 2019-2021.

Press on the rear brake discs and help the car stop steadily.

Part details
• Models: Toyota Land Cruiser 200 2019-2021
• Quantity: One set for both rear wheels

Before you order
• Replace them if you hear squealing or metal grinding from the rear
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446660161 04466-60161 0446660161 فحمات فرامل خلفيه تويوتا لاندكروزر 200 2019 الي 2021 - اصلي toyota land cruiser 200 2019-2021 rear brake pads (genuine) toyota فحمات فرامل خلفيه لتويوتا لاندكروزر 200 2019 الي 2021. rear brake pads for toyota land cruiser 200 2019-2021. 2019 2020 2021 تويوتا لاندكروزر toyota land cruiser 2019 2020 2021'),
  ('17801-50040', '1780150040', 'فلتر هواء المكينة تويوتا لاندكروزر 100 1998 إلى 2007 - أصلي', 'Toyota Land Cruiser 100 1998-2007 Engine Air Filter (Genuine)', 'فلاتر', 'فلتر هواء المكينة لتويوتا لاندكروزر 100 1998 إلى 2007.

يمنع الغبار والرمل من دخول المكينة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 1998 إلى 2007
• الكمية: فلتر واحد

قبل ما تطلب
• غيّره إذا صار غامق، أو بعد موجات الغبار
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Toyota Land Cruiser 100 1998-2007.

Keeps dust and sand out of the engine.

Part details
• Models: Toyota Land Cruiser 100 1998-2007
• Quantity: One filter

Before you order
• Replace it when it looks dark, or after dust storms
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '1780150040 17801-50040 1780150040 فلتر هواء المكينه تويوتا لاندكروزر 100 1998 الي 2007 - اصلي toyota land cruiser 100 1998-2007 engine air filter (genuine) toyota فلتر هواء المكينه لتويوتا لاندكروزر 100 1998 الي 2007. engine air filter for toyota land cruiser 100 1998-2007. 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007 تويوتا لاندكروزر toyota land cruiser 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007'),
  ('17801-38030', '1780138030', 'فلتر هواء المكينة تويوتا لاندكروزر 200 2008 إلى 2021 - أصلي', 'Toyota Land Cruiser 200 2008-2021 Engine Air Filter (Genuine)', 'فلاتر', 'فلتر هواء المكينة لتويوتا لاندكروزر 200 2008 إلى 2021.

يمنع الغبار والرمل من دخول المكينة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2008 إلى 2021
• الكمية: فلتر واحد

قبل ما تطلب
• غيّره إذا صار غامق، أو بعد موجات الغبار
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Toyota Land Cruiser 200 2008-2021.

Keeps dust and sand out of the engine.

Part details
• Models: Toyota Land Cruiser 200 2008-2021
• Quantity: One filter

Before you order
• Replace it when it looks dark, or after dust storms
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '1780138030 17801-38030 1780138030 فلتر هواء المكينه تويوتا لاندكروزر 200 2008 الي 2021 - اصلي toyota land cruiser 200 2008-2021 engine air filter (genuine) toyota فلتر هواء المكينه لتويوتا لاندكروزر 200 2008 الي 2021. engine air filter for toyota land cruiser 200 2008-2021. 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021 تويوتا لاندكروزر toyota land cruiser 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021'),
  ('90915-20002', '9091520002', 'فلتر زيت تويوتا لاندكروزر 100 1998 إلى 2000 - أصلي', 'Toyota Land Cruiser 100 1998-2000 Oil Filter (Genuine)', 'فلاتر', 'فلتر زيت لتويوتا لاندكروزر 100 1998 إلى 2000.

يصفّي زيت المكينة من الشوائب.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 100 1998 إلى 2000
• الكمية: فلتر واحد

قبل ما تطلب
• رقم بديل لنفس القطعة: 90915-YZZD3
• يتغير مع كل تغيير زيت
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oil Filter for Toyota Land Cruiser 100 1998-2000.

Filters dirt out of the engine oil.

Part details
• Models: Toyota Land Cruiser 100 1998-2000
• Quantity: One filter

Before you order
• Alternative number for the same part: 90915-YZZD3
• Replace it with every oil change
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '9091520002 90915-20002 9091520002 فلتر زيت تويوتا لاندكروزر 100 1998 الي 2000 - اصلي toyota land cruiser 100 1998-2000 oil filter (genuine) toyota فلتر زيت لتويوتا لاندكروزر 100 1998 الي 2000. oil filter for toyota land cruiser 100 1998-2000. 1998 1999 2000 تويوتا لاندكروزر toyota land cruiser 1998 1999 2000'),
  ('04152-38020', '0415238020', 'فلتر زيت تويوتا لاندكروزر 200 2008 إلى 2021 (محرك 5.7) - أصلي', 'Toyota Land Cruiser 200 2008-2021 Oil Filter (5.7L) (Genuine)', 'فلاتر', 'فلتر زيت لتويوتا لاندكروزر 200 2008 إلى 2021 (محرك 5.7).

يصفّي زيت المكينة من الشوائب.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2008 إلى 2021
• الكمية: فلتر واحد

قبل ما تطلب
• رقم بديل لنفس القطعة: 04152-YZZA4
• يتغير مع كل تغيير زيت
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oil Filter for Toyota Land Cruiser 200 2008-2021 (5.7L).

Filters dirt out of the engine oil.

Part details
• Models: Toyota Land Cruiser 200 2008-2021
• Quantity: One filter

Before you order
• Alternative number for the same part: 04152-YZZA4
• Replace it with every oil change
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0415238020 04152-38020 0415238020 فلتر زيت تويوتا لاندكروزر 200 2008 الي 2021 (محرك 5.7) - اصلي toyota land cruiser 200 2008-2021 oil filter (5.7l) (genuine) toyota فلتر زيت لتويوتا لاندكروزر 200 2008 الي 2021 (محرك 5.7). oil filter for toyota land cruiser 200 2008-2021 (5.7l). 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021 تويوتا لاندكروزر toyota land cruiser 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021'),
  ('87139-50100', '8713950100', 'فلتر مكيف تويوتا لاندكروزر - أصلي', 'Toyota Land Cruiser Cabin Air Filter (Genuine)', 'فلاتر', 'فلتر مكيف لتويوتا لاندكروزر.

ينقّي هواء المكيف من الغبار قبل ما يوصلك.

تفاصيل القطعة
• الموديلات: تأكد من السنة برقم الهيكل
• الكمية: فلتر واحد

قبل ما تطلب
• غيّره إذا ضعف هواء المكيف أو طلعت ريحة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Cabin Air Filter for Toyota Land Cruiser.

Cleans the air before it reaches you through the A/C.

Part details
• Models: confirm the year by VIN
• Quantity: One filter

Before you order
• Replace it if airflow weakens or there is a smell
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8713950100 87139-50100 8713950100 فلتر مكيف تويوتا لاندكروزر - اصلي toyota land cruiser cabin air filter (genuine) toyota فلتر مكيف لتويوتا لاندكروزر. cabin air filter for toyota land cruiser.'),
  ('90919-01191', '9091901191', 'بوجي تويوتا لاندكروزر 200 2008 إلى 2021 (محرك 5.7) - أصلي', 'Toyota Land Cruiser 200 2008-2021 Spark Plug (5.7L) (Genuine)', 'كهرباء وإشعال', 'بوجي لتويوتا لاندكروزر 200 2008 إلى 2021 (محرك 5.7).

يعطي الشرارة اللي تحرق خليط الوقود والهواء.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 200 2008 إلى 2021
• الكمية: بوجي واحد

قبل ما تطلب
• يفضّل تغيّر الطقم كامل مع بعض
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Spark Plug for Toyota Land Cruiser 200 2008-2021 (5.7L).

Makes the spark that ignites the fuel and air mixture.

Part details
• Models: Toyota Land Cruiser 200 2008-2021
• Quantity: One plug

Before you order
• Best replaced as a full set
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '9091901191 90919-01191 9091901191 بوجي تويوتا لاندكروزر 200 2008 الي 2021 (محرك 5.7) - اصلي toyota land cruiser 200 2008-2021 spark plug (5.7l) (genuine) toyota بوجي لتويوتا لاندكروزر 200 2008 الي 2021 (محرك 5.7). spark plug for toyota land cruiser 200 2008-2021 (5.7l). 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021 تويوتا لاندكروزر toyota land cruiser 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021'),
  ('90915-10010', '9091510010', 'فلتر زيت تويوتا لاندكروزر 300 2022 إلى 2027 - أصلي', 'Toyota Land Cruiser 300 2022-2027 Oil Filter (Genuine)', 'فلاتر', 'فلتر زيت لتويوتا لاندكروزر 300 2022 إلى 2027.

يصفّي زيت المكينة من الشوائب.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 300 2022 إلى 2027
• الكمية: فلتر واحد

قبل ما تطلب
• يتغير مع كل تغيير زيت
• تأكد من نوع المكينة (بنزين أو ديزل)
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oil Filter for Toyota Land Cruiser 300 2022-2027.

Filters dirt out of the engine oil.

Part details
• Models: Toyota Land Cruiser 300 2022-2027
• Quantity: One filter

Before you order
• Replace it with every oil change
• Check your engine type (petrol or diesel)
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '9091510010 90915-10010 9091510010 فلتر زيت تويوتا لاندكروزر 300 2022 الي 2027 - اصلي toyota land cruiser 300 2022-2027 oil filter (genuine) toyota فلتر زيت لتويوتا لاندكروزر 300 2022 الي 2027. oil filter for toyota land cruiser 300 2022-2027. 2022 2023 2024 2025 2026 2027 تويوتا لاندكروزر toyota land cruiser 2022 2023 2024 2025 2026 2027'),
  ('17801-52021', '1780152021', 'فلتر هواء المكينة تويوتا لاندكروزر 300 2022 إلى 2027 - أصلي', 'Toyota Land Cruiser 300 2022-2027 Engine Air Filter (Genuine)', 'فلاتر', 'فلتر هواء المكينة لتويوتا لاندكروزر 300 2022 إلى 2027.

يمنع الغبار والرمل من دخول المكينة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 300 2022 إلى 2027
• الكمية: فلتر واحد

قبل ما تطلب
• غيّره إذا صار غامق، أو بعد موجات الغبار
• تأكد من نوع المكينة (بنزين أو ديزل)
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Toyota Land Cruiser 300 2022-2027.

Keeps dust and sand out of the engine.

Part details
• Models: Toyota Land Cruiser 300 2022-2027
• Quantity: One filter

Before you order
• Replace it when it looks dark, or after dust storms
• Check your engine type (petrol or diesel)
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '1780152021 17801-52021 1780152021 فلتر هواء المكينه تويوتا لاندكروزر 300 2022 الي 2027 - اصلي toyota land cruiser 300 2022-2027 engine air filter (genuine) toyota فلتر هواء المكينه لتويوتا لاندكروزر 300 2022 الي 2027. engine air filter for toyota land cruiser 300 2022-2027. 2022 2023 2024 2025 2026 2027 تويوتا لاندكروزر toyota land cruiser 2022 2023 2024 2025 2026 2027'),
  ('17801-70060', '1780170060', 'فلتر هواء المكينة تويوتا لاندكروزر 300 2022 إلى 2027 - أصلي', 'Toyota Land Cruiser 300 2022-2027 Engine Air Filter (Genuine)', 'فلاتر', 'فلتر هواء المكينة لتويوتا لاندكروزر 300 2022 إلى 2027.

يمنع الغبار والرمل من دخول المكينة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 300 2022 إلى 2027
• الكمية: فلتر واحد

قبل ما تطلب
• غيّره إذا صار غامق، أو بعد موجات الغبار
• تأكد من نوع المكينة (بنزين أو ديزل)
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Toyota Land Cruiser 300 2022-2027.

Keeps dust and sand out of the engine.

Part details
• Models: Toyota Land Cruiser 300 2022-2027
• Quantity: One filter

Before you order
• Replace it when it looks dark, or after dust storms
• Check your engine type (petrol or diesel)
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '1780170060 17801-70060 1780170060 فلتر هواء المكينه تويوتا لاندكروزر 300 2022 الي 2027 - اصلي toyota land cruiser 300 2022-2027 engine air filter (genuine) toyota فلتر هواء المكينه لتويوتا لاندكروزر 300 2022 الي 2027. engine air filter for toyota land cruiser 300 2022-2027. 2022 2023 2024 2025 2026 2027 تويوتا لاندكروزر toyota land cruiser 2022 2023 2024 2025 2026 2027'),
  ('87139-60030', '8713960030', 'فلتر مكيف تويوتا لاندكروزر 300 2022 إلى 2027 - أصلي', 'Toyota Land Cruiser 300 2022-2027 Cabin Air Filter (Genuine)', 'فلاتر', 'فلتر مكيف لتويوتا لاندكروزر 300 2022 إلى 2027.

ينقّي هواء المكيف من الغبار قبل ما يوصلك.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 300 2022 إلى 2027
• الكمية: فلتر واحد

قبل ما تطلب
• غيّره إذا ضعف هواء المكيف أو طلعت ريحة
• تأكد من نوع المكينة (بنزين أو ديزل)
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Cabin Air Filter for Toyota Land Cruiser 300 2022-2027.

Cleans the air before it reaches you through the A/C.

Part details
• Models: Toyota Land Cruiser 300 2022-2027
• Quantity: One filter

Before you order
• Replace it if airflow weakens or there is a smell
• Check your engine type (petrol or diesel)
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8713960030 87139-60030 8713960030 فلتر مكيف تويوتا لاندكروزر 300 2022 الي 2027 - اصلي toyota land cruiser 300 2022-2027 cabin air filter (genuine) toyota فلتر مكيف لتويوتا لاندكروزر 300 2022 الي 2027. cabin air filter for toyota land cruiser 300 2022-2027. 2022 2023 2024 2025 2026 2027 تويوتا لاندكروزر toyota land cruiser 2022 2023 2024 2025 2026 2027'),
  ('23390-52060', '2339052060', 'فلتر وقود تويوتا لاندكروزر 300 2022 إلى 2027 - أصلي', 'Toyota Land Cruiser 300 2022-2027 Fuel Filter (Genuine)', 'فلاتر', 'فلتر وقود لتويوتا لاندكروزر 300 2022 إلى 2027.

يصفّي الوقود قبل ما يوصل للمكينة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 300 2022 إلى 2027
• الكمية: فلتر واحد

قبل ما تطلب
• تأكد من نوع مكينتك (بنزين أو ديزل) قبل الطلب
• التركيب عند فني، لأن خط الوقود يكون مضغوط
• تأكد من نوع المكينة (بنزين أو ديزل)
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Fuel Filter for Toyota Land Cruiser 300 2022-2027.

Filters the fuel before it reaches the engine.

Part details
• Models: Toyota Land Cruiser 300 2022-2027
• Quantity: One filter

Before you order
• Check your engine type (petrol or diesel) before ordering
• Have it fitted by a technician: the fuel line is under pressure
• Check your engine type (petrol or diesel)
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '2339052060 23390-52060 2339052060 فلتر وقود تويوتا لاندكروزر 300 2022 الي 2027 - اصلي toyota land cruiser 300 2022-2027 fuel filter (genuine) toyota فلتر وقود لتويوتا لاندكروزر 300 2022 الي 2027. fuel filter for toyota land cruiser 300 2022-2027. 2022 2023 2024 2025 2026 2027 تويوتا لاندكروزر toyota land cruiser 2022 2023 2024 2025 2026 2027'),
  ('04465-60380', '0446560380', 'فحمات فرامل أمامية تويوتا لاندكروزر 300 2022 إلى 2027 - أصلي', 'Toyota Land Cruiser 300 2022-2027 Front Brake Pads (Genuine)', 'فرامل', 'فحمات فرامل أمامية لتويوتا لاندكروزر 300 2022 إلى 2027.

تضغط على الهوب الأمامي وتوقف السيارة. إذا خلصت، مسافة الوقوف تطول والهوب يتلف.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 300 2022 إلى 2027
• الكمية: طقم للعجلتين الأماميتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن وقت الفرملة
• افحص الهوبات معها
• التركيب عند فني فرامل
• تأكد من نوع المكينة (بنزين أو ديزل)
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Toyota Land Cruiser 300 2022-2027.

Press on the front brake discs to stop the car. Worn pads mean longer stopping distances and damaged discs.

Part details
• Models: Toyota Land Cruiser 300 2022-2027
• Quantity: One set for both front wheels

Before you order
• Replace them if you hear squealing or metal grinding when braking
• Check the discs too
• Have them fitted by a brake technician
• Check your engine type (petrol or diesel)
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446560380 04465-60380 0446560380 فحمات فرامل اماميه تويوتا لاندكروزر 300 2022 الي 2027 - اصلي toyota land cruiser 300 2022-2027 front brake pads (genuine) toyota فحمات فرامل اماميه لتويوتا لاندكروزر 300 2022 الي 2027. front brake pads for toyota land cruiser 300 2022-2027. 2022 2023 2024 2025 2026 2027 تويوتا لاندكروزر toyota land cruiser 2022 2023 2024 2025 2026 2027'),
  ('43512-60290', '4351260290', 'هوب أمامي تويوتا لاندكروزر 300 2022 إلى 2027 - أصلي', 'Toyota Land Cruiser 300 2022-2027 Front Brake Disc (Genuine)', 'فرامل', 'هوب أمامي لتويوتا لاندكروزر 300 2022 إلى 2027.

القرص اللي تضغط عليه الفحمات عشان توقف العجلة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 300 2022 إلى 2027
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• غيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد من مقاس الهوب قبل الطلب
• تأكد من نوع المكينة (بنزين أو ديزل)
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Disc for Toyota Land Cruiser 300 2022-2027.

The disc the pads grip to stop the wheel.

Part details
• Models: Toyota Land Cruiser 300 2022-2027
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Check the disc size before ordering
• Check your engine type (petrol or diesel)
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '4351260290 43512-60290 4351260290 هوب امامي تويوتا لاندكروزر 300 2022 الي 2027 - اصلي toyota land cruiser 300 2022-2027 front brake disc (genuine) toyota هوب امامي لتويوتا لاندكروزر 300 2022 الي 2027. front brake disc for toyota land cruiser 300 2022-2027. 2022 2023 2024 2025 2026 2027 تويوتا لاندكروزر toyota land cruiser 2022 2023 2024 2025 2026 2027'),
  ('42431-60350', '4243160350', 'هوب خلفي تويوتا لاندكروزر 300 2022 إلى 2027 - أصلي', 'Toyota Land Cruiser 300 2022-2027 Rear Brake Disc (Genuine)', 'فرامل', 'هوب خلفي لتويوتا لاندكروزر 300 2022 إلى 2027.

القرص اللي تضغط عليه الفحمات عشان توقف العجلة.

تفاصيل القطعة
• الموديلات: تويوتا لاندكروزر 300 2022 إلى 2027
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• غيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد من مقاس الهوب قبل الطلب
• تأكد من نوع المكينة (بنزين أو ديزل)
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Disc for Toyota Land Cruiser 300 2022-2027.

The disc the pads grip to stop the wheel.

Part details
• Models: Toyota Land Cruiser 300 2022-2027
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Check the disc size before ordering
• Check your engine type (petrol or diesel)
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '4243160350 42431-60350 4243160350 هوب خلفي تويوتا لاندكروزر 300 2022 الي 2027 - اصلي toyota land cruiser 300 2022-2027 rear brake disc (genuine) toyota هوب خلفي لتويوتا لاندكروزر 300 2022 الي 2027. rear brake disc for toyota land cruiser 300 2022-2027. 2022 2023 2024 2025 2026 2027 تويوتا لاندكروزر toyota land cruiser 2022 2023 2024 2025 2026 2027'),
  ('52119-07912', '5211907912', 'صدام أمامي تويوتا كامري 2014 إلى 2017 - أصلي', 'Toyota Camry 2014-2017 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كامري 2014 إلى 2017.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2014 إلى 2017
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Camry 2014-2017.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Camry 2014-2017
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211907912 52119-07912 5211907912 صدام امامي تويوتا كامري 2014 الي 2017 - اصلي toyota camry 2014-2017 front bumper cover (genuine) toyota صدام امامي لتويوتا كامري 2014 الي 2017. front bumper cover for toyota camry 2014-2017. 2014 2015 2016 2017 تويوتا كامري toyota camry 2014 2015 2016 2017'),
  ('52119-06975', '5211906975', 'صدام أمامي تويوتا كامري 2012 إلى 2015 - أصلي', 'Toyota Camry 2012-2015 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كامري 2012 إلى 2015.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2012 إلى 2015
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Camry 2012-2015.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Camry 2012-2015
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211906975 52119-06975 5211906975 صدام امامي تويوتا كامري 2012 الي 2015 - اصلي toyota camry 2012-2015 front bumper cover (genuine) toyota صدام امامي لتويوتا كامري 2012 الي 2015. front bumper cover for toyota camry 2012-2015. 2012 2013 2014 2015 تويوتا كامري toyota camry 2012 2013 2014 2015'),
  ('52119-06974', '5211906974', 'صدام أمامي تويوتا كامري 2012 إلى 2015 - أصلي', 'Toyota Camry 2012-2015 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كامري 2012 إلى 2015.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2012 إلى 2015
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Camry 2012-2015.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Camry 2012-2015
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211906974 52119-06974 5211906974 صدام امامي تويوتا كامري 2012 الي 2015 - اصلي toyota camry 2012-2015 front bumper cover (genuine) toyota صدام امامي لتويوتا كامري 2012 الي 2015. front bumper cover for toyota camry 2012-2015. 2012 2013 2014 2015 تويوتا كامري toyota camry 2012 2013 2014 2015'),
  ('52119-0X938', '521190X938', 'صدام أمامي تويوتا كامري 2018 إلى 2021 - أصلي', 'Toyota Camry 2018-2021 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كامري 2018 إلى 2021.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2021
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Camry 2018-2021.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Camry 2018-2021
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '521190x938 52119-0x938 521190x938 صدام امامي تويوتا كامري 2018 الي 2021 - اصلي toyota camry 2018-2021 front bumper cover (genuine) toyota صدام امامي لتويوتا كامري 2018 الي 2021. front bumper cover for toyota camry 2018-2021. 2018 2019 2020 2021 تويوتا كامري toyota camry 2018 2019 2020 2021'),
  ('52159-06963', '5215906963', 'صدام خلفي تويوتا كامري 2012 - أصلي', 'Toyota Camry 2012 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا كامري 2012.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2012
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Camry 2012.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Camry 2012
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5215906963 52159-06963 5215906963 صدام خلفي تويوتا كامري 2012 - اصلي toyota camry 2012 rear bumper cover (genuine) toyota صدام خلفي لتويوتا كامري 2012. rear bumper cover for toyota camry 2012. تويوتا كامري toyota camry 2012'),
  ('52159-06961', '5215906961', 'صدام خلفي تويوتا كامري 2012 - أصلي', 'Toyota Camry 2012 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا كامري 2012.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2012
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Camry 2012.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Camry 2012
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5215906961 52159-06961 5215906961 صدام خلفي تويوتا كامري 2012 - اصلي toyota camry 2012 rear bumper cover (genuine) toyota صدام خلفي لتويوتا كامري 2012. rear bumper cover for toyota camry 2012. تويوتا كامري toyota camry 2012'),
  ('52159-33958', '5215933958', 'صدام خلفي تويوتا كامري 2018 إلى 2024 - أصلي', 'Toyota Camry 2018-2024 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا كامري 2018 إلى 2024.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2024
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Camry 2018-2024.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Camry 2018-2024
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5215933958 52159-33958 5215933958 صدام خلفي تويوتا كامري 2018 الي 2024 - اصلي toyota camry 2018-2024 rear bumper cover (genuine) toyota صدام خلفي لتويوتا كامري 2018 الي 2024. rear bumper cover for toyota camry 2018-2024. 2018 2019 2020 2021 2022 2023 2024 تويوتا كامري toyota camry 2018 2019 2020 2021 2022 2023 2024'),
  ('52021-06130', '5202106130', 'حديدة الصدام الأمامي تويوتا كامري 2014 إلى 2017 - أصلي', 'Toyota Camry 2014-2017 Front Bumper Reinforcement (Genuine)', 'صدامات وشبوك', 'حديدة الصدام الأمامي لتويوتا كامري 2014 إلى 2017.

الحديدة اللي ورا غلاف الصدام. تمتص قوة الصدمة وتحمي هيكل السيارة.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2014 إلى 2017
• الكمية: قطعة وحدة

قبل ما تطلب
• افحصها بعد أي حادث حتى لو الصدام من برا سليم
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Reinforcement for Toyota Camry 2014-2017.

The metal beam behind the bumper cover. It takes the impact and protects the body.

Part details
• Models: Toyota Camry 2014-2017
• Quantity: One piece

Before you order
• Check it after any accident, even if the bumper looks fine from outside
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5202106130 52021-06130 5202106130 حديده الصدام الامامي تويوتا كامري 2014 الي 2017 - اصلي toyota camry 2014-2017 front bumper reinforcement (genuine) toyota حديده الصدام الامامي لتويوتا كامري 2014 الي 2017. front bumper reinforcement for toyota camry 2014-2017. 2014 2015 2016 2017 تويوتا كامري toyota camry 2014 2015 2016 2017'),
  ('52021-06160', '5202106160', 'حديدة الصدام الأمامي تويوتا كامري 2018 إلى 2021 - أصلي', 'Toyota Camry 2018-2021 Front Bumper Reinforcement (Genuine)', 'صدامات وشبوك', 'حديدة الصدام الأمامي لتويوتا كامري 2018 إلى 2021.

الحديدة اللي ورا غلاف الصدام. تمتص قوة الصدمة وتحمي هيكل السيارة.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2021
• الكمية: قطعة وحدة

قبل ما تطلب
• افحصها بعد أي حادث حتى لو الصدام من برا سليم
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Reinforcement for Toyota Camry 2018-2021.

The metal beam behind the bumper cover. It takes the impact and protects the body.

Part details
• Models: Toyota Camry 2018-2021
• Quantity: One piece

Before you order
• Check it after any accident, even if the bumper looks fine from outside
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5202106160 52021-06160 5202106160 حديده الصدام الامامي تويوتا كامري 2018 الي 2021 - اصلي toyota camry 2018-2021 front bumper reinforcement (genuine) toyota حديده الصدام الامامي لتويوتا كامري 2018 الي 2021. front bumper reinforcement for toyota camry 2018-2021. 2018 2019 2020 2021 تويوتا كامري toyota camry 2018 2019 2020 2021'),
  ('52535-06130', '5253506130', 'قاعدة جنب الصدام تويوتا كامري 2014 إلى 2017 - أصلي', 'Toyota Camry 2014-2017 Bumper Side Support (Genuine)', 'صدامات وشبوك', 'قاعدة جنب الصدام لتويوتا كامري 2014 إلى 2017.

تثبّت الصدام في مكانه وتخلي أطرافه راكبة على الرفرف بدون فراغ.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2014 إلى 2017
• الكمية: قطعة وحدة

قبل ما تطلب
• إذا الصدام مرتخي أو طالع من طرفه، غالباً هذي هي المكسورة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Bumper Side Support for Toyota Camry 2014-2017.

Holds the bumper in place and keeps its edges flush with the fender.

Part details
• Models: Toyota Camry 2014-2017
• Quantity: One piece

Before you order
• If the bumper is loose or sticking out at one end, this is often the broken part
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5253506130 52535-06130 5253506130 قاعده جنب الصدام تويوتا كامري 2014 الي 2017 - اصلي toyota camry 2014-2017 bumper side support (genuine) toyota قاعده جنب الصدام لتويوتا كامري 2014 الي 2017. bumper side support for toyota camry 2014-2017. 2014 2015 2016 2017 تويوتا كامري toyota camry 2014 2015 2016 2017'),
  ('52115-06040', '5211506040', 'غطاء الكاميرا بالصدام تويوتا كامري 2018 إلى 2021 - أصلي', 'Toyota Camry 2018-2021 Bumper Camera Cover (Genuine)', 'صدامات وشبوك', 'غطاء الكاميرا بالصدام لتويوتا كامري 2018 إلى 2021.

قطعة تشطيب ترجّع شكل السيارة مثل ما كان.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2021
• الكمية: قطعة وحدة

قبل ما تطلب
• تأكد من الفئة واللون قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Bumper Camera Cover for Toyota Camry 2018-2021.

A finishing piece that restores the original look.

Part details
• Models: Toyota Camry 2018-2021
• Quantity: One piece

Before you order
• Check your trim level and colour before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211506040 52115-06040 5211506040 غطاء الكاميرا بالصدام تويوتا كامري 2018 الي 2021 - اصلي toyota camry 2018-2021 bumper camera cover (genuine) toyota غطاء الكاميرا بالصدام لتويوتا كامري 2018 الي 2021. bumper camera cover for toyota camry 2018-2021. 2018 2019 2020 2021 تويوتا كامري toyota camry 2018 2019 2020 2021'),
  ('52021-06111', '5202106111', 'جسر صدام أمامي تويوتا كامري 2012 إلى 2018 - أصلي', 'Toyota Camry 2012-2018 Front Bumper Reinforcement (Genuine)', 'صدامات وشبوك', 'جسر صدام أمامي لتويوتا كامري 2012 إلى 2018.

الحديدة اللي ورا غلاف الصدام. تمتص قوة الصدمة وتحمي هيكل السيارة.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2012 إلى 2018
• الكمية: قطعة وحدة

قبل ما تطلب
• افحصها بعد أي حادث حتى لو الصدام من برا سليم
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Reinforcement for Toyota Camry 2012-2018.

The metal beam behind the bumper cover. It takes the impact and protects the body.

Part details
• Models: Toyota Camry 2012-2018
• Quantity: One piece

Before you order
• Check it after any accident, even if the bumper looks fine from outside
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5202106111 52021-06111 5202106111 جسر صدام امامي تويوتا كامري 2012 الي 2018 - اصلي toyota camry 2012-2018 front bumper reinforcement (genuine) toyota جسر صدام امامي لتويوتا كامري 2012 الي 2018. front bumper reinforcement for toyota camry 2012-2018. 2012 2013 2014 2015 2016 2017 2018 تويوتا كامري toyota camry 2012 2013 2014 2015 2016 2017 2018'),
  ('52023-06130', '5202306130', 'جسر صدام خلفي تويوتا كامري 2012 إلى 2017 - أصلي', 'Toyota Camry 2012-2017 Rear Bumper Reinforcement (Genuine)', 'صدامات وشبوك', 'جسر صدام خلفي لتويوتا كامري 2012 إلى 2017.

الحديدة اللي ورا غلاف الصدام. تمتص قوة الصدمة وتحمي هيكل السيارة.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2012 إلى 2017
• الكمية: قطعة وحدة

قبل ما تطلب
• افحصها بعد أي حادث حتى لو الصدام من برا سليم
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Reinforcement for Toyota Camry 2012-2017.

The metal beam behind the bumper cover. It takes the impact and protects the body.

Part details
• Models: Toyota Camry 2012-2017
• Quantity: One piece

Before you order
• Check it after any accident, even if the bumper looks fine from outside
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5202306130 52023-06130 5202306130 جسر صدام خلفي تويوتا كامري 2012 الي 2017 - اصلي toyota camry 2012-2017 rear bumper reinforcement (genuine) toyota جسر صدام خلفي لتويوتا كامري 2012 الي 2017. rear bumper reinforcement for toyota camry 2012-2017. 2012 2013 2014 2015 2016 2017 تويوتا كامري toyota camry 2012 2013 2014 2015 2016 2017'),
  ('52536-06130', '5253606130', 'عظمة صدام أمامي يسار تويوتا كامري 2012 إلى 2017 - أصلي', 'Toyota Camry 2012-2017 Front Bumper Side Retainer, Left (Genuine)', 'صدامات وشبوك', 'عظمة صدام أمامي يسار لتويوتا كامري 2012 إلى 2017.

تثبّت الصدام في مكانه وتخلي أطرافه راكبة على الرفرف بدون فراغ.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2012 إلى 2017
• الكمية: قطعة وحدة

قبل ما تطلب
• إذا الصدام مرتخي أو طالع من طرفه، غالباً هذي هي المكسورة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Side Retainer, Left for Toyota Camry 2012-2017.

Holds the bumper in place and keeps its edges flush with the fender.

Part details
• Models: Toyota Camry 2012-2017
• Quantity: One piece

Before you order
• If the bumper is loose or sticking out at one end, this is often the broken part
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5253606130 52536-06130 5253606130 عظمه صدام امامي يسار تويوتا كامري 2012 الي 2017 - اصلي toyota camry 2012-2017 front bumper side retainer, left (genuine) toyota عظمه صدام امامي يسار لتويوتا كامري 2012 الي 2017. front bumper side retainer, left for toyota camry 2012-2017. 2012 2013 2014 2015 2016 2017 تويوتا كامري toyota camry 2012 2013 2014 2015 2016 2017'),
  ('52576-06100', '5257606100', 'عظمة صدام خلفي يسار تويوتا كامري 2012 إلى 2017 - أصلي', 'Toyota Camry 2012-2017 Rear Bumper Side Retainer, Left (Genuine)', 'صدامات وشبوك', 'عظمة صدام خلفي يسار لتويوتا كامري 2012 إلى 2017.

تثبّت الصدام في مكانه وتخلي أطرافه راكبة على الرفرف بدون فراغ.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2012 إلى 2017
• الكمية: قطعة وحدة

قبل ما تطلب
• إذا الصدام مرتخي أو طالع من طرفه، غالباً هذي هي المكسورة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Side Retainer, Left for Toyota Camry 2012-2017.

Holds the bumper in place and keeps its edges flush with the fender.

Part details
• Models: Toyota Camry 2012-2017
• Quantity: One piece

Before you order
• If the bumper is loose or sticking out at one end, this is often the broken part
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5257606100 52576-06100 5257606100 عظمه صدام خلفي يسار تويوتا كامري 2012 الي 2017 - اصلي toyota camry 2012-2017 rear bumper side retainer, left (genuine) toyota عظمه صدام خلفي يسار لتويوتا كامري 2012 الي 2017. rear bumper side retainer, left for toyota camry 2012-2017. 2012 2013 2014 2015 2016 2017 تويوتا كامري toyota camry 2012 2013 2014 2015 2016 2017'),
  ('52576-06150', '5257606150', 'عظمة صدام خلفي يسار تويوتا كامري 2016 إلى 2017 - أصلي', 'Toyota Camry 2016-2017 Rear Bumper Side Retainer, Left (Genuine)', 'صدامات وشبوك', 'عظمة صدام خلفي يسار لتويوتا كامري 2016 إلى 2017.

تثبّت الصدام في مكانه وتخلي أطرافه راكبة على الرفرف بدون فراغ.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2016 إلى 2017
• الكمية: قطعة وحدة

قبل ما تطلب
• إذا الصدام مرتخي أو طالع من طرفه، غالباً هذي هي المكسورة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Side Retainer, Left for Toyota Camry 2016-2017.

Holds the bumper in place and keeps its edges flush with the fender.

Part details
• Models: Toyota Camry 2016-2017
• Quantity: One piece

Before you order
• If the bumper is loose or sticking out at one end, this is often the broken part
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5257606150 52576-06150 5257606150 عظمه صدام خلفي يسار تويوتا كامري 2016 الي 2017 - اصلي toyota camry 2016-2017 rear bumper side retainer, left (genuine) toyota عظمه صدام خلفي يسار لتويوتا كامري 2016 الي 2017. rear bumper side retainer, left for toyota camry 2016-2017. 2016 2017 تويوتا كامري toyota camry 2016 2017'),
  ('52575-06150', '5257506150', 'عظمة صدام خلفي يمين تويوتا كامري 2016 إلى 2017 - أصلي', 'Toyota Camry 2016-2017 Rear Bumper Side Retainer, Right (Genuine)', 'صدامات وشبوك', 'عظمة صدام خلفي يمين لتويوتا كامري 2016 إلى 2017.

تثبّت الصدام في مكانه وتخلي أطرافه راكبة على الرفرف بدون فراغ.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2016 إلى 2017
• الكمية: قطعة وحدة

قبل ما تطلب
• إذا الصدام مرتخي أو طالع من طرفه، غالباً هذي هي المكسورة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Side Retainer, Right for Toyota Camry 2016-2017.

Holds the bumper in place and keeps its edges flush with the fender.

Part details
• Models: Toyota Camry 2016-2017
• Quantity: One piece

Before you order
• If the bumper is loose or sticking out at one end, this is often the broken part
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5257506150 52575-06150 5257506150 عظمه صدام خلفي يمين تويوتا كامري 2016 الي 2017 - اصلي toyota camry 2016-2017 rear bumper side retainer, right (genuine) toyota عظمه صدام خلفي يمين لتويوتا كامري 2016 الي 2017. rear bumper side retainer, right for toyota camry 2016-2017. 2016 2017 تويوتا كامري toyota camry 2016 2017'),
  ('52169-06100', '5216906100', 'لحية صدام خلفي تويوتا كامري 2016 إلى 2017 - أصلي', 'Toyota Camry 2016-2017 Rear Bumper Lower Valance (Genuine)', 'صدامات وشبوك', 'لحية صدام خلفي لتويوتا كامري 2016 إلى 2017.

قطعة تشطيب ترجّع شكل السيارة مثل ما كان.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2016 إلى 2017
• الكمية: قطعة وحدة

قبل ما تطلب
• تأكد من الفئة واللون قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Lower Valance for Toyota Camry 2016-2017.

A finishing piece that restores the original look.

Part details
• Models: Toyota Camry 2016-2017
• Quantity: One piece

Before you order
• Check your trim level and colour before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5216906100 52169-06100 5216906100 لحيه صدام خلفي تويوتا كامري 2016 الي 2017 - اصلي toyota camry 2016-2017 rear bumper lower valance (genuine) toyota لحيه صدام خلفي لتويوتا كامري 2016 الي 2017. rear bumper lower valance for toyota camry 2016-2017. 2016 2017 تويوتا كامري toyota camry 2016 2017'),
  ('53101-33620', '5310133620', 'شبك أمامي تويوتا كامري 2021 إلى 2024 - أصلي', 'Toyota Camry 2021-2024 Front Grille (Genuine)', 'صدامات وشبوك', 'شبك أمامي لتويوتا كامري 2021 إلى 2024.

يدخّل الهواء للرديتر ويعطي مقدمة السيارة شكلها.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2021 إلى 2024
• الكمية: شبك واحد

قبل ما تطلب
• شكل الشبك يختلف بين الفئات، فتأكد من الرقم
• تأكد إذا العلامة تجي معه أو تنطلب لحالها
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Grille for Toyota Camry 2021-2024.

Lets air through to the radiator and gives the front of the car its look.

Part details
• Models: Toyota Camry 2021-2024
• Quantity: One grille

Before you order
• The grille design differs between trims, so check the number
• Check whether the emblem is included or ordered separately
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5310133620 53101-33620 5310133620 شبك امامي تويوتا كامري 2021 الي 2024 - اصلي toyota camry 2021-2024 front grille (genuine) toyota شبك امامي لتويوتا كامري 2021 الي 2024. front grille for toyota camry 2021-2024. 2021 2022 2023 2024 تويوتا كامري toyota camry 2021 2022 2023 2024'),
  ('53102-33550', '5310233550', 'شبك الصدام تويوتا كامري 2021 إلى 2024 - أصلي', 'Toyota Camry 2021-2024 Bumper Grille (Genuine)', 'صدامات وشبوك', 'شبك الصدام لتويوتا كامري 2021 إلى 2024.

يدخّل الهواء للرديتر ويعطي مقدمة السيارة شكلها.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2021 إلى 2024
• الكمية: شبك واحد

قبل ما تطلب
• شكل الشبك يختلف بين الفئات، فتأكد من الرقم
• تأكد إذا العلامة تجي معه أو تنطلب لحالها
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Bumper Grille for Toyota Camry 2021-2024.

Lets air through to the radiator and gives the front of the car its look.

Part details
• Models: Toyota Camry 2021-2024
• Quantity: One grille

Before you order
• The grille design differs between trims, so check the number
• Check whether the emblem is included or ordered separately
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5310233550 53102-33550 5310233550 شبك الصدام تويوتا كامري 2021 الي 2024 - اصلي toyota camry 2021-2024 bumper grille (genuine) toyota شبك الصدام لتويوتا كامري 2021 الي 2024. bumper grille for toyota camry 2021-2024. 2021 2022 2023 2024 تويوتا كامري toyota camry 2021 2022 2023 2024'),
  ('75310-33030', '7531033030', 'علامة الشبك تويوتا كامري 2018 إلى 2020 - أصلي', 'Toyota Camry 2018-2020 Grille Emblem (Genuine)', 'صدامات وشبوك', 'علامة الشبك لتويوتا كامري 2018 إلى 2020.

قطعة تشطيب ترجّع شكل السيارة مثل ما كان.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2020
• الكمية: قطعة وحدة

قبل ما تطلب
• تأكد من الفئة واللون قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Grille Emblem for Toyota Camry 2018-2020.

A finishing piece that restores the original look.

Part details
• Models: Toyota Camry 2018-2020
• Quantity: One piece

Before you order
• Check your trim level and colour before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '7531033030 75310-33030 7531033030 علامه الشبك تويوتا كامري 2018 الي 2020 - اصلي toyota camry 2018-2020 grille emblem (genuine) toyota علامه الشبك لتويوتا كامري 2018 الي 2020. grille emblem for toyota camry 2018-2020. 2018 2019 2020 تويوتا كامري toyota camry 2018 2019 2020'),
  ('53201-06260', '5320106260', 'صاجة الواجهة الأمامية تويوتا كامري 2018 إلى 2024 - أصلي', 'Toyota Camry 2018-2024 Radiator Support Panel (Genuine)', 'كبوت ورفارف', 'صاجة الواجهة الأمامية لتويوتا كامري 2018 إلى 2024.

الصاجة اللي تثبّت عليها الشمعات والرديتر وقفل الكبوت.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2024
• الكمية: قطعة وحدة

قبل ما تطلب
• التركيب عند ورشة سمكرة، لأن أي ميلان يأثر على ركبة الشمعات والكبوت
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Radiator Support Panel for Toyota Camry 2018-2024.

The panel that carries the headlights, radiator and hood latch.

Part details
• Models: Toyota Camry 2018-2024
• Quantity: One piece

Before you order
• Have it fitted by a body shop: any misalignment affects the headlights and hood
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5320106260 53201-06260 5320106260 صاجه الواجهه الاماميه تويوتا كامري 2018 الي 2024 - اصلي toyota camry 2018-2024 radiator support panel (genuine) toyota صاجه الواجهه الاماميه لتويوتا كامري 2018 الي 2024. radiator support panel for toyota camry 2018-2024. 2018 2019 2020 2021 2022 2023 2024 تويوتا كامري toyota camry 2018 2019 2020 2021 2022 2023 2024'),
  ('53395-33030', '5339533030', 'ربلة فوق الشبك تويوتا كامري 2018 إلى 2024 - أصلي', 'Toyota Camry 2018-2024 Upper Grille Seal (Genuine)', 'كبوت ورفارف', 'ربلة فوق الشبك لتويوتا كامري 2018 إلى 2024.

ربلة تسد الفراغ وتمنع الغبار والماء والصوت.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2024
• الكمية: قطعة وحدة

قبل ما تطلب
• نظّف مكانها زين قبل التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Upper Grille Seal for Toyota Camry 2018-2024.

A rubber seal that closes the gap and keeps out dust, water and noise.

Part details
• Models: Toyota Camry 2018-2024
• Quantity: One piece

Before you order
• Clean the surface well before fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5339533030 53395-33030 5339533030 ربله فوق الشبك تويوتا كامري 2018 الي 2024 - اصلي toyota camry 2018-2024 upper grille seal (genuine) toyota ربله فوق الشبك لتويوتا كامري 2018 الي 2024. upper grille seal for toyota camry 2018-2024. 2018 2019 2020 2021 2022 2023 2024 تويوتا كامري toyota camry 2018 2019 2020 2021 2022 2023 2024'),
  ('53381-06190', '5338106190', 'ربلة الكبوت تويوتا كامري 2017 إلى 2021 - أصلي', 'Toyota Camry 2017-2021 Hood Seal (Genuine)', 'كبوت ورفارف', 'ربلة الكبوت لتويوتا كامري 2017 إلى 2021.

ربلة تسد الفراغ وتمنع الغبار والماء والصوت.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2017 إلى 2021
• الكمية: قطعة وحدة

قبل ما تطلب
• نظّف مكانها زين قبل التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Hood Seal for Toyota Camry 2017-2021.

A rubber seal that closes the gap and keeps out dust, water and noise.

Part details
• Models: Toyota Camry 2017-2021
• Quantity: One piece

Before you order
• Clean the surface well before fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5338106190 53381-06190 5338106190 ربله الكبوت تويوتا كامري 2017 الي 2021 - اصلي toyota camry 2017-2021 hood seal (genuine) toyota ربله الكبوت لتويوتا كامري 2017 الي 2021. hood seal for toyota camry 2017-2021. 2017 2018 2019 2020 2021 تويوتا كامري toyota camry 2017 2018 2019 2020 2021'),
  ('53805-33070', '5380533070', 'جلدة الرفرف تويوتا كامري 2018 - أصلي', 'Toyota Camry 2018 Fender Seal (Genuine)', 'كبوت ورفارف', 'جلدة الرفرف لتويوتا كامري 2018.

ربلة تسد الفراغ وتمنع الغبار والماء والصوت.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018
• الكمية: قطعة وحدة

قبل ما تطلب
• نظّف مكانها زين قبل التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Fender Seal for Toyota Camry 2018.

A rubber seal that closes the gap and keeps out dust, water and noise.

Part details
• Models: Toyota Camry 2018
• Quantity: One piece

Before you order
• Clean the surface well before fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5380533070 53805-33070 5380533070 جلده الرفرف تويوتا كامري 2018 - اصلي toyota camry 2018 fender seal (genuine) toyota جلده الرفرف لتويوتا كامري 2018. fender seal for toyota camry 2018. تويوتا كامري toyota camry 2018'),
  ('81110-06800', '8111006800', 'شمعة أمامية يمين تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111006800 81110-06800 8111006800 شمعه اماميه يمين تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كامري 2015. headlight, right for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81150-06800', '8115006800', 'شمعة أمامية يسار تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115006800 81150-06800 8115006800 شمعه اماميه يسار تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كامري 2015. headlight, left for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81110-06470', '8111006470', 'شمعة أمامية يمين تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111006470 81110-06470 8111006470 شمعه اماميه يمين تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كامري 2015. headlight, right for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81150-06470', '8115006470', 'شمعة أمامية يسار تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115006470 81150-06470 8115006470 شمعه اماميه يسار تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كامري 2015. headlight, left for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81110-06E10', '8111006E10', 'شمعة أمامية يمين تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111006e10 81110-06e10 8111006e10 شمعه اماميه يمين تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كامري 2015. headlight, right for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81150-06E10', '8115006E10', 'شمعة أمامية يسار تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115006e10 81150-06e10 8115006e10 شمعه اماميه يسار تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كامري 2015. headlight, left for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81110-06870', '8111006870', 'شمعة أمامية يمين تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111006870 81110-06870 8111006870 شمعه اماميه يمين تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كامري 2015. headlight, right for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81150-06870', '8115006870', 'شمعة أمامية يسار تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115006870 81150-06870 8115006870 شمعه اماميه يسار تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كامري 2015. headlight, left for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81110-06D90', '8111006D90', 'شمعة أمامية يمين تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111006d90 81110-06d90 8111006d90 شمعه اماميه يمين تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كامري 2015. headlight, right for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81150-06D90', '8115006D90', 'شمعة أمامية يسار تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115006d90 81150-06d90 8115006d90 شمعه اماميه يسار تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كامري 2015. headlight, left for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81110-06C80', '8111006C80', 'شمعة أمامية يمين تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111006c80 81110-06c80 8111006c80 شمعه اماميه يمين تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كامري 2015. headlight, right for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81130-06890', '8113006890', 'شمعة أمامية يمين تويوتا كامري 2015 - أصلي', 'Toyota Camry 2015 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كامري 2015.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2015
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Camry 2015.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2015
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8113006890 81130-06890 8113006890 شمعه اماميه يمين تويوتا كامري 2015 - اصلي toyota camry 2015 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كامري 2015. headlight, right for toyota camry 2015. تويوتا كامري toyota camry 2015'),
  ('81150-06C20', '8115006C20', 'شمعة أمامية يسار تويوتا كامري 2021 - أصلي', 'Toyota Camry 2021 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كامري 2021.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2021
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Camry 2021.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2021
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115006c20 81150-06c20 8115006c20 شمعه اماميه يسار تويوتا كامري 2021 - اصلي toyota camry 2021 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كامري 2021. headlight, left for toyota camry 2021. تويوتا كامري toyota camry 2021'),
  ('81110-06C41', '8111006C41', 'شمعة أمامية يمين تويوتا كامري 2021 - أصلي', 'Toyota Camry 2021 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كامري 2021.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2021
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Camry 2021.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2021
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111006c41 81110-06c41 8111006c41 شمعه اماميه يمين تويوتا كامري 2021 - اصلي toyota camry 2021 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كامري 2021. headlight, right for toyota camry 2021. تويوتا كامري toyota camry 2021'),
  ('81150-06G30', '8115006G30', 'شمعة أمامية يسار تويوتا كامري 2021 - أصلي', 'Toyota Camry 2021 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كامري 2021.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2021
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Camry 2021.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2021
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115006g30 81150-06g30 8115006g30 شمعه اماميه يسار تويوتا كامري 2021 - اصلي toyota camry 2021 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كامري 2021. headlight, left for toyota camry 2021. تويوتا كامري toyota camry 2021'),
  ('81150-06D72', '8115006D72', 'شمعة أمامية يسار تويوتا كامري 2021 - أصلي', 'Toyota Camry 2021 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كامري 2021.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2021
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Camry 2021.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2021
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115006d72 81150-06d72 8115006d72 شمعه اماميه يسار تويوتا كامري 2021 - اصلي toyota camry 2021 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كامري 2021. headlight, left for toyota camry 2021. تويوتا كامري toyota camry 2021'),
  ('81110-06D72', '8111006D72', 'شمعة أمامية يمين تويوتا كامري 2021 - أصلي', 'Toyota Camry 2021 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كامري 2021.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2021
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Camry 2021.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2021
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111006d72 81110-06d72 8111006d72 شمعه اماميه يمين تويوتا كامري 2021 - اصلي toyota camry 2021 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كامري 2021. headlight, right for toyota camry 2021. تويوتا كامري toyota camry 2021'),
  ('81150-06G10', '8115006G10', 'شمعة أمامية يسار تويوتا كامري 2021 - أصلي', 'Toyota Camry 2021 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كامري 2021.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2021
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Camry 2021.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Camry 2021
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115006g10 81150-06g10 8115006g10 شمعه اماميه يسار تويوتا كامري 2021 - اصلي toyota camry 2021 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كامري 2021. headlight, left for toyota camry 2021. تويوتا كامري toyota camry 2021'),
  ('81551-33700', '8155133700', 'اسطب ركن خلفي يمين تويوتا كامري 2018 إلى 2020 - أصلي', 'Toyota Camry 2018-2020 Outer Tail Light, Right (Genuine)', 'شمعات واسطبات', 'اسطب ركن خلفي يمين لتويوتا كامري 2018 إلى 2020.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2020
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Outer Tail Light, Right for Toyota Camry 2018-2020.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Camry 2018-2020
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8155133700 81551-33700 8155133700 اسطب ركن خلفي يمين تويوتا كامري 2018 الي 2020 - اصلي toyota camry 2018-2020 outer tail light, right (genuine) toyota اسطب ركن خلفي يمين لتويوتا كامري 2018 الي 2020. outer tail light, right for toyota camry 2018-2020. 2018 2019 2020 تويوتا كامري toyota camry 2018 2019 2020'),
  ('81561-33700', '8156133700', 'اسطب ركن خلفي يسار تويوتا كامري 2018 إلى 2020 - أصلي', 'Toyota Camry 2018-2020 Outer Tail Light, Left (Genuine)', 'شمعات واسطبات', 'اسطب ركن خلفي يسار لتويوتا كامري 2018 إلى 2020.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2020
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Outer Tail Light, Left for Toyota Camry 2018-2020.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Camry 2018-2020
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8156133700 81561-33700 8156133700 اسطب ركن خلفي يسار تويوتا كامري 2018 الي 2020 - اصلي toyota camry 2018-2020 outer tail light, left (genuine) toyota اسطب ركن خلفي يسار لتويوتا كامري 2018 الي 2020. outer tail light, left for toyota camry 2018-2020. 2018 2019 2020 تويوتا كامري toyota camry 2018 2019 2020'),
  ('81591-33420', '8159133420', 'اسطب شنطة يسار تويوتا كامري 2018 إلى 2020 - أصلي', 'Toyota Camry 2018-2020 Trunk Lid Tail Light, Left (Genuine)', 'شمعات واسطبات', 'اسطب شنطة يسار لتويوتا كامري 2018 إلى 2020.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2020
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Trunk Lid Tail Light, Left for Toyota Camry 2018-2020.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Camry 2018-2020
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8159133420 81591-33420 8159133420 اسطب شنطه يسار تويوتا كامري 2018 الي 2020 - اصلي toyota camry 2018-2020 trunk lid tail light, left (genuine) toyota اسطب شنطه يسار لتويوتا كامري 2018 الي 2020. trunk lid tail light, left for toyota camry 2018-2020. 2018 2019 2020 تويوتا كامري toyota camry 2018 2019 2020'),
  ('81580-06410', '8158006410', 'اسطب ركن خلفي يمين تويوتا كامري 2011 إلى 2017 - أصلي', 'Toyota Camry 2011-2017 Outer Tail Light, Right (Genuine)', 'شمعات واسطبات', 'اسطب ركن خلفي يمين لتويوتا كامري 2011 إلى 2017.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2011 إلى 2017
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Outer Tail Light, Right for Toyota Camry 2011-2017.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Camry 2011-2017
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8158006410 81580-06410 8158006410 اسطب ركن خلفي يمين تويوتا كامري 2011 الي 2017 - اصلي toyota camry 2011-2017 outer tail light, right (genuine) toyota اسطب ركن خلفي يمين لتويوتا كامري 2011 الي 2017. outer tail light, right for toyota camry 2011-2017. 2011 2012 2013 2014 2015 2016 2017 تويوتا كامري toyota camry 2011 2012 2013 2014 2015 2016 2017'),
  ('81581-06400', '8158106400', 'اسطب شنطة يمين تويوتا كامري 2012 إلى 2017 - أصلي', 'Toyota Camry 2012-2017 Trunk Lid Tail Light, Right (Genuine)', 'شمعات واسطبات', 'اسطب شنطة يمين لتويوتا كامري 2012 إلى 2017.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2012 إلى 2017
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Trunk Lid Tail Light, Right for Toyota Camry 2012-2017.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Camry 2012-2017
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8158106400 81581-06400 8158106400 اسطب شنطه يمين تويوتا كامري 2012 الي 2017 - اصلي toyota camry 2012-2017 trunk lid tail light, right (genuine) toyota اسطب شنطه يمين لتويوتا كامري 2012 الي 2017. trunk lid tail light, right for toyota camry 2012-2017. 2012 2013 2014 2015 2016 2017 تويوتا كامري toyota camry 2012 2013 2014 2015 2016 2017'),
  ('81591-06400', '8159106400', 'اسطب شنطة يسار تويوتا كامري 2012 إلى 2017 - أصلي', 'Toyota Camry 2012-2017 Trunk Lid Tail Light, Left (Genuine)', 'شمعات واسطبات', 'اسطب شنطة يسار لتويوتا كامري 2012 إلى 2017.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2012 إلى 2017
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Trunk Lid Tail Light, Left for Toyota Camry 2012-2017.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Camry 2012-2017
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8159106400 81591-06400 8159106400 اسطب شنطه يسار تويوتا كامري 2012 الي 2017 - اصلي toyota camry 2012-2017 trunk lid tail light, left (genuine) toyota اسطب شنطه يسار لتويوتا كامري 2012 الي 2017. trunk lid tail light, left for toyota camry 2012-2017. 2012 2013 2014 2015 2016 2017 تويوتا كامري toyota camry 2012 2013 2014 2015 2016 2017'),
  ('81210-48051', '8121048051', 'كشاف ضباب يمين تويوتا كامري 2018 إلى 2024 - أصلي', 'Toyota Camry 2018-2024 Fog Light, Right (Genuine)', 'شمعات واسطبات', 'كشاف ضباب يمين لتويوتا كامري 2018 إلى 2024.

ينوّر قدام السيارة من تحت، ويفيدك في الضباب والغبار.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2024
• الكمية: كشاف واحد لجهة وحدة

قبل ما تطلب
• تأكد إن صدامك فيه مكان للكشاف
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Fog Light, Right for Toyota Camry 2018-2024.

Lights the road low in front of the car, useful in fog and dust.

Part details
• Models: Toyota Camry 2018-2024
• Quantity: One light, for one side

Before you order
• Make sure your bumper has a fog light opening
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8121048051 81210-48051 8121048051 كشاف ضباب يمين تويوتا كامري 2018 الي 2024 - اصلي toyota camry 2018-2024 fog light, right (genuine) toyota كشاف ضباب يمين لتويوتا كامري 2018 الي 2024. fog light, right for toyota camry 2018-2024. 2018 2019 2020 2021 2022 2023 2024 تويوتا كامري toyota camry 2018 2019 2020 2021 2022 2023 2024'),
  ('81220-48051', '8122048051', 'كشاف ضباب يسار تويوتا كامري 2018 إلى 2024 - أصلي', 'Toyota Camry 2018-2024 Fog Light, Left (Genuine)', 'شمعات واسطبات', 'كشاف ضباب يسار لتويوتا كامري 2018 إلى 2024.

ينوّر قدام السيارة من تحت، ويفيدك في الضباب والغبار.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2024
• الكمية: كشاف واحد لجهة وحدة

قبل ما تطلب
• تأكد إن صدامك فيه مكان للكشاف
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Fog Light, Left for Toyota Camry 2018-2024.

Lights the road low in front of the car, useful in fog and dust.

Part details
• Models: Toyota Camry 2018-2024
• Quantity: One light, for one side

Before you order
• Make sure your bumper has a fog light opening
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8122048051 81220-48051 8122048051 كشاف ضباب يسار تويوتا كامري 2018 الي 2024 - اصلي toyota camry 2018-2024 fog light, left (genuine) toyota كشاف ضباب يسار لتويوتا كامري 2018 الي 2024. fog light, left for toyota camry 2018-2024. 2018 2019 2020 2021 2022 2023 2024 تويوتا كامري toyota camry 2018 2019 2020 2021 2022 2023 2024'),
  ('81910-33030', '8191033030', 'عاكس صدام خلفي تويوتا كامري 2018 إلى 2024 - أصلي', 'Toyota Camry 2018-2024 Rear Bumper Reflector (Genuine)', 'شمعات واسطبات', 'عاكس صدام خلفي لتويوتا كامري 2018 إلى 2024.

يعكس نور السيارات اللي وراك عشان تبيّن بالليل.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2024
• الكمية: قطعة وحدة

قبل ما تطلب
• تأكد من الجهة قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Reflector for Toyota Camry 2018-2024.

Reflects the lights of cars behind you so you are seen at night.

Part details
• Models: Toyota Camry 2018-2024
• Quantity: One piece

Before you order
• Check the side before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8191033030 81910-33030 8191033030 عاكس صدام خلفي تويوتا كامري 2018 الي 2024 - اصلي toyota camry 2018-2024 rear bumper reflector (genuine) toyota عاكس صدام خلفي لتويوتا كامري 2018 الي 2024. rear bumper reflector for toyota camry 2018-2024. 2018 2019 2020 2021 2022 2023 2024 تويوتا كامري toyota camry 2018 2019 2020 2021 2022 2023 2024'),
  ('81920-33020', '8192033020', 'عاكس صدام خلفي يسار تويوتا كامري 2018 إلى 2020 - أصلي', 'Toyota Camry 2018-2020 Rear Bumper Reflector, Left (Genuine)', 'شمعات واسطبات', 'عاكس صدام خلفي يسار لتويوتا كامري 2018 إلى 2020.

يعكس نور السيارات اللي وراك عشان تبيّن بالليل.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2018 إلى 2020
• الكمية: قطعة وحدة

قبل ما تطلب
• تأكد من الجهة قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Reflector, Left for Toyota Camry 2018-2020.

Reflects the lights of cars behind you so you are seen at night.

Part details
• Models: Toyota Camry 2018-2020
• Quantity: One piece

Before you order
• Check the side before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8192033020 81920-33020 8192033020 عاكس صدام خلفي يسار تويوتا كامري 2018 الي 2020 - اصلي toyota camry 2018-2020 rear bumper reflector, left (genuine) toyota عاكس صدام خلفي يسار لتويوتا كامري 2018 الي 2020. rear bumper reflector, left for toyota camry 2018-2020. 2018 2019 2020 تويوتا كامري toyota camry 2018 2019 2020'),
  ('52712-33070', '5271233070', 'زيق كشاف يمين تويوتا كامري 2021 إلى 2023 - أصلي', 'Toyota Camry 2021-2023 Fog Light Trim, Right (Genuine)', 'شمعات واسطبات', 'زيق كشاف يمين لتويوتا كامري 2021 إلى 2023.

قطعة تشطيب ترجّع شكل السيارة مثل ما كان.

تفاصيل القطعة
• الموديلات: تويوتا كامري 2021 إلى 2023
• الكمية: قطعة وحدة

قبل ما تطلب
• تأكد من الفئة واللون قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Fog Light Trim, Right for Toyota Camry 2021-2023.

A finishing piece that restores the original look.

Part details
• Models: Toyota Camry 2021-2023
• Quantity: One piece

Before you order
• Check your trim level and colour before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5271233070 52712-33070 5271233070 زيق كشاف يمين تويوتا كامري 2021 الي 2023 - اصلي toyota camry 2021-2023 fog light trim, right (genuine) toyota زيق كشاف يمين لتويوتا كامري 2021 الي 2023. fog light trim, right for toyota camry 2021-2023. 2021 2022 2023 تويوتا كامري toyota camry 2021 2022 2023'),
  ('52119-F2941', '52119F2941', 'صدام أمامي تويوتا كورولا 2020 إلى 2024 - أصلي', 'Toyota Corolla 2020-2024 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كورولا 2020 إلى 2024.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2024
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Corolla 2020-2024.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2020-2024
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '52119f2941 52119-f2941 52119f2941 صدام امامي تويوتا كورولا 2020 الي 2024 - اصلي toyota corolla 2020-2024 front bumper cover (genuine) toyota صدام امامي لتويوتا كورولا 2020 الي 2024. front bumper cover for toyota corolla 2020-2024. 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2020 2021 2022 2023 2024'),
  ('52159-03901', '5215903901', 'صدام خلفي تويوتا كورولا 2014 إلى 2019 - أصلي', 'Toyota Corolla 2014-2019 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا كورولا 2014 إلى 2019.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2014 إلى 2019
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Corolla 2014-2019.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2014-2019
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5215903901 52159-03901 5215903901 صدام خلفي تويوتا كورولا 2014 الي 2019 - اصلي toyota corolla 2014-2019 rear bumper cover (genuine) toyota صدام خلفي لتويوتا كورولا 2014 الي 2019. rear bumper cover for toyota corolla 2014-2019. 2014 2015 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2014 2015 2016 2017 2018 2019'),
  ('52159-0X927', '521590X927', 'صدام خلفي تويوتا كورولا 2020 إلى 2024 - أصلي', 'Toyota Corolla 2020-2024 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا كورولا 2020 إلى 2024.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2024
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Corolla 2020-2024.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2020-2024
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '521590x927 52159-0x927 521590x927 صدام خلفي تويوتا كورولا 2020 الي 2024 - اصلي toyota corolla 2020-2024 rear bumper cover (genuine) toyota صدام خلفي لتويوتا كورولا 2020 الي 2024. rear bumper cover for toyota corolla 2020-2024. 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2020 2021 2022 2023 2024'),
  ('52119-03907', '5211903907', 'صدام أمامي تويوتا كورولا 2016 إلى 2019 - أصلي', 'Toyota Corolla 2016-2019 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كورولا 2016 إلى 2019.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2016 إلى 2019
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Corolla 2016-2019.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2016-2019
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211903907 52119-03907 5211903907 صدام امامي تويوتا كورولا 2016 الي 2019 - اصلي toyota corolla 2016-2019 front bumper cover (genuine) toyota صدام امامي لتويوتا كورولا 2016 الي 2019. front bumper cover for toyota corolla 2016-2019. 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2016 2017 2018 2019'),
  ('52119-12998', '5211912998', 'صدام أمامي تويوتا كورولا 2020 إلى 2024 - أصلي', 'Toyota Corolla 2020-2024 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كورولا 2020 إلى 2024.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2024
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Corolla 2020-2024.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2020-2024
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211912998 52119-12998 5211912998 صدام امامي تويوتا كورولا 2020 الي 2024 - اصلي toyota corolla 2020-2024 front bumper cover (genuine) toyota صدام امامي لتويوتا كورولا 2020 الي 2024. front bumper cover for toyota corolla 2020-2024. 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2020 2021 2022 2023 2024'),
  ('52119-12999', '5211912999', 'صدام أمامي تويوتا كورولا 2020 إلى 2024 - أصلي', 'Toyota Corolla 2020-2024 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كورولا 2020 إلى 2024.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2024
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Corolla 2020-2024.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2020-2024
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211912999 52119-12999 5211912999 صدام امامي تويوتا كورولا 2020 الي 2024 - اصلي toyota corolla 2020-2024 front bumper cover (genuine) toyota صدام امامي لتويوتا كورولا 2020 الي 2024. front bumper cover for toyota corolla 2020-2024. 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2020 2021 2022 2023 2024'),
  ('52119-03908', '5211903908', 'صدام أمامي تويوتا كورولا 2016 إلى 2019 - أصلي', 'Toyota Corolla 2016-2019 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كورولا 2016 إلى 2019.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2016 إلى 2019
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Corolla 2016-2019.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2016-2019
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211903908 52119-03908 5211903908 صدام امامي تويوتا كورولا 2016 الي 2019 - اصلي toyota corolla 2016-2019 front bumper cover (genuine) toyota صدام امامي لتويوتا كورولا 2016 الي 2019. front bumper cover for toyota corolla 2016-2019. 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2016 2017 2018 2019'),
  ('52119-F2922', '52119F2922', 'صدام أمامي تويوتا كورولا 2020 إلى 2024 - أصلي', 'Toyota Corolla 2020-2024 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كورولا 2020 إلى 2024.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2024
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Corolla 2020-2024.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2020-2024
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '52119f2922 52119-f2922 52119f2922 صدام امامي تويوتا كورولا 2020 الي 2024 - اصلي toyota corolla 2020-2024 front bumper cover (genuine) toyota صدام امامي لتويوتا كورولا 2020 الي 2024. front bumper cover for toyota corolla 2020-2024. 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2020 2021 2022 2023 2024'),
  ('52119-12994', '5211912994', 'صدام أمامي تويوتا كورولا 2019 إلى 2023 - أصلي', 'Toyota Corolla 2019-2023 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كورولا 2019 إلى 2023.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2019 إلى 2023
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Corolla 2019-2023.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2019-2023
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211912994 52119-12994 5211912994 صدام امامي تويوتا كورولا 2019 الي 2023 - اصلي toyota corolla 2019-2023 front bumper cover (genuine) toyota صدام امامي لتويوتا كورولا 2019 الي 2023. front bumper cover for toyota corolla 2019-2023. 2019 2020 2021 2022 2023 تويوتا كورولا toyota corolla 2019 2020 2021 2022 2023'),
  ('52119-F2921', '52119F2921', 'صدام أمامي تويوتا كورولا 2020 إلى 2024 - أصلي', 'Toyota Corolla 2020-2024 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كورولا 2020 إلى 2024.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2024
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Corolla 2020-2024.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2020-2024
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '52119f2921 52119-f2921 52119f2921 صدام امامي تويوتا كورولا 2020 الي 2024 - اصلي toyota corolla 2020-2024 front bumper cover (genuine) toyota صدام امامي لتويوتا كورولا 2020 الي 2024. front bumper cover for toyota corolla 2020-2024. 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2020 2021 2022 2023 2024'),
  ('52119-03906', '5211903906', 'صدام أمامي تويوتا كورولا 2014 إلى 2017 - أصلي', 'Toyota Corolla 2014-2017 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كورولا 2014 إلى 2017.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2014 إلى 2017
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Corolla 2014-2017.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2014-2017
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211903906 52119-03906 5211903906 صدام امامي تويوتا كورولا 2014 الي 2017 - اصلي toyota corolla 2014-2017 front bumper cover (genuine) toyota صدام امامي لتويوتا كورولا 2014 الي 2017. front bumper cover for toyota corolla 2014-2017. 2014 2015 2016 2017 تويوتا كورولا toyota corolla 2014 2015 2016 2017'),
  ('52159-12960', '5215912960', 'صدام خلفي تويوتا كورولا 2020 إلى 2024 - أصلي', 'Toyota Corolla 2020-2024 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا كورولا 2020 إلى 2024.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2024
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Corolla 2020-2024.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2020-2024
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5215912960 52159-12960 5215912960 صدام خلفي تويوتا كورولا 2020 الي 2024 - اصلي toyota corolla 2020-2024 rear bumper cover (genuine) toyota صدام خلفي لتويوتا كورولا 2020 الي 2024. rear bumper cover for toyota corolla 2020-2024. 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2020 2021 2022 2023 2024'),
  ('52119-03902', '5211903902', 'صدام أمامي تويوتا كورولا 2010 إلى 2013 - أصلي', 'Toyota Corolla 2010-2013 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كورولا 2010 إلى 2013.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2010 إلى 2013
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Corolla 2010-2013.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2010-2013
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211903902 52119-03902 5211903902 صدام امامي تويوتا كورولا 2010 الي 2013 - اصلي toyota corolla 2010-2013 front bumper cover (genuine) toyota صدام امامي لتويوتا كورولا 2010 الي 2013. front bumper cover for toyota corolla 2010-2013. 2010 2011 2012 2013 تويوتا كورولا toyota corolla 2010 2011 2012 2013'),
  ('52119-02990', '5211902990', 'صدام أمامي تويوتا كورولا 2009 إلى 2011 - أصلي', 'Toyota Corolla 2009-2011 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا كورولا 2009 إلى 2011.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2009 إلى 2011
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Corolla 2009-2011.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2009-2011
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211902990 52119-02990 5211902990 صدام امامي تويوتا كورولا 2009 الي 2011 - اصلي toyota corolla 2009-2011 front bumper cover (genuine) toyota صدام امامي لتويوتا كورولا 2009 الي 2011. front bumper cover for toyota corolla 2009-2011. 2009 2010 2011 تويوتا كورولا toyota corolla 2009 2010 2011'),
  ('52159-02977', '5215902977', 'صدام خلفي تويوتا كورولا 2010 إلى 2013 - أصلي', 'Toyota Corolla 2010-2013 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا كورولا 2010 إلى 2013.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2010 إلى 2013
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Corolla 2010-2013.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2010-2013
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5215902977 52159-02977 5215902977 صدام خلفي تويوتا كورولا 2010 الي 2013 - اصلي toyota corolla 2010-2013 rear bumper cover (genuine) toyota صدام خلفي لتويوتا كورولا 2010 الي 2013. rear bumper cover for toyota corolla 2010-2013. 2010 2011 2012 2013 تويوتا كورولا toyota corolla 2010 2011 2012 2013'),
  ('52159-12953', '5215912953', 'صدام خلفي تويوتا كورولا 2019 إلى 2024 - أصلي', 'Toyota Corolla 2019-2024 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا كورولا 2019 إلى 2024.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2019 إلى 2024
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Corolla 2019-2024.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2019-2024
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5215912953 52159-12953 5215912953 صدام خلفي تويوتا كورولا 2019 الي 2024 - اصلي toyota corolla 2019-2024 rear bumper cover (genuine) toyota صدام خلفي لتويوتا كورولا 2019 الي 2024. rear bumper cover for toyota corolla 2019-2024. 2019 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2019 2020 2021 2022 2023 2024'),
  ('52159-12962', '5215912962', 'صدام خلفي تويوتا كورولا 2019 إلى 2023 - أصلي', 'Toyota Corolla 2019-2023 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا كورولا 2019 إلى 2023.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2019 إلى 2023
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Corolla 2019-2023.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Corolla 2019-2023
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5215912962 52159-12962 5215912962 صدام خلفي تويوتا كورولا 2019 الي 2023 - اصلي toyota corolla 2019-2023 rear bumper cover (genuine) toyota صدام خلفي لتويوتا كورولا 2019 الي 2023. rear bumper cover for toyota corolla 2019-2023. 2019 2020 2021 2022 2023 تويوتا كورولا toyota corolla 2019 2020 2021 2022 2023'),
  ('81561-12A10', '8156112A10', 'اسطب ركن خلفي يسار تويوتا كورولا 2008 إلى 2010 - أصلي', 'Toyota Corolla 2008-2010 Outer Tail Light, Left (Genuine)', 'شمعات واسطبات', 'اسطب ركن خلفي يسار لتويوتا كورولا 2008 إلى 2010.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2008 إلى 2010
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Outer Tail Light, Left for Toyota Corolla 2008-2010.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Corolla 2008-2010
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8156112a10 81561-12a10 8156112a10 اسطب ركن خلفي يسار تويوتا كورولا 2008 الي 2010 - اصلي toyota corolla 2008-2010 outer tail light, left (genuine) toyota اسطب ركن خلفي يسار لتويوتا كورولا 2008 الي 2010. outer tail light, left for toyota corolla 2008-2010. 2008 2009 2010 تويوتا كورولا toyota corolla 2008 2009 2010'),
  ('81551-12A10', '8155112A10', 'اسطب ركن خلفي يمين تويوتا كورولا 2008 إلى 2010 - أصلي', 'Toyota Corolla 2008-2010 Outer Tail Light, Right (Genuine)', 'شمعات واسطبات', 'اسطب ركن خلفي يمين لتويوتا كورولا 2008 إلى 2010.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2008 إلى 2010
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Outer Tail Light, Right for Toyota Corolla 2008-2010.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Corolla 2008-2010
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8155112a10 81551-12a10 8155112a10 اسطب ركن خلفي يمين تويوتا كورولا 2008 الي 2010 - اصلي toyota corolla 2008-2010 outer tail light, right (genuine) toyota اسطب ركن خلفي يمين لتويوتا كورولا 2008 الي 2010. outer tail light, right for toyota corolla 2008-2010. 2008 2009 2010 تويوتا كورولا toyota corolla 2008 2009 2010'),
  ('81581-12180', '8158112180', 'اسطب شنطة يمين تويوتا كورولا 2011 إلى 2013 - أصلي', 'Toyota Corolla 2011-2013 Trunk Lid Tail Light, Right (Genuine)', 'شمعات واسطبات', 'اسطب شنطة يمين لتويوتا كورولا 2011 إلى 2013.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2011 إلى 2013
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Trunk Lid Tail Light, Right for Toyota Corolla 2011-2013.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Corolla 2011-2013
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8158112180 81581-12180 8158112180 اسطب شنطه يمين تويوتا كورولا 2011 الي 2013 - اصلي toyota corolla 2011-2013 trunk lid tail light, right (genuine) toyota اسطب شنطه يمين لتويوتا كورولا 2011 الي 2013. trunk lid tail light, right for toyota corolla 2011-2013. 2011 2012 2013 تويوتا كورولا toyota corolla 2011 2012 2013'),
  ('81591-12180', '8159112180', 'اسطب شنطة يسار تويوتا كورولا 2011 إلى 2013 - أصلي', 'Toyota Corolla 2011-2013 Trunk Lid Tail Light, Left (Genuine)', 'شمعات واسطبات', 'اسطب شنطة يسار لتويوتا كورولا 2011 إلى 2013.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2011 إلى 2013
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Trunk Lid Tail Light, Left for Toyota Corolla 2011-2013.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Corolla 2011-2013
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8159112180 81591-12180 8159112180 اسطب شنطه يسار تويوتا كورولا 2011 الي 2013 - اصلي toyota corolla 2011-2013 trunk lid tail light, left (genuine) toyota اسطب شنطه يسار لتويوتا كورولا 2011 الي 2013. trunk lid tail light, left for toyota corolla 2011-2013. 2011 2012 2013 تويوتا كورولا toyota corolla 2011 2012 2013'),
  ('81130-12B50', '8113012B50', 'شمعة أمامية يمين تويوتا كورولا 2008 إلى 2010 - أصلي', 'Toyota Corolla 2008-2010 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كورولا 2008 إلى 2010.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2008 إلى 2010
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Corolla 2008-2010.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2008-2010
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8113012b50 81130-12b50 8113012b50 شمعه اماميه يمين تويوتا كورولا 2008 الي 2010 - اصلي toyota corolla 2008-2010 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كورولا 2008 الي 2010. headlight, right for toyota corolla 2008-2010. 2008 2009 2010 تويوتا كورولا toyota corolla 2008 2009 2010'),
  ('81210-02130', '8121002130', 'كشاف ضباب أمامي يمين تويوتا كورولا 2010 إلى 2013 - أصلي', 'Toyota Corolla 2010-2013 Front Fog Light, Right (Genuine)', 'شمعات واسطبات', 'كشاف ضباب أمامي يمين لتويوتا كورولا 2010 إلى 2013.

ينوّر قدام السيارة من تحت، ويفيدك في الضباب والغبار.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2010 إلى 2013
• الكمية: كشاف واحد لجهة وحدة

قبل ما تطلب
• تأكد إن صدامك فيه مكان للكشاف
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fog Light, Right for Toyota Corolla 2010-2013.

Lights the road low in front of the car, useful in fog and dust.

Part details
• Models: Toyota Corolla 2010-2013
• Quantity: One light, for one side

Before you order
• Make sure your bumper has a fog light opening
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8121002130 81210-02130 8121002130 كشاف ضباب امامي يمين تويوتا كورولا 2010 الي 2013 - اصلي toyota corolla 2010-2013 front fog light, right (genuine) toyota كشاف ضباب امامي يمين لتويوتا كورولا 2010 الي 2013. front fog light, right for toyota corolla 2010-2013. 2010 2011 2012 2013 تويوتا كورولا toyota corolla 2010 2011 2012 2013'),
  ('81920-02120', '8192002120', 'عاكس صدام خلفي يسار تويوتا كورولا 2014 إلى 2019 - أصلي', 'Toyota Corolla 2014-2019 Rear Bumper Reflector, Left (Genuine)', 'شمعات واسطبات', 'عاكس صدام خلفي يسار لتويوتا كورولا 2014 إلى 2019.

يعكس نور السيارات اللي وراك عشان تبيّن بالليل.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2014 إلى 2019
• الكمية: قطعة وحدة

قبل ما تطلب
• تأكد من الجهة قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Reflector, Left for Toyota Corolla 2014-2019.

Reflects the lights of cars behind you so you are seen at night.

Part details
• Models: Toyota Corolla 2014-2019
• Quantity: One piece

Before you order
• Check the side before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8192002120 81920-02120 8192002120 عاكس صدام خلفي يسار تويوتا كورولا 2014 الي 2019 - اصلي toyota corolla 2014-2019 rear bumper reflector, left (genuine) toyota عاكس صدام خلفي يسار لتويوتا كورولا 2014 الي 2019. rear bumper reflector, left for toyota corolla 2014-2019. 2014 2015 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2014 2015 2016 2017 2018 2019'),
  ('04466-47110', '0446647110', 'فحمات خلفية تويوتا كورولا - أصلي', 'Toyota Corolla Rear Brake Pads (Genuine)', 'فرامل', 'فحمات خلفية لتويوتا كورولا.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات.

تفاصيل القطعة
• الموديلات: تأكد من السنة برقم الهيكل
• الكمية: طقم للعجلتين الخلفيتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن من ورا
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Toyota Corolla.

Press on the rear brake discs and help the car stop steadily.

Part details
• Models: confirm the year by VIN
• Quantity: One set for both rear wheels

Before you order
• Replace them if you hear squealing or metal grinding from the rear
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446647110 04466-47110 0446647110 فحمات خلفيه تويوتا كورولا - اصلي toyota corolla rear brake pads (genuine) toyota فحمات خلفيه لتويوتا كورولا. rear brake pads for toyota corolla.'),
  ('17801-21060', '1780121060', 'فلتر هواء تويوتا كورولا 2020 إلى 2024 - أصلي', 'Toyota Corolla 2020-2024 Engine Air Filter (Genuine)', 'فلاتر', 'فلتر هواء لتويوتا كورولا 2020 إلى 2024.

يمنع الغبار والرمل من دخول المكينة.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2024
• الكمية: فلتر واحد

قبل ما تطلب
• غيّره إذا صار غامق، أو بعد موجات الغبار
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Toyota Corolla 2020-2024.

Keeps dust and sand out of the engine.

Part details
• Models: Toyota Corolla 2020-2024
• Quantity: One filter

Before you order
• Replace it when it looks dark, or after dust storms
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '1780121060 17801-21060 1780121060 فلتر هواء تويوتا كورولا 2020 الي 2024 - اصلي toyota corolla 2020-2024 engine air filter (genuine) toyota فلتر هواء لتويوتا كورولا 2020 الي 2024. engine air filter for toyota corolla 2020-2024. 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2020 2021 2022 2023 2024'),
  ('35330-0W021', '353300W021', 'فلتر قير تويوتا كورولا 2008 إلى 2019 - أصلي', 'Toyota Corolla 2008-2019 Transmission Filter (Genuine)', 'فلاتر', 'فلتر قير لتويوتا كورولا 2008 إلى 2019.

يصفّي زيت القير من الشوائب.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2008 إلى 2019
• الكمية: فلتر واحد

قبل ما تطلب
• يتغير مع زيت القير
• تأكد من نوع القير في سيارتك
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Transmission Filter for Toyota Corolla 2008-2019.

Filters dirt out of the transmission fluid.

Part details
• Models: Toyota Corolla 2008-2019
• Quantity: One filter

Before you order
• Replace it with the transmission fluid
• Check your transmission type
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '353300w021 35330-0w021 353300w021 فلتر قير تويوتا كورولا 2008 الي 2019 - اصلي toyota corolla 2008-2019 transmission filter (genuine) toyota فلتر قير لتويوتا كورولا 2008 الي 2019. transmission filter for toyota corolla 2008-2019. 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019'),
  ('90916-02706', '9091602706', 'سير مكينة تويوتا كورولا 2014 إلى 2019 - أصلي', 'Toyota Corolla 2014-2019 Engine Belt (Genuine)', 'محرك', 'سير مكينة لتويوتا كورولا 2014 إلى 2019.

ينقل حركة المكينة للدينمو والملحقات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2014 إلى 2019
• الكمية: سير واحد

قبل ما تطلب
• غيّره إذا فيه تشققات أو يطلع صفير
• افحص الشداد معه
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Belt for Toyota Corolla 2014-2019.

Drives the alternator and accessories from the engine.

Part details
• Models: Toyota Corolla 2014-2019
• Quantity: One belt

Before you order
• Replace it if cracked or squealing
• Check the tensioner too
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '9091602706 90916-02706 9091602706 سير مكينه تويوتا كورولا 2014 الي 2019 - اصلي toyota corolla 2014-2019 engine belt (genuine) toyota سير مكينه لتويوتا كورولا 2014 الي 2019. engine belt for toyota corolla 2014-2019. 2014 2015 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2014 2015 2016 2017 2018 2019'),
  ('90916-02679', '9091602679', 'سير دينمو تويوتا كورولا 2010 إلى 2019 - أصلي', 'Toyota Corolla 2010-2019 Alternator Belt (Genuine)', 'محرك', 'سير دينمو لتويوتا كورولا 2010 إلى 2019.

ينقل حركة المكينة للدينمو والملحقات.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2010 إلى 2019
• الكمية: سير واحد

قبل ما تطلب
• غيّره إذا فيه تشققات أو يطلع صفير
• افحص الشداد معه
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Alternator Belt for Toyota Corolla 2010-2019.

Drives the alternator and accessories from the engine.

Part details
• Models: Toyota Corolla 2010-2019
• Quantity: One belt

Before you order
• Replace it if cracked or squealing
• Check the tensioner too
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '9091602679 90916-02679 9091602679 سير دينمو تويوتا كورولا 2010 الي 2019 - اصلي toyota corolla 2010-2019 alternator belt (genuine) toyota سير دينمو لتويوتا كورولا 2010 الي 2019. alternator belt for toyota corolla 2010-2019. 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019'),
  ('12204-37010', '1220437010', 'بلف بخار تويوتا كورولا 2011 إلى 2019 - أصلي', 'Toyota Corolla 2011-2019 PCV Valve (Genuine)', 'محرك', 'بلف بخار لتويوتا كورولا 2011 إلى 2019.

يصرّف أبخرة الزيت من المكينة ويرجعها للاحتراق.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2011 إلى 2019
• الكمية: بلف واحد

قبل ما تطلب
• غيّره إذا زاد نقص الزيت أو طلع تهريب من الجلود
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'PCV Valve for Toyota Corolla 2011-2019.

Vents oil vapour from the engine back into the intake.

Part details
• Models: Toyota Corolla 2011-2019
• Quantity: One valve

Before you order
• Replace it if oil use rises or gaskets start leaking
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '1220437010 12204-37010 1220437010 بلف بخار تويوتا كورولا 2011 الي 2019 - اصلي toyota corolla 2011-2019 pcv valve (genuine) toyota بلف بخار لتويوتا كورولا 2011 الي 2019. pcv valve for toyota corolla 2011-2019. 2011 2012 2013 2014 2015 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2011 2012 2013 2014 2015 2016 2017 2018 2019'),
  ('16620-0W093', '166200W093', 'شداد سير تويوتا كورولا 2008 إلى 2010 - أصلي', 'Toyota Corolla 2008-2010 Belt Tensioner (Genuine)', 'محرك', 'شداد سير لتويوتا كورولا 2008 إلى 2010.

يخلي السير مشدود بالقوة الصحيحة.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2008 إلى 2010
• الكمية: شداد واحد

قبل ما تطلب
• يفضّل يتغير مع السير
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Belt Tensioner for Toyota Corolla 2008-2010.

Keeps the belt at the right tension.

Part details
• Models: Toyota Corolla 2008-2010
• Quantity: One tensioner

Before you order
• Best replaced together with the belt
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '166200w093 16620-0w093 166200w093 شداد سير تويوتا كورولا 2008 الي 2010 - اصلي toyota corolla 2008-2010 belt tensioner (genuine) toyota شداد سير لتويوتا كورولا 2008 الي 2010. belt tensioner for toyota corolla 2008-2010. 2008 2009 2010 تويوتا كورولا toyota corolla 2008 2009 2010'),
  ('27060-37090', '2706037090', 'دينمو تويوتا كورولا 2011 إلى 2017 - أصلي', 'Toyota Corolla 2011-2017 Alternator (Genuine)', 'كهرباء وإشعال', 'دينمو لتويوتا كورولا 2011 إلى 2017.

يشحن البطارية ويغذّي كهرباء السيارة والمكينة شغالة.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2011 إلى 2017
• الكمية: دينمو واحد

قبل ما تطلب
• افحص البطارية والسير قبل ما تغيّر الدينمو
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Alternator for Toyota Corolla 2011-2017.

Charges the battery and powers the electrics while the engine runs.

Part details
• Models: Toyota Corolla 2011-2017
• Quantity: One alternator

Before you order
• Check the battery and belt first
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '2706037090 27060-37090 2706037090 دينمو تويوتا كورولا 2011 الي 2017 - اصلي toyota corolla 2011-2017 alternator (genuine) toyota دينمو لتويوتا كورولا 2011 الي 2017. alternator for toyota corolla 2011-2017. 2011 2012 2013 2014 2015 2016 2017 تويوتا كورولا toyota corolla 2011 2012 2013 2014 2015 2016 2017'),
  ('12371-22260', '1237122260', 'كرسي مكينة خلفي تويوتا كورولا 2008 إلى 2019 - أصلي', 'Toyota Corolla 2008-2019 Rear Engine Mount (Genuine)', 'محرك', 'كرسي مكينة خلفي لتويوتا كورولا 2008 إلى 2019.

يثبّت المكينة ويمنع اهتزازها يوصل للمقصورة.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2008 إلى 2019
• الكمية: كرسي واحد

قبل ما تطلب
• غيّره إذا زادت الرجّة والسيارة واقفة
• تأكد من نوع القير والمكينة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Engine Mount for Toyota Corolla 2008-2019.

Holds the engine and keeps its vibration out of the cabin.

Part details
• Models: Toyota Corolla 2008-2019
• Quantity: One mount

Before you order
• Replace it if vibration at idle increases
• Check your transmission and engine type
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '1237122260 12371-22260 1237122260 كرسي مكينه خلفي تويوتا كورولا 2008 الي 2019 - اصلي toyota corolla 2008-2019 rear engine mount (genuine) toyota كرسي مكينه خلفي لتويوتا كورولا 2008 الي 2019. rear engine mount for toyota corolla 2008-2019. 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019'),
  ('12361-22130', '1236122130', 'كرسي مكينة أمامي تويوتا كورولا 2008 إلى 2019 - أصلي', 'Toyota Corolla 2008-2019 Front Engine Mount (Genuine)', 'محرك', 'كرسي مكينة أمامي لتويوتا كورولا 2008 إلى 2019.

يثبّت المكينة ويمنع اهتزازها يوصل للمقصورة.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2008 إلى 2019
• الكمية: كرسي واحد

قبل ما تطلب
• غيّره إذا زادت الرجّة والسيارة واقفة
• تأكد من نوع القير والمكينة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Engine Mount for Toyota Corolla 2008-2019.

Holds the engine and keeps its vibration out of the cabin.

Part details
• Models: Toyota Corolla 2008-2019
• Quantity: One mount

Before you order
• Replace it if vibration at idle increases
• Check your transmission and engine type
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '1236122130 12361-22130 1236122130 كرسي مكينه امامي تويوتا كورولا 2008 الي 2019 - اصلي toyota corolla 2008-2019 front engine mount (genuine) toyota كرسي مكينه امامي لتويوتا كورولا 2008 الي 2019. front engine mount for toyota corolla 2008-2019. 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019'),
  ('81070-02S30', '8107002S30', 'شمعة أمامية يسار تويوتا كورولا 2020 إلى 2024 - أصلي', 'Toyota Corolla 2020-2024 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كورولا 2020 إلى 2024.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2024
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Corolla 2020-2024.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2020-2024
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8107002s30 81070-02s30 8107002s30 شمعه اماميه يسار تويوتا كورولا 2020 الي 2024 - اصلي toyota corolla 2020-2024 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كورولا 2020 الي 2024. headlight, left for toyota corolla 2020-2024. 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2020 2021 2022 2023 2024'),
  ('81110-02E60', '8111002E60', 'شمعة أمامية يمين تويوتا كورولا 2014 إلى 2017 - أصلي', 'Toyota Corolla 2014-2017 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كورولا 2014 إلى 2017.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2014 إلى 2017
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Corolla 2014-2017.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2014-2017
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111002e60 81110-02e60 8111002e60 شمعه اماميه يمين تويوتا كورولا 2014 الي 2017 - اصلي toyota corolla 2014-2017 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كورولا 2014 الي 2017. headlight, right for toyota corolla 2014-2017. 2014 2015 2016 2017 تويوتا كورولا toyota corolla 2014 2015 2016 2017'),
  ('81150-02E60', '8115002E60', 'شمعة أمامية يسار تويوتا كورولا 2014 إلى 2017 - أصلي', 'Toyota Corolla 2014-2017 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كورولا 2014 إلى 2017.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2014 إلى 2017
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Corolla 2014-2017.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2014-2017
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115002e60 81150-02e60 8115002e60 شمعه اماميه يسار تويوتا كورولا 2014 الي 2017 - اصلي toyota corolla 2014-2017 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كورولا 2014 الي 2017. headlight, left for toyota corolla 2014-2017. 2014 2015 2016 2017 تويوتا كورولا toyota corolla 2014 2015 2016 2017'),
  ('81150-02S50', '8115002S50', 'شمعة أمامية يسار تويوتا كورولا 2020 إلى 2023 - أصلي', 'Toyota Corolla 2020-2023 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كورولا 2020 إلى 2023.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2023
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Corolla 2020-2023.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2020-2023
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115002s50 81150-02s50 8115002s50 شمعه اماميه يسار تويوتا كورولا 2020 الي 2023 - اصلي toyota corolla 2020-2023 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كورولا 2020 الي 2023. headlight, left for toyota corolla 2020-2023. 2020 2021 2022 2023 تويوتا كورولا toyota corolla 2020 2021 2022 2023'),
  ('81170-12L00', '8117012L00', 'شمعة أمامية يسار تويوتا كورولا 2019 إلى 2024 - أصلي', 'Toyota Corolla 2019-2024 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كورولا 2019 إلى 2024.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2019 إلى 2024
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Corolla 2019-2024.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2019-2024
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8117012l00 81170-12l00 8117012l00 شمعه اماميه يسار تويوتا كورولا 2019 الي 2024 - اصلي toyota corolla 2019-2024 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كورولا 2019 الي 2024. headlight, left for toyota corolla 2019-2024. 2019 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2019 2020 2021 2022 2023 2024'),
  ('81130-12L00', '8113012L00', 'شمعة أمامية يمين تويوتا كورولا 2019 إلى 2024 - أصلي', 'Toyota Corolla 2019-2024 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كورولا 2019 إلى 2024.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2019 إلى 2024
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Corolla 2019-2024.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2019-2024
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8113012l00 81130-12l00 8113012l00 شمعه اماميه يمين تويوتا كورولا 2019 الي 2024 - اصلي toyota corolla 2019-2024 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كورولا 2019 الي 2024. headlight, right for toyota corolla 2019-2024. 2019 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2019 2020 2021 2022 2023 2024'),
  ('81110-02M90', '8111002M90', 'شمعة أمامية يمين تويوتا كورولا 2016 إلى 2019 - أصلي', 'Toyota Corolla 2016-2019 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كورولا 2016 إلى 2019.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2016 إلى 2019
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Corolla 2016-2019.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2016-2019
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111002m90 81110-02m90 8111002m90 شمعه اماميه يمين تويوتا كورولا 2016 الي 2019 - اصلي toyota corolla 2016-2019 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كورولا 2016 الي 2019. headlight, right for toyota corolla 2016-2019. 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2016 2017 2018 2019'),
  ('81150-02M70', '8115002M70', 'شمعة أمامية يسار تويوتا كورولا 2016 إلى 2019 - أصلي', 'Toyota Corolla 2016-2019 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كورولا 2016 إلى 2019.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2016 إلى 2019
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Corolla 2016-2019.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2016-2019
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115002m70 81150-02m70 8115002m70 شمعه اماميه يسار تويوتا كورولا 2016 الي 2019 - اصلي toyota corolla 2016-2019 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كورولا 2016 الي 2019. headlight, left for toyota corolla 2016-2019. 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2016 2017 2018 2019'),
  ('81150-02U60', '8115002U60', 'شمعة أمامية يسار تويوتا كورولا 2022 إلى 2024 - أصلي', 'Toyota Corolla 2022-2024 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا كورولا 2022 إلى 2024.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2022 إلى 2024
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Corolla 2022-2024.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2022-2024
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8115002u60 81150-02u60 8115002u60 شمعه اماميه يسار تويوتا كورولا 2022 الي 2024 - اصلي toyota corolla 2022-2024 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا كورولا 2022 الي 2024. headlight, left for toyota corolla 2022-2024. 2022 2023 2024 تويوتا كورولا toyota corolla 2022 2023 2024'),
  ('81110-02S50', '8111002S50', 'شمعة أمامية يمين تويوتا كورولا 2020 إلى 2023 - أصلي', 'Toyota Corolla 2020-2023 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كورولا 2020 إلى 2023.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2023
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Corolla 2020-2023.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2020-2023
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111002s50 81110-02s50 8111002s50 شمعه اماميه يمين تويوتا كورولا 2020 الي 2023 - اصلي toyota corolla 2020-2023 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كورولا 2020 الي 2023. headlight, right for toyota corolla 2020-2023. 2020 2021 2022 2023 تويوتا كورولا toyota corolla 2020 2021 2022 2023'),
  ('81110-02M70', '8111002M70', 'شمعة أمامية يمين تويوتا كورولا 2016 إلى 2019 - أصلي', 'Toyota Corolla 2016-2019 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا كورولا 2016 إلى 2019.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2016 إلى 2019
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Corolla 2016-2019.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Corolla 2016-2019
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8111002m70 81110-02m70 8111002m70 شمعه اماميه يمين تويوتا كورولا 2016 الي 2019 - اصلي toyota corolla 2016-2019 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا كورولا 2016 الي 2019. headlight, right for toyota corolla 2016-2019. 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2016 2017 2018 2019'),
  ('53301-02480', '5330102480', 'كبوت تويوتا كورولا 2020 إلى 2024 - أصلي', 'Toyota Corolla 2020-2024 Hood (Genuine)', 'كبوت ورفارف', 'كبوت لتويوتا كورولا 2020 إلى 2024.

غطاء حوض المكينة.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2024
• الكمية: كبوت واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• الشحن يحتاج تغليف خاص بسبب حجمه
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Hood for Toyota Corolla 2020-2024.

The cover over the engine bay.

Part details
• Models: Toyota Corolla 2020-2024
• Quantity: One hood

Before you order
• Needs painting in your car’s colour before fitting
• Needs special packing because of its size
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5330102480 53301-02480 5330102480 كبوت تويوتا كورولا 2020 الي 2024 - اصلي toyota corolla 2020-2024 hood (genuine) toyota كبوت لتويوتا كورولا 2020 الي 2024. hood for toyota corolla 2020-2024. 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2020 2021 2022 2023 2024'),
  ('53301-02270', '5330102270', 'كبوت تويوتا كورولا 2014 إلى 2019 - أصلي', 'Toyota Corolla 2014-2019 Hood (Genuine)', 'كبوت ورفارف', 'كبوت لتويوتا كورولا 2014 إلى 2019.

غطاء حوض المكينة.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2014 إلى 2019
• الكمية: كبوت واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• الشحن يحتاج تغليف خاص بسبب حجمه
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Hood for Toyota Corolla 2014-2019.

The cover over the engine bay.

Part details
• Models: Toyota Corolla 2014-2019
• Quantity: One hood

Before you order
• Needs painting in your car’s colour before fitting
• Needs special packing because of its size
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5330102270 53301-02270 5330102270 كبوت تويوتا كورولا 2014 الي 2019 - اصلي toyota corolla 2014-2019 hood (genuine) toyota كبوت لتويوتا كورولا 2014 الي 2019. hood for toyota corolla 2014-2019. 2014 2015 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2014 2015 2016 2017 2018 2019'),
  ('53301-12B70', '5330112B70', 'كبوت تويوتا كورولا 2020 إلى 2024 - أصلي', 'Toyota Corolla 2020-2024 Hood (Genuine)', 'كبوت ورفارف', 'كبوت لتويوتا كورولا 2020 إلى 2024.

غطاء حوض المكينة.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2020 إلى 2024
• الكمية: كبوت واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• الشحن يحتاج تغليف خاص بسبب حجمه
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Hood for Toyota Corolla 2020-2024.

The cover over the engine bay.

Part details
• Models: Toyota Corolla 2020-2024
• Quantity: One hood

Before you order
• Needs painting in your car’s colour before fitting
• Needs special packing because of its size
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5330112b70 53301-12b70 5330112b70 كبوت تويوتا كورولا 2020 الي 2024 - اصلي toyota corolla 2020-2024 hood (genuine) toyota كبوت لتويوتا كورولا 2020 الي 2024. hood for toyota corolla 2020-2024. 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2020 2021 2022 2023 2024'),
  ('53301-02210', '5330102210', 'كبوت تويوتا كورولا 2009 إلى 2013 - أصلي', 'Toyota Corolla 2009-2013 Hood (Genuine)', 'كبوت ورفارف', 'كبوت لتويوتا كورولا 2009 إلى 2013.

غطاء حوض المكينة.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2009 إلى 2013
• الكمية: كبوت واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• الشحن يحتاج تغليف خاص بسبب حجمه
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Hood for Toyota Corolla 2009-2013.

The cover over the engine bay.

Part details
• Models: Toyota Corolla 2009-2013
• Quantity: One hood

Before you order
• Needs painting in your car’s colour before fitting
• Needs special packing because of its size
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5330102210 53301-02210 5330102210 كبوت تويوتا كورولا 2009 الي 2013 - اصلي toyota corolla 2009-2013 hood (genuine) toyota كبوت لتويوتا كورولا 2009 الي 2013. hood for toyota corolla 2009-2013. 2009 2010 2011 2012 2013 تويوتا كورولا toyota corolla 2009 2010 2011 2012 2013'),
  ('53301-12B50', '5330112B50', 'كبوت تويوتا كورولا 2019 إلى 2022 - أصلي', 'Toyota Corolla 2019-2022 Hood (Genuine)', 'كبوت ورفارف', 'كبوت لتويوتا كورولا 2019 إلى 2022.

غطاء حوض المكينة.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2019 إلى 2022
• الكمية: كبوت واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• الشحن يحتاج تغليف خاص بسبب حجمه
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Hood for Toyota Corolla 2019-2022.

The cover over the engine bay.

Part details
• Models: Toyota Corolla 2019-2022
• Quantity: One hood

Before you order
• Needs painting in your car’s colour before fitting
• Needs special packing because of its size
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5330112b50 53301-12b50 5330112b50 كبوت تويوتا كورولا 2019 الي 2022 - اصلي toyota corolla 2019-2022 hood (genuine) toyota كبوت لتويوتا كورولا 2019 الي 2022. hood for toyota corolla 2019-2022. 2019 2020 2021 2022 تويوتا كورولا toyota corolla 2019 2020 2021 2022'),
  ('53802-02170', '5380202170', 'رفرف أمامي يسار تويوتا كورولا 2014 إلى 2019 - أصلي', 'Toyota Corolla 2014-2019 Front Fender, Left (Genuine)', 'كبوت ورفارف', 'رفرف أمامي يسار لتويوتا كورولا 2014 إلى 2019.

الصاجة اللي فوق العجلة الأمامية، بين الصدام والباب.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2014 إلى 2019
• الكمية: رفرف واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحة الإشارة إذا كانت موجودة في رفرفك
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender, Left for Toyota Corolla 2014-2019.

The body panel over the front wheel, between the bumper and the door.

Part details
• Models: Toyota Corolla 2014-2019
• Quantity: One fender

Before you order
• Needs painting in your car’s colour before fitting
• Check for a side-marker opening if yours has one
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5380202170 53802-02170 5380202170 رفرف امامي يسار تويوتا كورولا 2014 الي 2019 - اصلي toyota corolla 2014-2019 front fender, left (genuine) toyota رفرف امامي يسار لتويوتا كورولا 2014 الي 2019. front fender, left for toyota corolla 2014-2019. 2014 2015 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2014 2015 2016 2017 2018 2019'),
  ('53801-02180', '5380102180', 'رفرف أمامي يمين تويوتا كورولا 2014 إلى 2019 - أصلي', 'Toyota Corolla 2014-2019 Front Fender, Right (Genuine)', 'كبوت ورفارف', 'رفرف أمامي يمين لتويوتا كورولا 2014 إلى 2019.

الصاجة اللي فوق العجلة الأمامية، بين الصدام والباب.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2014 إلى 2019
• الكمية: رفرف واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحة الإشارة إذا كانت موجودة في رفرفك
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender, Right for Toyota Corolla 2014-2019.

The body panel over the front wheel, between the bumper and the door.

Part details
• Models: Toyota Corolla 2014-2019
• Quantity: One fender

Before you order
• Needs painting in your car’s colour before fitting
• Check for a side-marker opening if yours has one
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5380102180 53801-02180 5380102180 رفرف امامي يمين تويوتا كورولا 2014 الي 2019 - اصلي toyota corolla 2014-2019 front fender, right (genuine) toyota رفرف امامي يمين لتويوتا كورولا 2014 الي 2019. front fender, right for toyota corolla 2014-2019. 2014 2015 2016 2017 2018 2019 تويوتا كورولا toyota corolla 2014 2015 2016 2017 2018 2019'),
  ('53801-02170', '5380102170', 'رفرف أمامي يمين تويوتا كورولا 2019 إلى 2024 - أصلي', 'Toyota Corolla 2019-2024 Front Fender, Right (Genuine)', 'كبوت ورفارف', 'رفرف أمامي يمين لتويوتا كورولا 2019 إلى 2024.

الصاجة اللي فوق العجلة الأمامية، بين الصدام والباب.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2019 إلى 2024
• الكمية: رفرف واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحة الإشارة إذا كانت موجودة في رفرفك
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender, Right for Toyota Corolla 2019-2024.

The body panel over the front wheel, between the bumper and the door.

Part details
• Models: Toyota Corolla 2019-2024
• Quantity: One fender

Before you order
• Needs painting in your car’s colour before fitting
• Check for a side-marker opening if yours has one
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5380102170 53801-02170 5380102170 رفرف امامي يمين تويوتا كورولا 2019 الي 2024 - اصلي toyota corolla 2019-2024 front fender, right (genuine) toyota رفرف امامي يمين لتويوتا كورولا 2019 الي 2024. front fender, right for toyota corolla 2019-2024. 2019 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2019 2020 2021 2022 2023 2024'),
  ('53802-02260', '5380202260', 'رفرف أمامي يسار تويوتا كورولا 2019 إلى 2024 - أصلي', 'Toyota Corolla 2019-2024 Front Fender, Left (Genuine)', 'كبوت ورفارف', 'رفرف أمامي يسار لتويوتا كورولا 2019 إلى 2024.

الصاجة اللي فوق العجلة الأمامية، بين الصدام والباب.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2019 إلى 2024
• الكمية: رفرف واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحة الإشارة إذا كانت موجودة في رفرفك
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender, Left for Toyota Corolla 2019-2024.

The body panel over the front wheel, between the bumper and the door.

Part details
• Models: Toyota Corolla 2019-2024
• Quantity: One fender

Before you order
• Needs painting in your car’s colour before fitting
• Check for a side-marker opening if yours has one
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5380202260 53802-02260 5380202260 رفرف امامي يسار تويوتا كورولا 2019 الي 2024 - اصلي toyota corolla 2019-2024 front fender, left (genuine) toyota رفرف امامي يسار لتويوتا كورولا 2019 الي 2024. front fender, left for toyota corolla 2019-2024. 2019 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2019 2020 2021 2022 2023 2024'),
  ('53801-12B10', '5380112B10', 'رفرف أمامي يمين تويوتا كورولا 2019 إلى 2024 - أصلي', 'Toyota Corolla 2019-2024 Front Fender, Right (Genuine)', 'كبوت ورفارف', 'رفرف أمامي يمين لتويوتا كورولا 2019 إلى 2024.

الصاجة اللي فوق العجلة الأمامية، بين الصدام والباب.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2019 إلى 2024
• الكمية: رفرف واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحة الإشارة إذا كانت موجودة في رفرفك
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender, Right for Toyota Corolla 2019-2024.

The body panel over the front wheel, between the bumper and the door.

Part details
• Models: Toyota Corolla 2019-2024
• Quantity: One fender

Before you order
• Needs painting in your car’s colour before fitting
• Check for a side-marker opening if yours has one
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5380112b10 53801-12b10 5380112b10 رفرف امامي يمين تويوتا كورولا 2019 الي 2024 - اصلي toyota corolla 2019-2024 front fender, right (genuine) toyota رفرف امامي يمين لتويوتا كورولا 2019 الي 2024. front fender, right for toyota corolla 2019-2024. 2019 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2019 2020 2021 2022 2023 2024'),
  ('53802-12B10', '5380212B10', 'رفرف أمامي يسار تويوتا كورولا 2019 إلى 2024 - أصلي', 'Toyota Corolla 2019-2024 Front Fender, Left (Genuine)', 'كبوت ورفارف', 'رفرف أمامي يسار لتويوتا كورولا 2019 إلى 2024.

الصاجة اللي فوق العجلة الأمامية، بين الصدام والباب.

تفاصيل القطعة
• الموديلات: تويوتا كورولا 2019 إلى 2024
• الكمية: رفرف واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحة الإشارة إذا كانت موجودة في رفرفك
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender, Left for Toyota Corolla 2019-2024.

The body panel over the front wheel, between the bumper and the door.

Part details
• Models: Toyota Corolla 2019-2024
• Quantity: One fender

Before you order
• Needs painting in your car’s colour before fitting
• Check for a side-marker opening if yours has one
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5380212b10 53802-12b10 5380212b10 رفرف امامي يسار تويوتا كورولا 2019 الي 2024 - اصلي toyota corolla 2019-2024 front fender, left (genuine) toyota رفرف امامي يسار لتويوتا كورولا 2019 الي 2024. front fender, left for toyota corolla 2019-2024. 2019 2020 2021 2022 2023 2024 تويوتا كورولا toyota corolla 2019 2020 2021 2022 2023 2024'),
  ('52119-52934', '5211952934', 'صدام أمامي تويوتا يارس 2012 - أصلي', 'Toyota Yaris 2012 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا يارس 2012.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Yaris 2012.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Yaris 2012
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211952934 52119-52934 5211952934 صدام امامي تويوتا يارس 2012 - اصلي toyota yaris 2012 front bumper cover (genuine) toyota صدام امامي لتويوتا يارس 2012. front bumper cover for toyota yaris 2012. تويوتا يارس toyota yaris 2012'),
  ('52119-52965', '5211952965', 'صدام أمامي تويوتا يارس 2012 - أصلي', 'Toyota Yaris 2012 Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا يارس 2012.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Yaris 2012.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Yaris 2012
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5211952965 52119-52965 5211952965 صدام امامي تويوتا يارس 2012 - اصلي toyota yaris 2012 front bumper cover (genuine) toyota صدام امامي لتويوتا يارس 2012. front bumper cover for toyota yaris 2012. تويوتا يارس toyota yaris 2012'),
  ('52159-52929', '5215952929', 'صدام خلفي تويوتا يارس 2012 - أصلي', 'Toyota Yaris 2012 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا يارس 2012.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Yaris 2012.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Yaris 2012
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5215952929 52159-52929 5215952929 صدام خلفي تويوتا يارس 2012 - اصلي toyota yaris 2012 rear bumper cover (genuine) toyota صدام خلفي لتويوتا يارس 2012. rear bumper cover for toyota yaris 2012. تويوتا يارس toyota yaris 2012'),
  ('52159-52967', '5215952967', 'صدام خلفي تويوتا يارس 2012 - أصلي', 'Toyota Yaris 2012 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا يارس 2012.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Yaris 2012.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Yaris 2012
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5215952967 52159-52967 5215952967 صدام خلفي تويوتا يارس 2012 - اصلي toyota yaris 2012 rear bumper cover (genuine) toyota صدام خلفي لتويوتا يارس 2012. rear bumper cover for toyota yaris 2012. تويوتا يارس toyota yaris 2012'),
  ('52159-52966', '5215952966', 'صدام خلفي تويوتا يارس 2012 - أصلي', 'Toyota Yaris 2012 Rear Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام خلفي لتويوتا يارس 2012.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Bumper Cover for Toyota Yaris 2012.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: Toyota Yaris 2012
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5215952966 52159-52966 5215952966 صدام خلفي تويوتا يارس 2012 - اصلي toyota yaris 2012 rear bumper cover (genuine) toyota صدام خلفي لتويوتا يارس 2012. rear bumper cover for toyota yaris 2012. تويوتا يارس toyota yaris 2012'),
  ('52119-0U933', '521190U933', 'صدام أمامي تويوتا يارس - أصلي', 'Toyota Yaris Front Bumper Cover (Genuine)', 'صدامات وشبوك', 'صدام أمامي لتويوتا يارس.

الغلاف الخارجي للصدام. يحمي مقدمة السيارة أو مؤخرتها ويشيل الشبك والكشافات.

تفاصيل القطعة
• الموديلات: تأكد من السنة برقم الهيكل
• الكمية: صدام واحد (الغلاف فقط)

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحات الحساسات والكشافات والكاميرا، لأنها تختلف بين الفئات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Bumper Cover for Toyota Yaris.

The outer bumper cover. It protects the front or rear of the car and holds the grille and lights.

Part details
• Models: confirm the year by VIN
• Quantity: One bumper cover only

Before you order
• Needs painting in your car’s colour before fitting
• Check the openings for sensors, fog lights and camera: they differ between trims
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '521190u933 52119-0u933 521190u933 صدام امامي تويوتا يارس - اصلي toyota yaris front bumper cover (genuine) toyota صدام امامي لتويوتا يارس. front bumper cover for toyota yaris.'),
  ('81130-52790', '8113052790', 'شمعة أمامية يمين تويوتا يارس - أصلي', 'Toyota Yaris Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا يارس.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تأكد من السنة برقم الهيكل
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Yaris.

The headlight: lights the road and makes you visible.

Part details
• Models: confirm the year by VIN
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8113052790 81130-52790 8113052790 شمعه اماميه يمين تويوتا يارس - اصلي toyota yaris headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا يارس. headlight, right for toyota yaris.'),
  ('04465-0D160', '044650D160', 'فحمات أمامية تويوتا يارس - أصلي', 'Toyota Yaris Front Brake Pads (Genuine)', 'فرامل', 'فحمات أمامية لتويوتا يارس.

تضغط على الهوب الأمامي وتوقف السيارة. إذا خلصت، مسافة الوقوف تطول والهوب يتلف.

تفاصيل القطعة
• الموديلات: تأكد من السنة برقم الهيكل
• الكمية: طقم للعجلتين الأماميتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن وقت الفرملة
• افحص الهوبات معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Toyota Yaris.

Press on the front brake discs to stop the car. Worn pads mean longer stopping distances and damaged discs.

Part details
• Models: confirm the year by VIN
• Quantity: One set for both front wheels

Before you order
• Replace them if you hear squealing or metal grinding when braking
• Check the discs too
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '044650d160 04465-0d160 044650d160 فحمات اماميه تويوتا يارس - اصلي toyota yaris front brake pads (genuine) toyota فحمات اماميه لتويوتا يارس. front brake pads for toyota yaris.'),
  ('04465-52310', '0446552310', 'فحمات أمامية تويوتا يارس 2012 إلى 2018 - أصلي', 'Toyota Yaris 2012-2018 Front Brake Pads (Genuine)', 'فرامل', 'فحمات أمامية لتويوتا يارس 2012 إلى 2018.

تضغط على الهوب الأمامي وتوقف السيارة. إذا خلصت، مسافة الوقوف تطول والهوب يتلف.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012 إلى 2018
• الكمية: طقم للعجلتين الأماميتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن وقت الفرملة
• افحص الهوبات معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Toyota Yaris 2012-2018.

Press on the front brake discs to stop the car. Worn pads mean longer stopping distances and damaged discs.

Part details
• Models: Toyota Yaris 2012-2018
• Quantity: One set for both front wheels

Before you order
• Replace them if you hear squealing or metal grinding when braking
• Check the discs too
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446552310 04465-52310 0446552310 فحمات اماميه تويوتا يارس 2012 الي 2018 - اصلي toyota yaris 2012-2018 front brake pads (genuine) toyota فحمات اماميه لتويوتا يارس 2012 الي 2018. front brake pads for toyota yaris 2012-2018. 2012 2013 2014 2015 2016 2017 2018 تويوتا يارس toyota yaris 2012 2013 2014 2015 2016 2017 2018'),
  ('04466-52170', '0446652170', 'فحمات خلفية تويوتا يارس 2012 إلى 2018 - أصلي', 'Toyota Yaris 2012-2018 Rear Brake Pads (Genuine)', 'فرامل', 'فحمات خلفية لتويوتا يارس 2012 إلى 2018.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012 إلى 2018
• الكمية: طقم للعجلتين الخلفيتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن من ورا
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Toyota Yaris 2012-2018.

Press on the rear brake discs and help the car stop steadily.

Part details
• Models: Toyota Yaris 2012-2018
• Quantity: One set for both rear wheels

Before you order
• Replace them if you hear squealing or metal grinding from the rear
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446652170 04466-52170 0446652170 فحمات خلفيه تويوتا يارس 2012 الي 2018 - اصلي toyota yaris 2012-2018 rear brake pads (genuine) toyota فحمات خلفيه لتويوتا يارس 2012 الي 2018. rear brake pads for toyota yaris 2012-2018. 2012 2013 2014 2015 2016 2017 2018 تويوتا يارس toyota yaris 2012 2013 2014 2015 2016 2017 2018'),
  ('04466-52141', '0446652141', 'فحمات خلفية تويوتا يارس 2012 إلى 2014 - أصلي', 'Toyota Yaris 2012-2014 Rear Brake Pads (Genuine)', 'فرامل', 'فحمات خلفية لتويوتا يارس 2012 إلى 2014.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012 إلى 2014
• الكمية: طقم للعجلتين الخلفيتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن من ورا
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Toyota Yaris 2012-2014.

Press on the rear brake discs and help the car stop steadily.

Part details
• Models: Toyota Yaris 2012-2014
• Quantity: One set for both rear wheels

Before you order
• Replace them if you hear squealing or metal grinding from the rear
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446652141 04466-52141 0446652141 فحمات خلفيه تويوتا يارس 2012 الي 2014 - اصلي toyota yaris 2012-2014 rear brake pads (genuine) toyota فحمات خلفيه لتويوتا يارس 2012 الي 2014. rear brake pads for toyota yaris 2012-2014. 2012 2013 2014 تويوتا يارس toyota yaris 2012 2013 2014'),
  ('17801-0Y040', '178010Y040', 'فلتر هواء تويوتا يارس 2014 إلى 2022 - أصلي', 'Toyota Yaris 2014-2022 Engine Air Filter (Genuine)', 'فلاتر', 'فلتر هواء لتويوتا يارس 2014 إلى 2022.

يمنع الغبار والرمل من دخول المكينة.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2014 إلى 2022
• الكمية: فلتر واحد

قبل ما تطلب
• غيّره إذا صار غامق، أو بعد موجات الغبار
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Toyota Yaris 2014-2022.

Keeps dust and sand out of the engine.

Part details
• Models: Toyota Yaris 2014-2022
• Quantity: One filter

Before you order
• Replace it when it looks dark, or after dust storms
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '178010y040 17801-0y040 178010y040 فلتر هواء تويوتا يارس 2014 الي 2022 - اصلي toyota yaris 2014-2022 engine air filter (genuine) toyota فلتر هواء لتويوتا يارس 2014 الي 2022. engine air filter for toyota yaris 2014-2022. 2014 2015 2016 2017 2018 2019 2020 2021 2022 تويوتا يارس toyota yaris 2014 2015 2016 2017 2018 2019 2020 2021 2022'),
  ('15601-BZ030', '15601BZ030', 'فلتر زيت تويوتا يارس 2023 إلى 2026 - أصلي', 'Toyota Yaris 2023-2026 Oil Filter (Genuine)', 'فلاتر', 'فلتر زيت لتويوتا يارس 2023 إلى 2026.

يصفّي زيت المكينة من الشوائب.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2023 إلى 2026
• الكمية: فلتر واحد

قبل ما تطلب
• يتغير مع كل تغيير زيت
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oil Filter for Toyota Yaris 2023-2026.

Filters dirt out of the engine oil.

Part details
• Models: Toyota Yaris 2023-2026
• Quantity: One filter

Before you order
• Replace it with every oil change
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '15601bz030 15601-bz030 15601bz030 فلتر زيت تويوتا يارس 2023 الي 2026 - اصلي toyota yaris 2023-2026 oil filter (genuine) toyota فلتر زيت لتويوتا يارس 2023 الي 2026. oil filter for toyota yaris 2023-2026. 2023 2024 2025 2026 تويوتا يارس toyota yaris 2023 2024 2025 2026'),
  ('90916-T2047', '90916T2047', 'سير مكينة تويوتا يارس 2018 إلى 2022 - أصلي', 'Toyota Yaris 2018-2022 Engine Belt (Genuine)', 'محرك', 'سير مكينة لتويوتا يارس 2018 إلى 2022.

ينقل حركة المكينة للدينمو والملحقات.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2018 إلى 2022
• الكمية: سير واحد

قبل ما تطلب
• غيّره إذا فيه تشققات أو يطلع صفير
• افحص الشداد معه
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Belt for Toyota Yaris 2018-2022.

Drives the alternator and accessories from the engine.

Part details
• Models: Toyota Yaris 2018-2022
• Quantity: One belt

Before you order
• Replace it if cracked or squealing
• Check the tensioner too
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '90916t2047 90916-t2047 90916t2047 سير مكينه تويوتا يارس 2018 الي 2022 - اصلي toyota yaris 2018-2022 engine belt (genuine) toyota سير مكينه لتويوتا يارس 2018 الي 2022. engine belt for toyota yaris 2018-2022. 2018 2019 2020 2021 2022 تويوتا يارس toyota yaris 2018 2019 2020 2021 2022'),
  ('77024-52171', '7702452171', 'صفاية بنزين تويوتا يارس 2009 إلى 2013 - أصلي', 'Toyota Yaris 2009-2013 Fuel Filter (Genuine)', 'فلاتر', 'صفاية بنزين لتويوتا يارس 2009 إلى 2013.

يصفّي الوقود قبل ما يوصل للمكينة.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2009 إلى 2013
• الكمية: فلتر واحد

قبل ما تطلب
• تأكد من نوع مكينتك (بنزين أو ديزل) قبل الطلب
• التركيب عند فني، لأن خط الوقود يكون مضغوط
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Fuel Filter for Toyota Yaris 2009-2013.

Filters the fuel before it reaches the engine.

Part details
• Models: Toyota Yaris 2009-2013
• Quantity: One filter

Before you order
• Check your engine type (petrol or diesel) before ordering
• Have it fitted by a technician: the fuel line is under pressure
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '7702452171 77024-52171 7702452171 صفايه بنزين تويوتا يارس 2009 الي 2013 - اصلي toyota yaris 2009-2013 fuel filter (genuine) toyota صفايه بنزين لتويوتا يارس 2009 الي 2013. fuel filter for toyota yaris 2009-2013. 2009 2010 2011 2012 2013 تويوتا يارس toyota yaris 2009 2010 2011 2012 2013'),
  ('16100-09770', '1610009770', 'طرمبة ماء تويوتا يارس 2023 إلى 2026 - أصلي', 'Toyota Yaris 2023-2026 Water Pump (Genuine)', 'تبريد', 'طرمبة ماء لتويوتا يارس 2023 إلى 2026.

تدوّر ماء الرديتر في المكينة عشان ما ترتفع حرارتها.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2023 إلى 2026
• الكمية: طرمبة وحدة

قبل ما تطلب
• لا تكمل سواقة والحرارة مرتفعة
• التركيب يحتاج ماء رديتر جديد
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Water Pump for Toyota Yaris 2023-2026.

Circulates coolant so the engine does not overheat.

Part details
• Models: Toyota Yaris 2023-2026
• Quantity: One pump

Before you order
• Do not keep driving with the engine overheating
• New coolant is needed when fitting it
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '1610009770 16100-09770 1610009770 طرمبه ماء تويوتا يارس 2023 الي 2026 - اصلي toyota yaris 2023-2026 water pump (genuine) toyota طرمبه ماء لتويوتا يارس 2023 الي 2026. water pump for toyota yaris 2023-2026. 2023 2024 2025 2026 تويوتا يارس toyota yaris 2023 2024 2025 2026'),
  ('16620-0Y020', '166200Y020', 'شداد سير تويوتا يارس 2014 إلى 2017 - أصلي', 'Toyota Yaris 2014-2017 Belt Tensioner (Genuine)', 'محرك', 'شداد سير لتويوتا يارس 2014 إلى 2017.

يخلي السير مشدود بالقوة الصحيحة.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2014 إلى 2017
• الكمية: شداد واحد

قبل ما تطلب
• يفضّل يتغير مع السير
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Belt Tensioner for Toyota Yaris 2014-2017.

Keeps the belt at the right tension.

Part details
• Models: Toyota Yaris 2014-2017
• Quantity: One tensioner

Before you order
• Best replaced together with the belt
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '166200y020 16620-0y020 166200y020 شداد سير تويوتا يارس 2014 الي 2017 - اصلي toyota yaris 2014-2017 belt tensioner (genuine) toyota شداد سير لتويوتا يارس 2014 الي 2017. belt tensioner for toyota yaris 2014-2017. 2014 2015 2016 2017 تويوتا يارس toyota yaris 2014 2015 2016 2017'),
  ('89465-52380', '8946552380', 'حساس شكمان تويوتا يارس 2007 إلى 2013 - أصلي', 'Toyota Yaris 2007-2013 Oxygen Sensor (Genuine)', 'كهرباء وإشعال', 'حساس شكمان لتويوتا يارس 2007 إلى 2013.

يقيس الأكسجين في العادم عشان كمبيوتر السيارة يضبط صرف الوقود.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2007 إلى 2013
• الكمية: حساس واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر أول، وتأكد أي حساس فيه العطل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oxygen Sensor for Toyota Yaris 2007-2013.

Measures oxygen in the exhaust so the computer can adjust the fuel.

Part details
• Models: Toyota Yaris 2007-2013
• Quantity: One sensor

Before you order
• Scan the car first and confirm which sensor is faulty
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8946552380 89465-52380 8946552380 حساس شكمان تويوتا يارس 2007 الي 2013 - اصلي toyota yaris 2007-2013 oxygen sensor (genuine) toyota حساس شكمان لتويوتا يارس 2007 الي 2013. oxygen sensor for toyota yaris 2007-2013. 2007 2008 2009 2010 2011 2012 2013 تويوتا يارس toyota yaris 2007 2008 2009 2010 2011 2012 2013'),
  ('12363-0Y120', '123630Y120', 'كرسي مكينة خلفي تويوتا يارس 2016 إلى 2022 - أصلي', 'Toyota Yaris 2016-2022 Rear Engine Mount (Genuine)', 'محرك', 'كرسي مكينة خلفي لتويوتا يارس 2016 إلى 2022.

يثبّت المكينة ويمنع اهتزازها يوصل للمقصورة.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2016 إلى 2022
• الكمية: كرسي واحد

قبل ما تطلب
• غيّره إذا زادت الرجّة والسيارة واقفة
• تأكد من نوع القير والمكينة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Engine Mount for Toyota Yaris 2016-2022.

Holds the engine and keeps its vibration out of the cabin.

Part details
• Models: Toyota Yaris 2016-2022
• Quantity: One mount

Before you order
• Replace it if vibration at idle increases
• Check your transmission and engine type
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '123630y120 12363-0y120 123630y120 كرسي مكينه خلفي تويوتا يارس 2016 الي 2022 - اصلي toyota yaris 2016-2022 rear engine mount (genuine) toyota كرسي مكينه خلفي لتويوتا يارس 2016 الي 2022. rear engine mount for toyota yaris 2016-2022. 2016 2017 2018 2019 2020 2021 2022 تويوتا يارس toyota yaris 2016 2017 2018 2019 2020 2021 2022'),
  ('88320-0D070', '883200D070', 'كمبروسر مكيف تويوتا يارس - أصلي', 'Toyota Yaris A/C Compressor (Genuine)', 'تبريد', 'كمبروسر مكيف لتويوتا يارس.

يضغط غاز المكيف عشان يبرّد المقصورة.

تفاصيل القطعة
• الموديلات: تأكد من السنة برقم الهيكل
• الكمية: كمبروسر واحد

قبل ما تطلب
• التركيب وتعبئة الغاز عند فني تكييف
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'A/C Compressor for Toyota Yaris.

Compresses the refrigerant that cools the cabin.

Part details
• Models: confirm the year by VIN
• Quantity: One compressor

Before you order
• Fitting and gas refill need an A/C technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '883200d070 88320-0d070 883200d070 كمبروسر مكيف تويوتا يارس - اصلي toyota yaris a/c compressor (genuine) toyota كمبروسر مكيف لتويوتا يارس. a/c compressor for toyota yaris.'),
  ('81130-52750', '8113052750', 'شمعة أمامية يمين تويوتا يارس 2012 - أصلي', 'Toyota Yaris 2012 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا يارس 2012.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Yaris 2012.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Yaris 2012
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8113052750 81130-52750 8113052750 شمعه اماميه يمين تويوتا يارس 2012 - اصلي toyota yaris 2012 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا يارس 2012. headlight, right for toyota yaris 2012. تويوتا يارس toyota yaris 2012'),
  ('81170-52740', '8117052740', 'شمعة أمامية يسار تويوتا يارس 2012 - أصلي', 'Toyota Yaris 2012 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا يارس 2012.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Yaris 2012.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Yaris 2012
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8117052740 81170-52740 8117052740 شمعه اماميه يسار تويوتا يارس 2012 - اصلي toyota yaris 2012 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا يارس 2012. headlight, left for toyota yaris 2012. تويوتا يارس toyota yaris 2012'),
  ('81170-52D30', '8117052D30', 'شمعة أمامية يسار تويوتا يارس 2012 - أصلي', 'Toyota Yaris 2012 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا يارس 2012.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Yaris 2012.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Yaris 2012
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8117052d30 81170-52d30 8117052d30 شمعه اماميه يسار تويوتا يارس 2012 - اصلي toyota yaris 2012 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا يارس 2012. headlight, left for toyota yaris 2012. تويوتا يارس toyota yaris 2012'),
  ('81170-52E20', '8117052E20', 'شمعة أمامية يسار تويوتا يارس 2012 - أصلي', 'Toyota Yaris 2012 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا يارس 2012.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Yaris 2012.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Yaris 2012
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8117052e20 81170-52e20 8117052e20 شمعه اماميه يسار تويوتا يارس 2012 - اصلي toyota yaris 2012 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا يارس 2012. headlight, left for toyota yaris 2012. تويوتا يارس toyota yaris 2012'),
  ('81130-52E20', '8113052E20', 'شمعة أمامية يمين تويوتا يارس 2012 - أصلي', 'Toyota Yaris 2012 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا يارس 2012.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Yaris 2012.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Yaris 2012
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8113052e20 81130-52e20 8113052e20 شمعه اماميه يمين تويوتا يارس 2012 - اصلي toyota yaris 2012 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا يارس 2012. headlight, right for toyota yaris 2012. تويوتا يارس toyota yaris 2012'),
  ('81130-52A90', '8113052A90', 'شمعة أمامية يمين تويوتا يارس 2012 - أصلي', 'Toyota Yaris 2012 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا يارس 2012.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Yaris 2012.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Yaris 2012
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8113052a90 81130-52a90 8113052a90 شمعه اماميه يمين تويوتا يارس 2012 - اصلي toyota yaris 2012 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا يارس 2012. headlight, right for toyota yaris 2012. تويوتا يارس toyota yaris 2012'),
  ('81170-0DA70', '811700DA70', 'شمعة أمامية يسار تويوتا يارس 2016 - أصلي', 'Toyota Yaris 2016 Headlight, Left (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يسار لتويوتا يارس 2016.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2016
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Left for Toyota Yaris 2016.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Yaris 2016
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '811700da70 81170-0da70 811700da70 شمعه اماميه يسار تويوتا يارس 2016 - اصلي toyota yaris 2016 headlight, left (genuine) toyota شمعه اماميه يسار لتويوتا يارس 2016. headlight, left for toyota yaris 2016. تويوتا يارس toyota yaris 2016'),
  ('81130-0DA70', '811300DA70', 'شمعة أمامية يمين تويوتا يارس 2016 - أصلي', 'Toyota Yaris 2016 Headlight, Right (Genuine)', 'شمعات واسطبات', 'شمعة أمامية يمين لتويوتا يارس 2016.

الشمعة الأمامية: تنوّر الطريق وتخلي غيرك يشوفك.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2016
• الكمية: شمعة وحدة لجهة وحدة

قبل ما تطلب
• تأكد من نوع إنارة سيارتك (LED أو عادي) لأن الأرقام تختلف
• اضبط اتجاه النور بعد التركيب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Headlight, Right for Toyota Yaris 2016.

The headlight: lights the road and makes you visible.

Part details
• Models: Toyota Yaris 2016
• Quantity: One headlight, for one side

Before you order
• Check your headlight type (LED or halogen): the numbers differ
• Have the beam aimed after fitting
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '811300da70 81130-0da70 811300da70 شمعه اماميه يمين تويوتا يارس 2016 - اصلي toyota yaris 2016 headlight, right (genuine) toyota شمعه اماميه يمين لتويوتا يارس 2016. headlight, right for toyota yaris 2016. تويوتا يارس toyota yaris 2016'),
  ('81551-52600', '8155152600', 'اسطب خلفي يمين تويوتا يارس 2007 إلى 2016 - أصلي', 'Toyota Yaris 2007-2016 Tail Light, Right (Genuine)', 'شمعات واسطبات', 'اسطب خلفي يمين لتويوتا يارس 2007 إلى 2016.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2007 إلى 2016
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Tail Light, Right for Toyota Yaris 2007-2016.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Yaris 2007-2016
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8155152600 81551-52600 8155152600 اسطب خلفي يمين تويوتا يارس 2007 الي 2016 - اصلي toyota yaris 2007-2016 tail light, right (genuine) toyota اسطب خلفي يمين لتويوتا يارس 2007 الي 2016. tail light, right for toyota yaris 2007-2016. 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016 تويوتا يارس toyota yaris 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016'),
  ('81561-52760', '8156152760', 'اسطب خلفي يسار تويوتا يارس 2012 إلى 2015 - أصلي', 'Toyota Yaris 2012-2015 Tail Light, Left (Genuine)', 'شمعات واسطبات', 'اسطب خلفي يسار لتويوتا يارس 2012 إلى 2015.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012 إلى 2015
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Tail Light, Left for Toyota Yaris 2012-2015.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Yaris 2012-2015
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8156152760 81561-52760 8156152760 اسطب خلفي يسار تويوتا يارس 2012 الي 2015 - اصلي toyota yaris 2012-2015 tail light, left (genuine) toyota اسطب خلفي يسار لتويوتا يارس 2012 الي 2015. tail light, left for toyota yaris 2012-2015. 2012 2013 2014 2015 تويوتا يارس toyota yaris 2012 2013 2014 2015'),
  ('81561-0D620', '815610D620', 'اسطب خلفي يسار تويوتا يارس 2015 إلى 2018 - أصلي', 'Toyota Yaris 2015-2018 Tail Light, Left (Genuine)', 'شمعات واسطبات', 'اسطب خلفي يسار لتويوتا يارس 2015 إلى 2018.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2015 إلى 2018
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Tail Light, Left for Toyota Yaris 2015-2018.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Yaris 2015-2018
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '815610d620 81561-0d620 815610d620 اسطب خلفي يسار تويوتا يارس 2015 الي 2018 - اصلي toyota yaris 2015-2018 tail light, left (genuine) toyota اسطب خلفي يسار لتويوتا يارس 2015 الي 2018. tail light, left for toyota yaris 2015-2018. 2015 2016 2017 2018 تويوتا يارس toyota yaris 2015 2016 2017 2018'),
  ('81561-52550', '8156152550', 'اسطب خلفي يسار تويوتا يارس 2007 إلى 2016 - أصلي', 'Toyota Yaris 2007-2016 Tail Light, Left (Genuine)', 'شمعات واسطبات', 'اسطب خلفي يسار لتويوتا يارس 2007 إلى 2016.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2007 إلى 2016
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Tail Light, Left for Toyota Yaris 2007-2016.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Yaris 2007-2016
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8156152550 81561-52550 8156152550 اسطب خلفي يسار تويوتا يارس 2007 الي 2016 - اصلي toyota yaris 2007-2016 tail light, left (genuine) toyota اسطب خلفي يسار لتويوتا يارس 2007 الي 2016. tail light, left for toyota yaris 2007-2016. 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016 تويوتا يارس toyota yaris 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016'),
  ('81551-52780', '8155152780', 'اسطب خلفي يمين تويوتا يارس 2008 إلى 2011 - أصلي', 'Toyota Yaris 2008-2011 Tail Light, Right (Genuine)', 'شمعات واسطبات', 'اسطب خلفي يمين لتويوتا يارس 2008 إلى 2011.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2008 إلى 2011
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Tail Light, Right for Toyota Yaris 2008-2011.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Yaris 2008-2011
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8155152780 81551-52780 8155152780 اسطب خلفي يمين تويوتا يارس 2008 الي 2011 - اصلي toyota yaris 2008-2011 tail light, right (genuine) toyota اسطب خلفي يمين لتويوتا يارس 2008 الي 2011. tail light, right for toyota yaris 2008-2011. 2008 2009 2010 2011 تويوتا يارس toyota yaris 2008 2009 2010 2011'),
  ('81551-0D620', '815510D620', 'اسطب خلفي يمين تويوتا يارس 2015 إلى 2018 - أصلي', 'Toyota Yaris 2015-2018 Tail Light, Right (Genuine)', 'شمعات واسطبات', 'اسطب خلفي يمين لتويوتا يارس 2015 إلى 2018.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2015 إلى 2018
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Tail Light, Right for Toyota Yaris 2015-2018.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Yaris 2015-2018
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '815510d620 81551-0d620 815510d620 اسطب خلفي يمين تويوتا يارس 2015 الي 2018 - اصلي toyota yaris 2015-2018 tail light, right (genuine) toyota اسطب خلفي يمين لتويوتا يارس 2015 الي 2018. tail light, right for toyota yaris 2015-2018. 2015 2016 2017 2018 تويوتا يارس toyota yaris 2015 2016 2017 2018'),
  ('81561-52700', '8156152700', 'اسطب خلفي يسار تويوتا يارس 2008 إلى 2011 - أصلي', 'Toyota Yaris 2008-2011 Tail Light, Left (Genuine)', 'شمعات واسطبات', 'اسطب خلفي يسار لتويوتا يارس 2008 إلى 2011.

النور الخلفي: يبيّن سيارتك بالليل ويشتغل مع الفرامل.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2008 إلى 2011
• الكمية: اسطب واحد لجهة وحدة

قبل ما تطلب
• تأكد هو اللي على جسم السيارة أو اللي على الشنطة، لأنهم قطعتين مختلفة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Tail Light, Left for Toyota Yaris 2008-2011.

The tail light: shows your car at night and lights up when you brake.

Part details
• Models: Toyota Yaris 2008-2011
• Quantity: One light, for one side

Before you order
• Check whether you need the one on the body or the one on the trunk: they are separate parts
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '8156152700 81561-52700 8156152700 اسطب خلفي يسار تويوتا يارس 2008 الي 2011 - اصلي toyota yaris 2008-2011 tail light, left (genuine) toyota اسطب خلفي يسار لتويوتا يارس 2008 الي 2011. tail light, left for toyota yaris 2008-2011. 2008 2009 2010 2011 تويوتا يارس toyota yaris 2008 2009 2010 2011'),
  ('53301-52251', '5330152251', 'كبوت تويوتا يارس 2007 إلى 2016 - أصلي', 'Toyota Yaris 2007-2016 Hood (Genuine)', 'كبوت ورفارف', 'كبوت لتويوتا يارس 2007 إلى 2016.

غطاء حوض المكينة.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2007 إلى 2016
• الكمية: كبوت واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• الشحن يحتاج تغليف خاص بسبب حجمه
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Hood for Toyota Yaris 2007-2016.

The cover over the engine bay.

Part details
• Models: Toyota Yaris 2007-2016
• Quantity: One hood

Before you order
• Needs painting in your car’s colour before fitting
• Needs special packing because of its size
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5330152251 53301-52251 5330152251 كبوت تويوتا يارس 2007 الي 2016 - اصلي toyota yaris 2007-2016 hood (genuine) toyota كبوت لتويوتا يارس 2007 الي 2016. hood for toyota yaris 2007-2016. 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016 تويوتا يارس toyota yaris 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016'),
  ('53301-52320', '5330152320', 'كبوت تويوتا يارس 2012 إلى 2018 - أصلي', 'Toyota Yaris 2012-2018 Hood (Genuine)', 'كبوت ورفارف', 'كبوت لتويوتا يارس 2012 إلى 2018.

غطاء حوض المكينة.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2012 إلى 2018
• الكمية: كبوت واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• الشحن يحتاج تغليف خاص بسبب حجمه
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Hood for Toyota Yaris 2012-2018.

The cover over the engine bay.

Part details
• Models: Toyota Yaris 2012-2018
• Quantity: One hood

Before you order
• Needs painting in your car’s colour before fitting
• Needs special packing because of its size
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5330152320 53301-52320 5330152320 كبوت تويوتا يارس 2012 الي 2018 - اصلي toyota yaris 2012-2018 hood (genuine) toyota كبوت لتويوتا يارس 2012 الي 2018. hood for toyota yaris 2012-2018. 2012 2013 2014 2015 2016 2017 2018 تويوتا يارس toyota yaris 2012 2013 2014 2015 2016 2017 2018'),
  ('53802-52120', '5380252120', 'رفرف أمامي يسار تويوتا يارس 2017 - أصلي', 'Toyota Yaris 2017 Front Fender, Left (Genuine)', 'كبوت ورفارف', 'رفرف أمامي يسار لتويوتا يارس 2017.

الصاجة اللي فوق العجلة الأمامية، بين الصدام والباب.

تفاصيل القطعة
• الموديلات: تويوتا يارس 2017
• الكمية: رفرف واحد

قبل ما تطلب
• يحتاج دهان بلون السيارة قبل التركيب
• تأكد من فتحة الإشارة إذا كانت موجودة في رفرفك
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Fender, Left for Toyota Yaris 2017.

The body panel over the front wheel, between the bumper and the door.

Part details
• Models: Toyota Yaris 2017
• Quantity: One fender

Before you order
• Needs painting in your car’s colour before fitting
• Check for a side-marker opening if yours has one
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '5380252120 53802-52120 5380252120 رفرف امامي يسار تويوتا يارس 2017 - اصلي toyota yaris 2017 front fender, left (genuine) toyota رفرف امامي يسار لتويوتا يارس 2017. front fender, left for toyota yaris 2017. تويوتا يارس toyota yaris 2017'),
  ('04465-YZZE1', '04465YZZE1', 'فحمات أمامية تويوتا برادو - أصلي', 'Toyota Land Cruiser Prado Front Brake Pads (Genuine)', 'فرامل', 'فحمات أمامية لتويوتا برادو.

تضغط على الهوب الأمامي وتوقف السيارة. إذا خلصت، مسافة الوقوف تطول والهوب يتلف.

تفاصيل القطعة
• الموديلات: تأكد من السنة برقم الهيكل
• الكمية: طقم للعجلتين الأماميتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن وقت الفرملة
• افحص الهوبات معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Toyota Land Cruiser Prado.

Press on the front brake discs to stop the car. Worn pads mean longer stopping distances and damaged discs.

Part details
• Models: confirm the year by VIN
• Quantity: One set for both front wheels

Before you order
• Replace them if you hear squealing or metal grinding when braking
• Check the discs too
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '04465yzze1 04465-yzze1 04465yzze1 فحمات اماميه تويوتا برادو - اصلي toyota land cruiser prado front brake pads (genuine) toyota فحمات اماميه لتويوتا برادو. front brake pads for toyota land cruiser prado.'),
  ('04466-60140', '0446660140', 'فحمات خلفية تويوتا برادو - أصلي', 'Toyota Land Cruiser Prado Rear Brake Pads (Genuine)', 'فرامل', 'فحمات خلفية لتويوتا برادو.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات.

تفاصيل القطعة
• الموديلات: تأكد من السنة برقم الهيكل
• الكمية: طقم للعجلتين الخلفيتين

قبل ما تطلب
• غيّرها إذا سمعت صفير أو حك معدن من ورا
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Toyota Land Cruiser Prado.

Press on the rear brake discs and help the car stop steadily.

Part details
• Models: confirm the year by VIN
• Quantity: One set for both rear wheels

Before you order
• Replace them if you hear squealing or metal grinding from the rear
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '0446660140 04466-60140 0446660140 فحمات خلفيه تويوتا برادو - اصلي toyota land cruiser prado rear brake pads (genuine) toyota فحمات خلفيه لتويوتا برادو. rear brake pads for toyota land cruiser prado.'),
  ('48510-60260', '4851060260', 'مساعد أمامي يسار تويوتا برادو - أصلي', 'Toyota Land Cruiser Prado Front Shock Absorber, Left (Genuine)', 'تعليق ومحاور', 'مساعد أمامي يسار لتويوتا برادو.

يمتص المطبات ويثبّت السيارة على الطريق.

تفاصيل القطعة
• الموديلات: تأكد من السنة برقم الهيكل
• الكمية: مساعد واحد

قبل ما تطلب
• يفضّل تغيّر الجهتين مع بعض
• تأكد من نوع مساعدات سيارتك (عادي أو متحكم)
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Shock Absorber, Left for Toyota Land Cruiser Prado.

Absorbs bumps and keeps the car steady on the road.

Part details
• Models: confirm the year by VIN
• Quantity: One shock absorber

Before you order
• Best replaced on both sides together
• Check your suspension type (standard or adaptive)
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '4851060260 48510-60260 4851060260 مساعد امامي يسار تويوتا برادو - اصلي toyota land cruiser prado front shock absorber, left (genuine) toyota مساعد امامي يسار لتويوتا برادو. front shock absorber, left for toyota land cruiser prado.')
) AS v(oem, oemn, ar, en, cat, d_ar, d_en, search)
CROSS JOIN (
  SELECT "supplierId" AS id FROM "Product" WHERE "brand" = 'HONDA' GROUP BY "supplierId" ORDER BY count(*) DESC LIMIT 1
) s
WHERE NOT EXISTS (SELECT 1 FROM "Product" p WHERE p."oemNormalized" = v.oemn)
ON CONFLICT DO NOTHING;

-- 3) Cars they fit (only parts that have no car yet)
INSERT INTO "ProductFitment" ("id", "productId", "make", "model", "yearFrom", "yearTo")
SELECT 'fit' || md5(p."id" || v.make || v.model || v.y1 || '-' || v.y2), p."id", v.make, v.model, v.y1, v.y2
FROM (VALUES
  ('52119-60904', 'toyota', 'land-cruiser', 2000, 2000),
  ('52110-60010', 'toyota', 'land-cruiser', 2000, 2000),
  ('52197-60010', 'toyota', 'land-cruiser', 2000, 2000),
  ('52611-60010', 'toyota', 'land-cruiser', 2000, 2000),
  ('52116-60110', 'toyota', 'land-cruiser', 2000, 2000),
  ('52147-60050', 'toyota', 'land-cruiser', 2000, 2000),
  ('52119-60918', 'toyota', 'land-cruiser', 2002, 2007),
  ('52021-60120', 'toyota', 'land-cruiser', 2006, 2006),
  ('81010-60070', 'toyota', 'land-cruiser', 2000, 2000),
  ('81050-60070', 'toyota', 'land-cruiser', 2000, 2000),
  ('81019-60070', 'toyota', 'land-cruiser', 2000, 2000),
  ('81059-60070', 'toyota', 'land-cruiser', 2000, 2000),
  ('81010-60071', 'toyota', 'land-cruiser', 2006, 2006),
  ('81050-60071', 'toyota', 'land-cruiser', 2006, 2006),
  ('81130-60B20', 'toyota', 'land-cruiser', 2006, 2006),
  ('81130-60B21', 'toyota', 'land-cruiser', 2006, 2006),
  ('81170-60B10', 'toyota', 'land-cruiser', 2006, 2006),
  ('81170-60B11', 'toyota', 'land-cruiser', 2006, 2006),
  ('53111-60340', 'toyota', 'land-cruiser', 2000, 2000),
  ('53101-60270', 'toyota', 'land-cruiser', 2006, 2006),
  ('53101-60360', 'toyota', 'land-cruiser', 2006, 2006),
  ('53301-60510', 'toyota', 'land-cruiser', 2006, 2006),
  ('53801-60A40', 'toyota', 'land-cruiser', 2006, 2006),
  ('53801-6A011', 'toyota', 'land-cruiser', 2006, 2006),
  ('53802-60A40', 'toyota', 'land-cruiser', 2006, 2006),
  ('53875-60021', 'toyota', 'land-cruiser', 2006, 2006),
  ('53876-60021', 'toyota', 'land-cruiser', 2006, 2006),
  ('76621-60070', 'toyota', 'land-cruiser', 2006, 2006),
  ('76622-60060', 'toyota', 'land-cruiser', 2006, 2006),
  ('52506-60061', 'toyota', 'land-cruiser', 2006, 2006),
  ('53903-60080', 'toyota', 'land-cruiser', 2006, 2006),
  ('53904-60010', 'toyota', 'land-cruiser', 2006, 2006),
  ('53381-60041', 'toyota', 'land-cruiser', 2006, 2006),
  ('52119-60990', 'toyota', 'land-cruiser', 2010, 2010),
  ('52119-6A910', 'toyota', 'land-cruiser', 2010, 2010),
  ('52119-60988', 'toyota', 'land-cruiser', 2010, 2010),
  ('53112-60040', 'toyota', 'land-cruiser', 2010, 2010),
  ('53113-60030', 'toyota', 'land-cruiser', 2010, 2010),
  ('52115-60141', 'toyota', 'land-cruiser', 2010, 2010),
  ('52116-60181', 'toyota', 'land-cruiser', 2010, 2010),
  ('52119-6B948', 'toyota', 'land-cruiser', 2018, 2018),
  ('52611-60130', 'toyota', 'land-cruiser', 2018, 2018),
  ('52611-60140', 'toyota', 'land-cruiser', 2018, 2018),
  ('52115-60250', 'toyota', 'land-cruiser', 2018, 2018),
  ('53103-60010', 'toyota', 'land-cruiser', 2018, 2018),
  ('53104-60010', 'toyota', 'land-cruiser', 2018, 2018),
  ('81130-60D32', 'toyota', 'land-cruiser', 2010, 2010),
  ('81130-60D33', 'toyota', 'land-cruiser', 2010, 2010),
  ('81170-60D02', 'toyota', 'land-cruiser', 2010, 2010),
  ('81170-60D03', 'toyota', 'land-cruiser', 2010, 2010),
  ('81140-60K62', 'toyota', 'land-cruiser', 2018, 2018),
  ('53801-60D50', 'toyota', 'land-cruiser', 2018, 2018),
  ('53875-60160', 'toyota', 'land-cruiser', 2018, 2018),
  ('53876-60130', 'toyota', 'land-cruiser', 2018, 2018),
  ('53828-60040', 'toyota', 'land-cruiser', 2018, 2018),
  ('81551-60B90', 'toyota', 'land-cruiser', 2018, 2018),
  ('81561-60B90', 'toyota', 'land-cruiser', 2018, 2018),
  ('81581-60391', 'toyota', 'land-cruiser', 2018, 2018),
  ('81591-60391', 'toyota', 'land-cruiser', 2018, 2018),
  ('04465-60120', 'toyota', 'land-cruiser', 1998, 1999),
  ('04465-60150', 'toyota', 'land-cruiser', 1998, 2000),
  ('04465-60151', 'toyota', 'land-cruiser', 1999, 2002),
  ('04465-60190', 'toyota', 'land-cruiser', 2001, 2003),
  ('04465-60230', 'toyota', 'land-cruiser', 2001, 2007),
  ('04466-60070', 'toyota', 'land-cruiser', 1998, 2007),
  ('04465-60280', 'toyota', 'land-cruiser', 2008, 2020),
  ('04465-60281', 'toyota', 'land-cruiser', 2019, 2021),
  ('04466-60120', 'toyota', 'land-cruiser', 2008, 2013),
  ('04466-60160', 'toyota', 'land-cruiser', 2012, 2020),
  ('04466-60161', 'toyota', 'land-cruiser', 2019, 2021),
  ('17801-50040', 'toyota', 'land-cruiser', 1998, 2007),
  ('17801-38030', 'toyota', 'land-cruiser', 2008, 2021),
  ('90915-20002', 'toyota', 'land-cruiser', 1998, 2000),
  ('04152-38020', 'toyota', 'land-cruiser', 2008, 2021),
  ('90919-01191', 'toyota', 'land-cruiser', 2008, 2021),
  ('90915-10010', 'toyota', 'land-cruiser', 2022, 2027),
  ('17801-52021', 'toyota', 'land-cruiser', 2022, 2027),
  ('17801-70060', 'toyota', 'land-cruiser', 2022, 2027),
  ('87139-60030', 'toyota', 'land-cruiser', 2022, 2027),
  ('23390-52060', 'toyota', 'land-cruiser', 2022, 2027),
  ('04465-60380', 'toyota', 'land-cruiser', 2022, 2027),
  ('43512-60290', 'toyota', 'land-cruiser', 2022, 2027),
  ('42431-60350', 'toyota', 'land-cruiser', 2022, 2027),
  ('52119-07912', 'toyota', 'camry', 2014, 2017),
  ('52119-06975', 'toyota', 'camry', 2012, 2015),
  ('52119-06974', 'toyota', 'camry', 2012, 2015),
  ('52119-0X938', 'toyota', 'camry', 2018, 2021),
  ('52159-06963', 'toyota', 'camry', 2012, 2012),
  ('52159-06961', 'toyota', 'camry', 2012, 2012),
  ('52159-33958', 'toyota', 'camry', 2018, 2024),
  ('52021-06130', 'toyota', 'camry', 2014, 2017),
  ('52021-06160', 'toyota', 'camry', 2018, 2021),
  ('52535-06130', 'toyota', 'camry', 2014, 2017),
  ('52115-06040', 'toyota', 'camry', 2018, 2021),
  ('52021-06111', 'toyota', 'camry', 2012, 2018),
  ('52023-06130', 'toyota', 'camry', 2012, 2017),
  ('52536-06130', 'toyota', 'camry', 2012, 2017),
  ('52576-06100', 'toyota', 'camry', 2012, 2017),
  ('52576-06150', 'toyota', 'camry', 2016, 2017),
  ('52575-06150', 'toyota', 'camry', 2016, 2017),
  ('52169-06100', 'toyota', 'camry', 2016, 2017),
  ('53101-33620', 'toyota', 'camry', 2021, 2024),
  ('53102-33550', 'toyota', 'camry', 2021, 2024),
  ('75310-33030', 'toyota', 'camry', 2018, 2020),
  ('53201-06260', 'toyota', 'camry', 2018, 2024),
  ('53395-33030', 'toyota', 'camry', 2018, 2024),
  ('53381-06190', 'toyota', 'camry', 2017, 2021),
  ('53805-33070', 'toyota', 'camry', 2018, 2018),
  ('81110-06800', 'toyota', 'camry', 2015, 2015),
  ('81150-06800', 'toyota', 'camry', 2015, 2015),
  ('81110-06470', 'toyota', 'camry', 2015, 2015),
  ('81150-06470', 'toyota', 'camry', 2015, 2015),
  ('81110-06E10', 'toyota', 'camry', 2015, 2015),
  ('81150-06E10', 'toyota', 'camry', 2015, 2015),
  ('81110-06870', 'toyota', 'camry', 2015, 2015),
  ('81150-06870', 'toyota', 'camry', 2015, 2015),
  ('81110-06D90', 'toyota', 'camry', 2015, 2015),
  ('81150-06D90', 'toyota', 'camry', 2015, 2015),
  ('81110-06C80', 'toyota', 'camry', 2015, 2015),
  ('81130-06890', 'toyota', 'camry', 2015, 2015),
  ('81150-06C20', 'toyota', 'camry', 2021, 2021),
  ('81110-06C41', 'toyota', 'camry', 2021, 2021),
  ('81150-06G30', 'toyota', 'camry', 2021, 2021),
  ('81150-06D72', 'toyota', 'camry', 2021, 2021),
  ('81110-06D72', 'toyota', 'camry', 2021, 2021),
  ('81150-06G10', 'toyota', 'camry', 2021, 2021),
  ('81551-33700', 'toyota', 'camry', 2018, 2020),
  ('81561-33700', 'toyota', 'camry', 2018, 2020),
  ('81591-33420', 'toyota', 'camry', 2018, 2020),
  ('81580-06410', 'toyota', 'camry', 2011, 2017),
  ('81581-06400', 'toyota', 'camry', 2012, 2017),
  ('81591-06400', 'toyota', 'camry', 2012, 2017),
  ('81210-48051', 'toyota', 'camry', 2018, 2024),
  ('81220-48051', 'toyota', 'camry', 2018, 2024),
  ('81910-33030', 'toyota', 'camry', 2018, 2024),
  ('81920-33020', 'toyota', 'camry', 2018, 2020),
  ('52712-33070', 'toyota', 'camry', 2021, 2023),
  ('52119-F2941', 'toyota', 'corolla', 2020, 2024),
  ('52159-03901', 'toyota', 'corolla', 2014, 2019),
  ('52159-0X927', 'toyota', 'corolla', 2020, 2024),
  ('52119-03907', 'toyota', 'corolla', 2016, 2019),
  ('52119-12998', 'toyota', 'corolla', 2020, 2024),
  ('52119-12999', 'toyota', 'corolla', 2020, 2024),
  ('52119-03908', 'toyota', 'corolla', 2016, 2019),
  ('52119-F2922', 'toyota', 'corolla', 2020, 2024),
  ('52119-12994', 'toyota', 'corolla', 2019, 2023),
  ('52119-F2921', 'toyota', 'corolla', 2020, 2024),
  ('52119-03906', 'toyota', 'corolla', 2014, 2017),
  ('52159-12960', 'toyota', 'corolla', 2020, 2024),
  ('52119-03902', 'toyota', 'corolla', 2010, 2013),
  ('52119-02990', 'toyota', 'corolla', 2009, 2011),
  ('52159-02977', 'toyota', 'corolla', 2010, 2013),
  ('52159-12953', 'toyota', 'corolla', 2019, 2024),
  ('52159-12962', 'toyota', 'corolla', 2019, 2023),
  ('81561-12A10', 'toyota', 'corolla', 2008, 2010),
  ('81551-12A10', 'toyota', 'corolla', 2008, 2010),
  ('81581-12180', 'toyota', 'corolla', 2011, 2013),
  ('81591-12180', 'toyota', 'corolla', 2011, 2013),
  ('81130-12B50', 'toyota', 'corolla', 2008, 2010),
  ('81210-02130', 'toyota', 'corolla', 2010, 2013),
  ('81920-02120', 'toyota', 'corolla', 2014, 2019),
  ('17801-21060', 'toyota', 'corolla', 2020, 2024),
  ('35330-0W021', 'toyota', 'corolla', 2008, 2019),
  ('90916-02706', 'toyota', 'corolla', 2014, 2019),
  ('90916-02679', 'toyota', 'corolla', 2010, 2019),
  ('12204-37010', 'toyota', 'corolla', 2011, 2019),
  ('16620-0W093', 'toyota', 'corolla', 2008, 2010),
  ('27060-37090', 'toyota', 'corolla', 2011, 2017),
  ('12371-22260', 'toyota', 'corolla', 2008, 2019),
  ('12361-22130', 'toyota', 'corolla', 2008, 2019),
  ('81070-02S30', 'toyota', 'corolla', 2020, 2024),
  ('81110-02E60', 'toyota', 'corolla', 2014, 2017),
  ('81150-02E60', 'toyota', 'corolla', 2014, 2017),
  ('81150-02S50', 'toyota', 'corolla', 2020, 2023),
  ('81170-12L00', 'toyota', 'corolla', 2019, 2024),
  ('81130-12L00', 'toyota', 'corolla', 2019, 2024),
  ('81110-02M90', 'toyota', 'corolla', 2016, 2019),
  ('81150-02M70', 'toyota', 'corolla', 2016, 2019),
  ('81150-02U60', 'toyota', 'corolla', 2022, 2024),
  ('81110-02S50', 'toyota', 'corolla', 2020, 2023),
  ('81110-02M70', 'toyota', 'corolla', 2016, 2019),
  ('53301-02480', 'toyota', 'corolla', 2020, 2024),
  ('53301-02270', 'toyota', 'corolla', 2014, 2019),
  ('53301-12B70', 'toyota', 'corolla', 2020, 2024),
  ('53301-02210', 'toyota', 'corolla', 2009, 2013),
  ('53301-12B50', 'toyota', 'corolla', 2019, 2022),
  ('53802-02170', 'toyota', 'corolla', 2014, 2019),
  ('53801-02180', 'toyota', 'corolla', 2014, 2019),
  ('53801-02170', 'toyota', 'corolla', 2019, 2024),
  ('53802-02260', 'toyota', 'corolla', 2019, 2024),
  ('53801-12B10', 'toyota', 'corolla', 2019, 2024),
  ('53802-12B10', 'toyota', 'corolla', 2019, 2024),
  ('52119-52934', 'toyota', 'yaris', 2012, 2012),
  ('52119-52965', 'toyota', 'yaris', 2012, 2012),
  ('52159-52929', 'toyota', 'yaris', 2012, 2012),
  ('52159-52967', 'toyota', 'yaris', 2012, 2012),
  ('52159-52966', 'toyota', 'yaris', 2012, 2012),
  ('04465-52310', 'toyota', 'yaris', 2012, 2018),
  ('04466-52170', 'toyota', 'yaris', 2012, 2018),
  ('04466-52141', 'toyota', 'yaris', 2012, 2014),
  ('17801-0Y040', 'toyota', 'yaris', 2014, 2022),
  ('15601-BZ030', 'toyota', 'yaris', 2023, 2026),
  ('90916-T2047', 'toyota', 'yaris', 2018, 2022),
  ('77024-52171', 'toyota', 'yaris', 2009, 2013),
  ('16100-09770', 'toyota', 'yaris', 2023, 2026),
  ('16620-0Y020', 'toyota', 'yaris', 2014, 2017),
  ('89465-52380', 'toyota', 'yaris', 2007, 2013),
  ('12363-0Y120', 'toyota', 'yaris', 2016, 2022),
  ('81130-52750', 'toyota', 'yaris', 2012, 2012),
  ('81170-52740', 'toyota', 'yaris', 2012, 2012),
  ('81170-52D30', 'toyota', 'yaris', 2012, 2012),
  ('81170-52E20', 'toyota', 'yaris', 2012, 2012),
  ('81130-52E20', 'toyota', 'yaris', 2012, 2012),
  ('81130-52A90', 'toyota', 'yaris', 2012, 2012),
  ('81170-0DA70', 'toyota', 'yaris', 2016, 2016),
  ('81130-0DA70', 'toyota', 'yaris', 2016, 2016),
  ('81551-52600', 'toyota', 'yaris', 2007, 2016),
  ('81561-52760', 'toyota', 'yaris', 2012, 2015),
  ('81561-0D620', 'toyota', 'yaris', 2015, 2018),
  ('81561-52550', 'toyota', 'yaris', 2007, 2016),
  ('81551-52780', 'toyota', 'yaris', 2008, 2011),
  ('81551-0D620', 'toyota', 'yaris', 2015, 2018),
  ('81561-52700', 'toyota', 'yaris', 2008, 2011),
  ('53301-52251', 'toyota', 'yaris', 2007, 2016),
  ('53301-52320', 'toyota', 'yaris', 2012, 2018),
  ('53802-52120', 'toyota', 'yaris', 2017, 2017)
) AS v(oem, make, model, y1, y2)
JOIN "Product" p ON p."oemNumber" = v.oem AND p."brand" = 'TOYOTA'
WHERE NOT EXISTS (SELECT 1 FROM "ProductFitment" f WHERE f."productId" = p."id")
ON CONFLICT DO NOTHING;

-- 4) Location drawings, after any photo the part already has
INSERT INTO "ProductImage" ("id", "productId", "url", "sortOrder")
SELECT 'tyi' || md5(p."id"), p."id", '/parts/' || p."oemNumber" || '.png',
  COALESCE((SELECT max(i."sortOrder") + 1 FROM "ProductImage" i WHERE i."productId" = p."id"), 0)
FROM "Product" p
WHERE p."brand" = 'TOYOTA'
  AND p."oemNumber" IN ('52119-60904', '52110-60010', '52197-60010', '52611-60010', '52116-60110', '52147-60050', '52119-60918', '52021-60120', '81010-60070', '81050-60070', '81019-60070', '81059-60070', '81010-60071', '81050-60071', '81130-60B20', '81130-60B21', '81170-60B10', '81170-60B11', '53111-60340', '53101-60270', '53101-60360', '53301-60510', '53801-60A40', '53801-6A011', '53802-60A40', '53875-60021', '53876-60021', '76621-60070', '76622-60060', '52506-60061', '53903-60080', '53904-60010', '53381-60041', '52119-60990', '52119-6A910', '52119-60988', '53112-60040', '53113-60030', '52115-60141', '52116-60181', '52119-6B948', '52611-60130', '52611-60140', '52115-60250', '53103-60010', '53104-60010', '81130-60D32', '81130-60D33', '81170-60D02', '81170-60D03', '81140-60K62', '53801-60D50', '53875-60160', '53876-60130', '53828-60040', '81551-60B90', '81561-60B90', '81581-60391', '81591-60391', '04465-60120', '04465-60150', '04465-60151', '04465-60190', '04465-60230', '04466-60070', '04465-60280', '04465-60281', '04466-60120', '04466-60160', '04466-60161', '17801-50040', '17801-38030', '90915-20002', '04152-38020', '87139-50100', '90919-01191', '90915-10010', '17801-52021', '17801-70060', '87139-60030', '23390-52060', '04465-60380', '43512-60290', '42431-60350', '52119-07912', '52119-06975', '52119-06974', '52119-0X938', '52159-06963', '52159-06961', '52159-33958', '52021-06130', '52021-06160', '52535-06130', '52115-06040', '52021-06111', '52023-06130', '52536-06130', '52576-06100', '52576-06150', '52575-06150', '52169-06100', '53101-33620', '53102-33550', '75310-33030', '53201-06260', '53395-33030', '53381-06190', '53805-33070', '81110-06800', '81150-06800', '81110-06470', '81150-06470', '81110-06E10', '81150-06E10', '81110-06870', '81150-06870', '81110-06D90', '81150-06D90', '81110-06C80', '81130-06890', '81150-06C20', '81110-06C41', '81150-06G30', '81150-06D72', '81110-06D72', '81150-06G10', '81551-33700', '81561-33700', '81591-33420', '81580-06410', '81581-06400', '81591-06400', '81210-48051', '81220-48051', '81910-33030', '81920-33020', '52712-33070', '52119-F2941', '52159-03901', '52159-0X927', '52119-03907', '52119-12998', '52119-12999', '52119-03908', '52119-F2922', '52119-12994', '52119-F2921', '52119-03906', '52159-12960', '52119-03902', '52119-02990', '52159-02977', '52159-12953', '52159-12962', '81561-12A10', '81551-12A10', '81581-12180', '81591-12180', '81130-12B50', '81210-02130', '81920-02120', '04466-47110', '17801-21060', '35330-0W021', '90916-02706', '90916-02679', '12204-37010', '16620-0W093', '27060-37090', '12371-22260', '12361-22130', '81070-02S30', '81110-02E60', '81150-02E60', '81150-02S50', '81170-12L00', '81130-12L00', '81110-02M90', '81150-02M70', '81150-02U60', '81110-02S50', '81110-02M70', '53301-02480', '53301-02270', '53301-12B70', '53301-02210', '53301-12B50', '53802-02170', '53801-02180', '53801-02170', '53802-02260', '53801-12B10', '53802-12B10', '52119-52934', '52119-52965', '52159-52929', '52159-52967', '52159-52966', '52119-0U933', '81130-52790', '04465-0D160', '04465-52310', '04466-52170', '04466-52141', '17801-0Y040', '15601-BZ030', '90916-T2047', '77024-52171', '16100-09770', '16620-0Y020', '89465-52380', '12363-0Y120', '88320-0D070', '81130-52750', '81170-52740', '81170-52D30', '81170-52E20', '81130-52E20', '81130-52A90', '81170-0DA70', '81130-0DA70', '81551-52600', '81561-52760', '81561-0D620', '81561-52550', '81551-52780', '81551-0D620', '81561-52700', '53301-52251', '53301-52320', '53802-52120', '04465-YZZE1', '04466-60140', '48510-60260')
  AND NOT EXISTS (SELECT 1 FROM "ProductImage" i WHERE i."productId" = p."id" AND i."url" = '/parts/' || p."oemNumber" || '.png')
ON CONFLICT ("id") DO NOTHING;

-- 5) The supplier is no longer Honda Accord only
UPDATE "Supplier" SET "name" = 'المورد الرئيسي'
WHERE "name" = 'كتالوج هوندا أكورد' AND NOT EXISTS (SELECT 1 FROM "Supplier" x WHERE x."name" = 'المورد الرئيسي');
