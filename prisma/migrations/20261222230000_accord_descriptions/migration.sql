-- Data update for the Honda Accord starter catalog. Safe to run on any database:
-- it only touches Accord rows that still have the original generated text, so anything
-- edited in the admin panel is kept. Does nothing on an empty database.

-- 1) Structured descriptions (Arabic + English), clearer names for the 5 front wheel
--    bearings (bearing only, no hub), and matching search text.
UPDATE "Product" p
SET "descriptionAr" = v.d_ar,
    "descriptionEn" = v.d_en,
    "nameAr" = v.new_ar,
    "nameEn" = v.new_en,
    "searchText" = v.search,
    "updatedAt" = now()
FROM (VALUES
  ('15400-PLM-A02', 'فلتر زيت هوندا أكورد 1998 إلى 2025 - أصلي', 'Honda Accord 1998-2025 Oil Filter (Genuine)', 'فلتر زيت هوندا أكورد 1998 إلى 2025 - أصلي', 'Honda Accord 1998-2025 Oil Filter (Genuine)', 'فلتر زيت لهوندا أكورد من 1998 إلى 2025، جميع المحركات. أسماء ثانية للقطعة: فلتر الزيت، صفاية زيت.

يصفّي زيت المكينة من الشوائب قبل ما يرجع يدور بين أجزائها، ويحميها من التآكل.

متى يكون وقت التغيير؟
• مع كل تغيير زيت
• إذا لاحظت تهريب زيت حول الفلتر

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2025
• المحرك أو الفئة: جميع المحركات
• المكان: على جسم المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• يفضّل تغيّر معه وردة بلف الزيت 94109-14000
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oil Filter for Honda Accord 1998-2025, all engines.

Filters dirt out of the engine oil before it circulates again, protecting the engine from wear.

When to replace it
• With every oil change
• If you see oil leaking around the filter

Part details
• Models: Honda Accord 1998-2025
• Engine or trim: all engines
• Location: On the engine block
• Quantity: One filter

Before you order
• Best replaced together with the drain plug washer 94109-14000
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '15400plma02 15400-plm-a02 15400plma02 فلتر زيت هوندا اكورد 1998 الي 2025 - اصلي honda accord 1998-2025 oil filter (genuine) honda فلتر زيت لهوندا اكورد من 1998 الي 2025، جميع المحركات. اسماء ثانيه للقطعه: فلتر الزيت، صفايه زيت. oil filter for honda accord 1998-2025, all engines. 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021 2022 2023 2024 2025'),
  ('94109-14000', 'وردة بلف الزيت 14 مم هوندا أكورد 1998 إلى 2025 - أصلي', 'Honda Accord 1998-2025 Oil Drain Plug Washer 14mm (Genuine)', 'وردة بلف الزيت 14 مم هوندا أكورد 1998 إلى 2025 - أصلي', 'Honda Accord 1998-2025 Oil Drain Plug Washer 14mm (Genuine)', 'وردة بلف الزيت 14 مم لهوندا أكورد من 1998 إلى 2025، جميع المحركات. أسماء ثانية للقطعة: وردة صرف الزيت، حلقة بلف الزيت.

وردة صغيرة تنحط بين بلف تفريغ الزيت والكرتير وتمنع التنقيط.

متى يكون وقت التغيير؟
• مع كل تغيير زيت، لأنها تنضغط من أول تركيب وما يعاد استخدامها
• إذا فيه تنقيط زيت تحت البلف

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2025
• المحرك أو الفئة: جميع المحركات
• المكان: بلف تفريغ زيت المكينة (تحت الكرتير)
• الكمية: وردة وحدة

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oil Drain Plug Washer 14mm for Honda Accord 1998-2025, all engines.

A small crush washer that seals the oil drain plug against the oil pan.

When to replace it
• With every oil change: it is crushed on first use and should not be reused
• If oil drips from the drain plug

Part details
• Models: Honda Accord 1998-2025
• Engine or trim: all engines
• Location: Engine oil drain plug
• Quantity: One washer

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '9410914000 94109-14000 9410914000 ورده بلف الزيت 14 مم هوندا اكورد 1998 الي 2025 - اصلي honda accord 1998-2025 oil drain plug washer 14mm (genuine) honda ورده بلف الزيت 14 مم لهوندا اكورد من 1998 الي 2025، جميع المحركات. اسماء ثانيه للقطعه: ورده صرف الزيت، حلقه بلف الزيت. oil drain plug washer 14mm for honda accord 1998-2025, all engines. 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021 2022 2023 2024 2025'),
  ('80292-SDA-407', 'فلتر مكيف هوندا أكورد 2003 إلى 2022 - أصلي', 'Honda Accord 2003-2022 Cabin Air Filter (Genuine)', 'فلتر مكيف هوندا أكورد 2003 إلى 2022 - أصلي', 'Honda Accord 2003-2022 Cabin Air Filter (Genuine)', 'فلتر مكيف لهوندا أكورد من 2003 إلى 2022. أسماء ثانية للقطعة: فلتر المقصورة، فلتر مكيف داخلي.

ينقّي الهواء الداخل للمقصورة من الغبار وحبوب اللقاح قبل ما يوصلك من فتحات المكيف.

متى يكون وقت التغيير؟
• هواء المكيف صار أضعف من أول
• ريحة غبار أو رطوبة لما تشغّل المكيف
• الغبار يرجع بسرعة على الطبلون

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2022
• المكان: خلف درج الطبلون جهة الراكب
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Cabin Air Filter for Honda Accord 2003-2022.

Cleans dust and pollen from the air before it reaches the cabin through the A/C vents.

When to replace it
• Weaker airflow from the vents
• Dusty or musty smell when the A/C is on
• Dust settling quickly on the dashboard

Part details
• Models: Honda Accord 2003-2022
• Location: Behind the glove box
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '80292sda407 80292-sda-407 80292sda407 فلتر مكيف هوندا اكورد 2003 الي 2022 - اصلي honda accord 2003-2022 cabin air filter (genuine) honda فلتر مكيف لهوندا اكورد من 2003 الي 2022. اسماء ثانيه للقطعه: فلتر المقصوره، فلتر مكيف داخلي. cabin air filter for honda accord 2003-2022. 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021 2022'),
  ('08200-9008', 'زيت قير أوتوماتيك ATF DW-1 (946 مل) هوندا أكورد 1998 إلى 2017 - أصلي', 'Honda Accord 1998-2017 ATF DW-1 Automatic Transmission Fluid (1 qt) (Genuine)', 'زيت قير أوتوماتيك ATF DW-1 (946 مل) هوندا أكورد 1998 إلى 2017 - أصلي', 'Honda Accord 1998-2017 ATF DW-1 Automatic Transmission Fluid (1 qt) (Genuine)', 'زيت قير أوتوماتيك ATF DW-1 (946 مل) لهوندا أكورد من 1998 إلى 2017، القير الأوتوماتيك العادي (غير CVT). أسماء ثانية للقطعة: زيت جير، زيت ناقل الحركة.

زيت هوندا المخصص للقير الأوتوماتيك العادي. يبرّد القير ويحمي أجزاءه ويخلي التبديل ناعم.

متى يكون وقت التغيير؟
• حسب جدول الصيانة في كتيب السيارة
• نتعة أو تأخير في تبديل القير
• لون الزيت غامق أو ريحته محروقة

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2017
• المحرك أو الفئة: القير الأوتوماتيك العادي (غير CVT)
• المكان: القير الأوتوماتيك
• الكمية: علبة 946 مل، والقير يحتاج أكثر من علبة

قبل ما تطلب
• لا يستخدم في قير CVT
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'ATF DW-1 Automatic Transmission Fluid (1 qt) for Honda Accord 1998-2017, conventional automatic (non-CVT).

Honda fluid for conventional automatic transmissions. Cools and protects the gearbox and keeps shifts smooth.

When to replace it
• As per the maintenance schedule in the owner’s manual
• Jerky or delayed shifting
• Dark or burnt-smelling fluid

Part details
• Models: Honda Accord 1998-2017
• Engine or trim: conventional automatic (non-CVT)
• Location: Automatic transmission
• Quantity: One 946 ml (1 qt) bottle; a transmission needs more than one

Before you order
• Do not use in CVT transmissions
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '082009008 08200-9008 082009008 زيت قير اوتوماتيك atf dw-1 (946 مل) هوندا اكورد 1998 الي 2017 - اصلي honda accord 1998-2017 atf dw-1 automatic transmission fluid (1 qt) (genuine) honda زيت قير اوتوماتيك atf dw-1 (946 مل) لهوندا اكورد من 1998 الي 2017، القير الاوتوماتيك العادي (غير cvt). اسماء ثانيه للقطعه: زيت جير، زيت ناقل الحركه. atf dw-1 automatic transmission fluid (1 qt) for honda accord 1998-2017, conventional automatic (non-cvt). 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017'),
  ('08200-HCF2', 'زيت قير CVT HCF-2 (946 مل) هوندا أكورد 2013 إلى 2025 - أصلي', 'Honda Accord 2013-2025 HCF-2 CVT Fluid (1 qt) (Genuine)', 'زيت قير CVT HCF-2 (946 مل) هوندا أكورد 2013 إلى 2025 - أصلي', 'Honda Accord 2013-2025 HCF-2 CVT Fluid (1 qt) (Genuine)', 'زيت قير CVT HCF-2 (946 مل) لهوندا أكورد من 2013 إلى 2025، القير CVT فقط. أسماء ثانية للقطعة: زيت جير CVT، زيت ناقل الحركة.

زيت هوندا المخصص لقير CVT فقط. يحمي سير القير ويخلي التسارع سلس.

متى يكون وقت التغيير؟
• حسب جدول الصيانة في كتيب السيارة
• رجّة أو تأخير وقت التسارع
• بعد أي تهريب أو صيانة في القير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2025
• المحرك أو الفئة: القير CVT فقط
• المكان: قير CVT
• الكمية: علبة 946 مل، والقير يحتاج أكثر من علبة

قبل ما تطلب
• لا يستخدم في القير الأوتوماتيك العادي
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'HCF-2 CVT Fluid (1 qt) for Honda Accord 2013-2025, CVT transmissions only.

Honda fluid made only for CVT transmissions. Protects the CVT belt and keeps acceleration smooth.

When to replace it
• As per the maintenance schedule in the owner’s manual
• Shudder or delay when accelerating
• After any leak or transmission service

Part details
• Models: Honda Accord 2013-2025
• Engine or trim: CVT transmissions only
• Location: CVT transmission
• Quantity: One 946 ml (1 qt) bottle; a transmission needs more than one

Before you order
• Do not use in conventional automatic transmissions
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '08200hcf2 08200-hcf2 08200hcf2 زيت قير cvt hcf-2 (946 مل) هوندا اكورد 2013 الي 2025 - اصلي honda accord 2013-2025 hcf-2 cvt fluid (1 qt) (genuine) honda زيت قير cvt hcf-2 (946 مل) لهوندا اكورد من 2013 الي 2025، القير cvt فقط. اسماء ثانيه للقطعه: زيت جير cvt، زيت ناقل الحركه. hcf-2 cvt fluid (1 qt) for honda accord 2013-2025, cvt transmissions only. 2013 2014 2015 2016 2017 2018 2019 2020 2021 2022 2023 2024 2025'),
  ('OL999-9011', 'ماء رديتر هوندا Type 2 (جالون 3.78 لتر) هوندا أكورد 1998 إلى 2025 - أصلي', 'Honda Accord 1998-2025 Honda Type 2 Coolant (1 gal) (Genuine)', 'ماء رديتر هوندا Type 2 (جالون 3.78 لتر) هوندا أكورد 1998 إلى 2025 - أصلي', 'Honda Accord 1998-2025 Honda Type 2 Coolant (1 gal) (Genuine)', 'ماء رديتر هوندا Type 2 (جالون 3.78 لتر) لهوندا أكورد من 1998 إلى 2025، جميع المحركات. أسماء ثانية للقطعة: سائل تبريد، كولنت.

يبرّد المكينة ويحميها من الصدأ. مخلوط وجاهز للاستخدام، وما يحتاج تضيف عليه ماء.

متى يكون وقت التغيير؟
• حسب جدول الصيانة في كتيب السيارة
• مستوى القربة تحت علامة MIN
• لون الماء متغير أو فيه صدأ

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2025
• المحرك أو الفئة: جميع المحركات
• المكان: الرديتر والقربة
• الكمية: جالون 3.78 لتر

قبل ما تطلب
• لا تفتح غطاء الرديتر والمكينة حارة
• إذا المستوى ينقص باستمرار، افحص السيارة من التهريب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Honda Type 2 Coolant (1 gal) for Honda Accord 1998-2025, all engines.

Cools the engine and protects it from corrosion. Pre-mixed and ready to use, no water needed.

When to replace it
• As per the maintenance schedule in the owner’s manual
• Reservoir level below the MIN mark
• Discoloured or rusty coolant

Part details
• Models: Honda Accord 1998-2025
• Engine or trim: all engines
• Location: Radiator and reservoir
• Quantity: 1 gallon (3.78 L)

Before you order
• Never open the radiator cap while the engine is hot
• If the level keeps dropping, have the car checked for leaks
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', 'ol9999011 ol999-9011 ol9999011 ماء رديتر هوندا type 2 (جالون 3.78 لتر) هوندا اكورد 1998 الي 2025 - اصلي honda accord 1998-2025 honda type 2 coolant (1 gal) (genuine) honda ماء رديتر هوندا type 2 (جالون 3.78 لتر) لهوندا اكورد من 1998 الي 2025، جميع المحركات. اسماء ثانيه للقطعه: سايل تبريد، كولنت. honda type 2 coolant (1 gal) for honda accord 1998-2025, all engines. 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021 2022 2023 2024 2025'),
  ('08798-9008', 'زيت فرامل DOT3 هوندا أكورد 1998 إلى 2025 - أصلي', 'Honda Accord 1998-2025 DOT3 Brake Fluid (Genuine)', 'زيت فرامل DOT3 هوندا أكورد 1998 إلى 2025 - أصلي', 'Honda Accord 1998-2025 DOT3 Brake Fluid (Genuine)', 'زيت فرامل DOT3 لهوندا أكورد من 1998 إلى 2025. أسماء ثانية للقطعة: سائل فرامل، زيت بريك.

ينقل ضغط دعسة الفرامل إلى العجلات عشان توقف السيارة.

متى يكون وقت التغيير؟
• حسب جدول الصيانة في كتيب السيارة
• الدعسة صارت إسفنجية أو تنزل أكثر من أول
• لون الزيت غامق

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2025
• المكان: قربة زيت الفرامل في حوض المكينة
• الكمية: علبة وحدة

قبل ما تطلب
• إذا نزل المستوى فجأة، افحص الفرامل قبل ما تسوق
• استخدم علبة جديدة ومقفلة، لأن الزيت يمتص الرطوبة بعد الفتح
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'DOT3 Brake Fluid for Honda Accord 1998-2025.

Carries the pressure from the brake pedal to the wheels to stop the car.

When to replace it
• As per the maintenance schedule in the owner’s manual
• A spongy pedal or one that sinks further than usual
• Dark fluid

Part details
• Models: Honda Accord 1998-2025
• Location: Brake fluid reservoir in the engine bay
• Quantity: One bottle

Before you order
• If the level drops suddenly, have the brakes checked before driving
• Use a new, sealed bottle: the fluid absorbs moisture once opened
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '087989008 08798-9008 087989008 زيت فرامل dot3 هوندا اكورد 1998 الي 2025 - اصلي honda accord 1998-2025 dot3 brake fluid (genuine) honda زيت فرامل dot3 لهوندا اكورد من 1998 الي 2025. اسماء ثانيه للقطعه: سايل فرامل، زيت بريك. dot3 brake fluid for honda accord 1998-2025. 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021 2022 2023 2024 2025'),
  ('12290-6A0-A01', 'بوجي (شمعة احتراق) NGK هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Spark Plug NGK (Genuine)', 'بوجي (شمعة احتراق) NGK هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Spark Plug NGK (Genuine)', 'بوجي (شمعة احتراق) NGK لهوندا أكورد من 2018 إلى 2025، محرك 1.5 تيربو و 2.0 تيربو. أسماء ثانية للقطعة: بواجي، شمعات، بلك.

يعطي الشرارة اللي تحرق خليط البنزين والهواء داخل السلندر.

متى يكون وقت التغيير؟
• تفتفة أو رجّة والسيارة واقفة
• صعوبة في التشغيل
• ضعف في العزم أو زيادة في صرف البنزين

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2025
• المحرك أو الفئة: محرك 1.5 تيربو و 2.0 تيربو
• المكان: رأس المكينة، بوجي لكل سلندر
• الكمية: بوجي واحد، والمكينة تحتاج 4

قبل ما تطلب
• يفضّل تغيّر الطقم كامل مع بعض
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Spark Plug NGK for Honda Accord 2018-2025, 1.5T and 2.0T.

Makes the spark that ignites the fuel and air mixture inside the cylinder.

When to replace it
• Rough idle or misfiring
• Hard starting
• Loss of power or higher fuel use

Part details
• Models: Honda Accord 2018-2025
• Engine or trim: 1.5T and 2.0T
• Location: Cylinder head, one plug per cylinder
• Quantity: One plug; the engine needs 4

Before you order
• Best replaced as a full set
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '122906a0a01 12290-6a0-a01 122906a0a01 بوجي (شمعه احتراق) ngk هوندا اكورد 2018 الي 2025 - اصلي honda accord 2018-2025 spark plug ngk (genuine) honda بوجي (شمعه احتراق) ngk لهوندا اكورد من 2018 الي 2025، محرك 1.5 تيربو و 2.0 تيربو. اسماء ثانيه للقطعه: بواجي، شمعات، بلك. spark plug ngk for honda accord 2018-2025, 1.5t and 2.0t. 2018 2019 2020 2021 2022 2023 2024 2025'),
  ('42510-TVA-A00', 'هوب فرامل خلفي هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Rear Brake Disc (Genuine)', 'هوب فرامل خلفي هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Rear Brake Disc (Genuine)', 'هوب فرامل خلفي لهوندا أكورد من 2018 إلى 2025. أسماء ثانية للقطعة: ديسك فرامل، قرص فرامل.

القرص الخلفي اللي تضغط عليه الفحمات عشان توقف العجلة.

متى يكون وقت التغيير؟
• رجّة في السيارة وقت الفرملة
• خدوش عميقة أو حافة بارزة على الهوب
• صوت حك من ورا حتى مع فحمات جديدة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2025
• المكان: العجلات الخلفية
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• يتغيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Disc for Honda Accord 2018-2025.

The rear disc the pads grip to stop the wheel.

When to replace it
• Vibration when braking
• Deep scores or a raised edge on the disc
• Grinding from the rear even with new pads

Part details
• Models: Honda Accord 2018-2025
• Location: Rear wheels
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Make sure your car has rear discs, not drums
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '42510tvaa00 42510-tva-a00 42510tvaa00 هوب فرامل خلفي هوندا اكورد 2018 الي 2025 - اصلي honda accord 2018-2025 rear brake disc (genuine) honda هوب فرامل خلفي لهوندا اكورد من 2018 الي 2025. اسماء ثانيه للقطعه: ديسك فرامل، قرص فرامل. rear brake disc for honda accord 2018-2025. 2018 2019 2020 2021 2022 2023 2024 2025'),
  ('44600-TVA-A00', 'بوش (هب) عجلة أمامي هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Front Wheel Hub (Genuine)', 'بوش (هب) عجلة أمامي هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Front Wheel Hub (Genuine)', 'بوش (هب) عجلة أمامي لهوندا أكورد من 2018 إلى 2025. أسماء ثانية للقطعة: صرة عجلة، هب.

الصرة اللي تتركب عليها العجلة والهوب وتدور معها.

متى يكون وقت التغيير؟
• اهتزاز بعد ضربة قوية أو حفرة
• تلف في مسامير العجل أو أسنان الصرة
• وقت تغيير الرمان بلي إذا كانت الصرة متضررة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2025
• المكان: العجلات الأمامية
• الكمية: صرة وحدة لعجلة وحدة

قبل ما تطلب
• الصرة فقط، والرمان بلي ينطلب لحاله
• التركيب يحتاج مكبس، فيفضّل عند ورشة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Wheel Hub for Honda Accord 2018-2025.

The hub that the wheel and brake disc bolt onto.

When to replace it
• Vibration after hitting a pothole or a hard knock
• Damaged wheel studs or hub splines
• When changing the wheel bearing, if the hub is damaged

Part details
• Models: Honda Accord 2018-2025
• Location: Front wheels
• Quantity: One hub, for one wheel

Before you order
• Hub only; the wheel bearing is ordered separately
• Needs a press to fit, so a workshop is recommended
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44600tvaa00 44600-tva-a00 44600tvaa00 بوش (هب) عجله امامي هوندا اكورد 2018 الي 2025 - اصلي honda accord 2018-2025 front wheel hub (genuine) honda بوش (هب) عجله امامي لهوندا اكورد من 2018 الي 2025. اسماء ثانيه للقطعه: صره عجله، هب. front wheel hub for honda accord 2018-2025. 2018 2019 2020 2021 2022 2023 2024 2025'),
  ('42200-TVA-A61', 'رمان بلي عجلة خلفي كامل هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Rear Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة خلفي كامل هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Rear Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة خلفي كامل لهوندا أكورد من 2018 إلى 2025. أسماء ثانية للقطعة: رولمان بلي، صرة خلفية، بيرنج عجلة.

يخلي العجلة الخلفية تدور بسلاسة. القطعة كاملة: البلي مع الصرة اللي تتركب عليها العجلة.

متى يكون وقت التغيير؟
• ونين من ورا يزيد مع السرعة
• رخاوة أو اهتزاز في العجلة الخلفية
• لمبة ABS شغالة مع صوت من العجلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2025
• المكان: العجلات الخلفية
• الكمية: قطعة وحدة لعجلة وحدة

قبل ما تطلب
• تأكد من نوع الفرامل الخلفية (هوبات أو درامات) قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Hub Bearing Assembly for Honda Accord 2018-2025.

Lets the rear wheel spin smoothly. A complete unit: the bearing together with the hub the wheel bolts onto.

When to replace it
• A hum from the rear that gets louder with speed
• Play or vibration in the rear wheel
• ABS light together with wheel noise

Part details
• Models: Honda Accord 2018-2025
• Location: Rear wheels
• Quantity: One unit, for one wheel

Before you order
• Check your rear brake type (disc or drum) before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '42200tvaa61 42200-tva-a61 42200tvaa61 رمان بلي عجله خلفي كامل هوندا اكورد 2018 الي 2025 - اصلي honda accord 2018-2025 rear hub bearing assembly (genuine) honda رمان بلي عجله خلفي كامل لهوندا اكورد من 2018 الي 2025. اسماء ثانيه للقطعه: رولمان بلي، صره خلفيه، بيرنج عجله. rear hub bearing assembly for honda accord 2018-2025. 2018 2019 2020 2021 2022 2023 2024 2025'),
  ('12341-59B-013', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) لهوندا أكورد من 2018 إلى 2025، محرك 1.5 تيربو. أسماء ثانية للقطعة: وجه غطاء البلوف، جوان غطاء الصبابات.

تقفل الفراغ بين غطاء البلوف ورأس المكينة وتمنع تهريب الزيت.

متى يكون وقت التغيير؟
• زيت حول غطاء البلوف أو على جوانب المكينة
• ريحة زيت محروق
• زيت داخل حفر البواجي

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2025
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: تحت غطاء البلوف، فوق المكينة
• الكمية: جلدة وحدة

قبل ما تطلب
• نظّف السطح زين قبل التركيب عشان ما يرجع التهريب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Valve Cover Gasket for Honda Accord 2018-2025, 1.5T.

Seals the valve cover to the cylinder head and stops oil leaks.

When to replace it
• Oil around the valve cover or down the engine
• Burning oil smell
• Oil in the spark plug wells

Part details
• Models: Honda Accord 2018-2025
• Engine or trim: 1.5T
• Location: Under the valve cover, on top of the engine
• Quantity: One gasket

Before you order
• Clean the surface well before fitting so the leak does not come back
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '1234159b013 12341-59b-013 1234159b013 جلده غطاء البلوف (الصبابات) هوندا اكورد 2018 الي 2025 - اصلي honda accord 2018-2025 valve cover gasket (genuine) honda جلده غطاء البلوف (الصبابات) لهوندا اكورد من 2018 الي 2025، محرك 1.5 تيربو. اسماء ثانيه للقطعه: وجه غطاء البلوف، جوان غطاء الصبابات. valve cover gasket for honda accord 2018-2025, 1.5t. 2018 2019 2020 2021 2022 2023 2024 2025'),
  ('19310-6A0-A01', 'ثرموستات مع الغطاء هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Thermostat with Cover (Genuine)', 'ثرموستات مع الغطاء هوندا أكورد 2018 إلى 2025 - أصلي', 'Honda Accord 2018-2025 Thermostat with Cover (Genuine)', 'ثرموستات مع الغطاء لهوندا أكورد من 2018 إلى 2025، محرك 1.5 تيربو. أسماء ثانية للقطعة: بلف حرارة، ثيرموستات.

يتحكم في مرور ماء الرديتر ويثبّت حرارة المكينة على الدرجة الصحيحة.

متى يكون وقت التغيير؟
• الحرارة ترتفع، أو تتأخر لين توصل الطبيعي
• الدفاية ما تسخن زين
• تنقيط ماء حول الثرموستات

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2025
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: على خط ماء الرديتر في المكينة
• الكمية: قطعة وحدة

قبل ما تطلب
• لا تفتحه والمكينة حارة
• التركيب يحتاج ماء رديتر جديد
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Thermostat with Cover for Honda Accord 2018-2025, 1.5T.

Controls coolant flow and keeps the engine at the right temperature.

When to replace it
• Overheating, or taking too long to warm up
• Weak cabin heater
• Coolant dripping around the thermostat

Part details
• Models: Honda Accord 2018-2025
• Engine or trim: 1.5T
• Location: On the engine’s coolant line
• Quantity: One unit

Before you order
• Do not open it while the engine is hot
• New coolant is needed when fitting it
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '193106a0a01 19310-6a0-a01 193106a0a01 ثرموستات مع الغطاء هوندا اكورد 2018 الي 2025 - اصلي honda accord 2018-2025 thermostat with cover (genuine) honda ثرموستات مع الغطاء لهوندا اكورد من 2018 الي 2025، محرك 1.5 تيربو. اسماء ثانيه للقطعه: بلف حراره، ثيرموستات. thermostat with cover for honda accord 2018-2025, 1.5t. 2018 2019 2020 2021 2022 2023 2024 2025'),
  ('14400-RCA-A01', 'سير تايمن هوندا أكورد 2003 إلى 2017 - أصلي', 'Honda Accord 2003-2017 Timing Belt (Genuine)', 'سير تايمن هوندا أكورد 2003 إلى 2017 - أصلي', 'Honda Accord 2003-2017 Timing Belt (Genuine)', 'سير تايمن لهوندا أكورد من 2003 إلى 2017، محرك V6 فقط. أسماء ثانية للقطعة: سير صدر، سير تايمنق.

يربط الكرنك بالكامات ويخلي البلوف تفتح وتقفل في وقتها بالضبط.

متى يكون وقت التغيير؟
• عند المسافة أو المدة المذكورة في كتيب السيارة
• تشققات أو تآكل في أسنان السير
• وصول زيت أو ماء للسير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2017
• المحرك أو الفئة: محرك V6 فقط
• المكان: خلف أغطية التايمن في جنب المكينة
• الكمية: سير واحد

قبل ما تطلب
• لا تأخر تغييره، لأن انقطاعه ممكن يتلف المكينة
• يفضّل تغيّر معه الشداد وطرمبة الماء
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Timing Belt for Honda Accord 2003-2017, V6 only.

Links the crankshaft to the camshafts so the valves open and close at exactly the right moment.

When to replace it
• At the mileage or age given in the owner’s manual
• Cracks or worn teeth on the belt
• Oil or coolant getting onto the belt

Part details
• Models: Honda Accord 2003-2017
• Engine or trim: V6 only
• Location: Behind the timing covers at the side of the engine
• Quantity: One belt

Before you order
• Do not delay it: a snapped belt can badly damage the engine
• Best replaced together with the tensioner and water pump
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '14400rcaa01 14400-rca-a01 14400rcaa01 سير تايمن هوندا اكورد 2003 الي 2017 - اصلي honda accord 2003-2017 timing belt (genuine) honda سير تايمن لهوندا اكورد من 2003 الي 2017، محرك v6 فقط. اسماء ثانيه للقطعه: سير صدر، سير تايمنق. timing belt for honda accord 2003-2017, v6 only. 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017'),
  ('12290-R70-A01', 'بوجي (شمعة احتراق) NGK هوندا أكورد 2008 إلى 2017 - أصلي', 'Honda Accord 2008-2017 Spark Plug NGK (Genuine)', 'بوجي (شمعة احتراق) NGK هوندا أكورد 2008 إلى 2017 - أصلي', 'Honda Accord 2008-2017 Spark Plug NGK (Genuine)', 'بوجي (شمعة احتراق) NGK لهوندا أكورد من 2008 إلى 2017، محرك V6. أسماء ثانية للقطعة: بواجي، شمعات، بلك.

يعطي الشرارة اللي تحرق خليط البنزين والهواء داخل السلندر.

متى يكون وقت التغيير؟
• تفتفة أو رجّة والسيارة واقفة
• صعوبة في التشغيل
• ضعف في العزم أو زيادة في صرف البنزين

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2017
• المحرك أو الفئة: محرك V6
• المكان: رأس المكينة، بوجي لكل سلندر
• الكمية: بوجي واحد، والمكينة تحتاج 6

قبل ما تطلب
• يفضّل تغيّر الطقم كامل مع بعض
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Spark Plug NGK for Honda Accord 2008-2017, V6.

Makes the spark that ignites the fuel and air mixture inside the cylinder.

When to replace it
• Rough idle or misfiring
• Hard starting
• Loss of power or higher fuel use

Part details
• Models: Honda Accord 2008-2017
• Engine or trim: V6
• Location: Cylinder head, one plug per cylinder
• Quantity: One plug; the engine needs 6

Before you order
• Best replaced as a full set
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '12290r70a01 12290-r70-a01 12290r70a01 بوجي (شمعه احتراق) ngk هوندا اكورد 2008 الي 2017 - اصلي honda accord 2008-2017 spark plug ngk (genuine) honda بوجي (شمعه احتراق) ngk لهوندا اكورد من 2008 الي 2017، محرك v6. اسماء ثانيه للقطعه: بواجي، شمعات، بلك. spark plug ngk for honda accord 2008-2017, v6. 2008 2009 2010 2011 2012 2013 2014 2015 2016 2017'),
  ('43022-TA0-A81', 'فحمات فرامل خلفية هوندا أكورد 2010 إلى 2017 - أصلي', 'Honda Accord 2010-2017 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية هوندا أكورد 2010 إلى 2017 - أصلي', 'Honda Accord 2010-2017 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية لهوندا أكورد من 2010 إلى 2017. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات. إذا خلصت، الفرملة تضعف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن من ورا وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2010 إلى 2017
• المكان: العجلات الخلفية
• الكمية: طقم للعجلتين الخلفيتين، يمين ويسار

قبل ما تطلب
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Honda Accord 2010-2017.

Press on the rear brake discs and help the car stop steadily. Worn pads weaken braking and damage the discs.

When to replace it
• Squealing or metal grinding from the rear when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2010-2017
• Location: Rear wheels
• Quantity: One set for both rear wheels, left and right

Before you order
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '43022ta0a81 43022-ta0-a81 43022ta0a81 فحمات فرامل خلفيه هوندا اكورد 2010 الي 2017 - اصلي honda accord 2010-2017 rear brake pads (genuine) honda فحمات فرامل خلفيه لهوندا اكورد من 2010 الي 2017. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. rear brake pads for honda accord 2010-2017. 2010 2011 2012 2013 2014 2015 2016 2017'),
  ('45251-TA5-A00', 'هوب فرامل أمامي هوندا أكورد 1998 إلى 2012 - أصلي', 'Honda Accord 1998-2012 Front Brake Disc (Genuine)', 'هوب فرامل أمامي هوندا أكورد 1998 إلى 2012 - أصلي', 'Honda Accord 1998-2012 Front Brake Disc (Genuine)', 'هوب فرامل أمامي لهوندا أكورد من 1998 إلى 2012، أغلب الفئات. أسماء ثانية للقطعة: ديسك فرامل، قرص فرامل.

القرص اللي تضغط عليه الفحمات عشان توقف العجلة. سلامة سطحه تفرق في قوة الفرملة وثباتها.

متى يكون وقت التغيير؟
• رجّة في الدركسون أو الدعسة وقت الفرملة
• خدوش عميقة أو حافة بارزة على الهوب
• صوت حك حتى مع فحمات جديدة

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2012
• المحرك أو الفئة: أغلب الفئات
• المكان: العجلات الأمامية
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• يتغيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد من مقاس الهوب وعدد مسامير العجل قبل الطلب
• هذا الهوب 5 مسامير. موديلات 1998 إلى 2002 بعضها 4 مسامير وما يركب عليها
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Disc for Honda Accord 1998-2012, most trims.

The disc the pads grip to stop the wheel. Its condition decides how strong and steady the braking feels.

When to replace it
• Steering wheel or pedal shaking when braking
• Deep scores or a raised edge on the disc
• Grinding even with new pads

Part details
• Models: Honda Accord 1998-2012
• Engine or trim: most trims
• Location: Front wheels
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Check the disc size and number of wheel bolts before ordering
• This disc has 5 bolt holes. Some 1998-2002 cars have 4-bolt wheels and it will not fit them
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45251ta5a00 45251-ta5-a00 45251ta5a00 هوب فرامل امامي هوندا اكورد 1998 الي 2012 - اصلي honda accord 1998-2012 front brake disc (genuine) honda هوب فرامل امامي لهوندا اكورد من 1998 الي 2012، اغلب الفيات. اسماء ثانيه للقطعه: ديسك فرامل، قرص فرامل. front brake disc for honda accord 1998-2012, most trims. 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012'),
  ('45251-T2F-A51', 'هوب فرامل أمامي 16 إنش هوندا أكورد 2013 إلى 2022 - أصلي', 'Honda Accord 2013-2022 Front Brake Disc (16in) (Genuine)', 'هوب فرامل أمامي 16 إنش هوندا أكورد 2013 إلى 2022 - أصلي', 'Honda Accord 2013-2022 Front Brake Disc (16in) (Genuine)', 'هوب فرامل أمامي 16 إنش لهوندا أكورد من 2013 إلى 2022، أغلب الفئات بما فيها 1.5 تيربو. أسماء ثانية للقطعة: ديسك فرامل، قرص فرامل.

القرص اللي تضغط عليه الفحمات عشان توقف العجلة. سلامة سطحه تفرق في قوة الفرملة وثباتها.

متى يكون وقت التغيير؟
• رجّة في الدركسون أو الدعسة وقت الفرملة
• خدوش عميقة أو حافة بارزة على الهوب
• صوت حك حتى مع فحمات جديدة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2022
• المحرك أو الفئة: أغلب الفئات بما فيها 1.5 تيربو
• المكان: العجلات الأمامية
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• يتغيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد من مقاس الهوب وعدد مسامير العجل قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Disc (16in) for Honda Accord 2013-2022, most trims incl. 1.5T.

The disc the pads grip to stop the wheel. Its condition decides how strong and steady the braking feels.

When to replace it
• Steering wheel or pedal shaking when braking
• Deep scores or a raised edge on the disc
• Grinding even with new pads

Part details
• Models: Honda Accord 2013-2022
• Engine or trim: most trims incl. 1.5T
• Location: Front wheels
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Check the disc size and number of wheel bolts before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45251t2fa51 45251-t2f-a51 45251t2fa51 هوب فرامل امامي 16 انش هوندا اكورد 2013 الي 2022 - اصلي honda accord 2013-2022 front brake disc (16in) (genuine) honda هوب فرامل امامي 16 انش لهوندا اكورد من 2013 الي 2022، اغلب الفيات بما فيها 1.5 تيربو. اسماء ثانيه للقطعه: ديسك فرامل، قرص فرامل. front brake disc (16in) for honda accord 2013-2022, most trims incl. 1.5t. 2013 2014 2015 2016 2017 2018 2019 2020 2021 2022'),
  ('45022-TE0-A61', 'فحمات فرامل أمامية هوندا أكورد 2003 إلى 2012 - أصلي', 'Honda Accord 2003-2012 Front Brake Pads (Genuine)', 'فحمات فرامل أمامية هوندا أكورد 2003 إلى 2012 - أصلي', 'Honda Accord 2003-2012 Front Brake Pads (Genuine)', 'فحمات فرامل أمامية لهوندا أكورد من 2003 إلى 2012، فئات EX و EX-L. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب وتوقف السيارة. إذا خلصت، السيارة تاخذ مسافة أطول عشان توقف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2012
• المحرك أو الفئة: فئات EX و EX-L
• المكان: العجلات الأمامية
• الكمية: طقم للعجلتين الأماميتين، يمين ويسار

قبل ما تطلب
• افحص الهوبات مع الفحمات، وإذا فيها خدوش عميقة غيّرها معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Honda Accord 2003-2012, EX / EX-L trims.

Press on the brake disc to stop the car. Worn pads mean longer stopping distances and damaged discs.

When to replace it
• Squealing or metal grinding when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2003-2012
• Engine or trim: EX / EX-L trims
• Location: Front wheels
• Quantity: One set for both front wheels, left and right

Before you order
• Check the discs too and replace them if deeply scored
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45022te0a61 45022-te0-a61 45022te0a61 فحمات فرامل اماميه هوندا اكورد 2003 الي 2012 - اصلي honda accord 2003-2012 front brake pads (genuine) honda فحمات فرامل اماميه لهوندا اكورد من 2003 الي 2012، فيات ex و ex-l. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. front brake pads for honda accord 2003-2012, ex / ex-l trims. 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012'),
  ('45251-TA6-A00', 'هوب فرامل أمامي هوندا أكورد 2003 إلى 2012 - أصلي', 'Honda Accord 2003-2012 Front Brake Disc (Genuine)', 'هوب فرامل أمامي هوندا أكورد 2003 إلى 2012 - أصلي', 'Honda Accord 2003-2012 Front Brake Disc (Genuine)', 'هوب فرامل أمامي لهوندا أكورد من 2003 إلى 2012، فئات EX و EX-L. أسماء ثانية للقطعة: ديسك فرامل، قرص فرامل.

القرص اللي تضغط عليه الفحمات عشان توقف العجلة. سلامة سطحه تفرق في قوة الفرملة وثباتها.

متى يكون وقت التغيير؟
• رجّة في الدركسون أو الدعسة وقت الفرملة
• خدوش عميقة أو حافة بارزة على الهوب
• صوت حك حتى مع فحمات جديدة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2012
• المحرك أو الفئة: فئات EX و EX-L
• المكان: العجلات الأمامية
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• يتغيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد من مقاس الهوب وعدد مسامير العجل قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Disc for Honda Accord 2003-2012, EX / EX-L trims.

The disc the pads grip to stop the wheel. Its condition decides how strong and steady the braking feels.

When to replace it
• Steering wheel or pedal shaking when braking
• Deep scores or a raised edge on the disc
• Grinding even with new pads

Part details
• Models: Honda Accord 2003-2012
• Engine or trim: EX / EX-L trims
• Location: Front wheels
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Check the disc size and number of wheel bolts before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45251ta6a00 45251-ta6-a00 45251ta6a00 هوب فرامل امامي هوندا اكورد 2003 الي 2012 - اصلي honda accord 2003-2012 front brake disc (genuine) honda هوب فرامل امامي لهوندا اكورد من 2003 الي 2012، فيات ex و ex-l. اسماء ثانيه للقطعه: ديسك فرامل، قرص فرامل. front brake disc for honda accord 2003-2012, ex / ex-l trims. 2003 2004 2005 2006 2007 2008 2009 2010 2011 2012'),
  ('17220-64A-A00', 'فلتر هواء المكينة هوندا أكورد 2023 إلى 2025 - أصلي', 'Honda Accord 2023-2025 Engine Air Filter (Genuine)', 'فلتر هواء المكينة هوندا أكورد 2023 إلى 2025 - أصلي', 'Honda Accord 2023-2025 Engine Air Filter (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 2023 إلى 2025، محرك 1.5 تيربو. أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 2023 إلى 2025
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 2023-2025, 1.5T.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 2023-2025
• Engine or trim: 1.5T
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '1722064aa00 17220-64a-a00 1722064aa00 فلتر هواء المكينه هوندا اكورد 2023 الي 2025 - اصلي honda accord 2023-2025 engine air filter (genuine) honda فلتر هواء المكينه لهوندا اكورد من 2023 الي 2025، محرك 1.5 تيربو. اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 2023-2025, 1.5t. 2023 2024 2025'),
  ('80292-TBA-A11', 'فلتر مكيف هوندا أكورد 2023 إلى 2025 - أصلي', 'Honda Accord 2023-2025 Cabin Air Filter (Genuine)', 'فلتر مكيف هوندا أكورد 2023 إلى 2025 - أصلي', 'Honda Accord 2023-2025 Cabin Air Filter (Genuine)', 'فلتر مكيف لهوندا أكورد من 2023 إلى 2025. أسماء ثانية للقطعة: فلتر المقصورة، فلتر مكيف داخلي.

ينقّي الهواء الداخل للمقصورة من الغبار وحبوب اللقاح قبل ما يوصلك من فتحات المكيف.

متى يكون وقت التغيير؟
• هواء المكيف صار أضعف من أول
• ريحة غبار أو رطوبة لما تشغّل المكيف
• الغبار يرجع بسرعة على الطبلون

تفاصيل القطعة
• الموديلات: هوندا أكورد 2023 إلى 2025
• المكان: خلف درج الطبلون جهة الراكب
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Cabin Air Filter for Honda Accord 2023-2025.

Cleans dust and pollen from the air before it reaches the cabin through the A/C vents.

When to replace it
• Weaker airflow from the vents
• Dusty or musty smell when the A/C is on
• Dust settling quickly on the dashboard

Part details
• Models: Honda Accord 2023-2025
• Location: Behind the glove box
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '80292tbaa11 80292-tba-a11 80292tbaa11 فلتر مكيف هوندا اكورد 2023 الي 2025 - اصلي honda accord 2023-2025 cabin air filter (genuine) honda فلتر مكيف لهوندا اكورد من 2023 الي 2025. اسماء ثانيه للقطعه: فلتر المقصوره، فلتر مكيف داخلي. cabin air filter for honda accord 2023-2025. 2023 2024 2025'),
  ('45022-T54-T00', 'فحمات فرامل أمامية هوندا أكورد 2023 إلى 2024 - أصلي', 'Honda Accord 2023-2024 Front Brake Pads (Genuine)', 'فحمات فرامل أمامية هوندا أكورد 2023 إلى 2024 - أصلي', 'Honda Accord 2023-2024 Front Brake Pads (Genuine)', 'فحمات فرامل أمامية لهوندا أكورد من 2023 إلى 2024، محرك 1.5 تيربو. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب وتوقف السيارة. إذا خلصت، السيارة تاخذ مسافة أطول عشان توقف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2023 إلى 2024
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: العجلات الأمامية
• الكمية: طقم للعجلتين الأماميتين، يمين ويسار

قبل ما تطلب
• افحص الهوبات مع الفحمات، وإذا فيها خدوش عميقة غيّرها معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Honda Accord 2023-2024, 1.5T.

Press on the brake disc to stop the car. Worn pads mean longer stopping distances and damaged discs.

When to replace it
• Squealing or metal grinding when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2023-2024
• Engine or trim: 1.5T
• Location: Front wheels
• Quantity: One set for both front wheels, left and right

Before you order
• Check the discs too and replace them if deeply scored
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45022t54t00 45022-t54-t00 45022t54t00 فحمات فرامل اماميه هوندا اكورد 2023 الي 2024 - اصلي honda accord 2023-2024 front brake pads (genuine) honda فحمات فرامل اماميه لهوندا اكورد من 2023 الي 2024، محرك 1.5 تيربو. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. front brake pads for honda accord 2023-2024, 1.5t. 2023 2024'),
  ('43022-T38-A01', 'فحمات فرامل خلفية هوندا أكورد 2024 - أصلي', 'Honda Accord 2024 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية هوندا أكورد 2024 - أصلي', 'Honda Accord 2024 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية لهوندا أكورد موديل 2024، 1.5 تيربو والهايبرد. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات. إذا خلصت، الفرملة تضعف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن من ورا وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2024
• المحرك أو الفئة: 1.5 تيربو والهايبرد
• المكان: العجلات الخلفية
• الكمية: طقم للعجلتين الخلفيتين، يمين ويسار

قبل ما تطلب
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Honda Accord 2024, 1.5T and Hybrid.

Press on the rear brake discs and help the car stop steadily. Worn pads weaken braking and damage the discs.

When to replace it
• Squealing or metal grinding from the rear when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2024
• Engine or trim: 1.5T and Hybrid
• Location: Rear wheels
• Quantity: One set for both rear wheels, left and right

Before you order
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '43022t38a01 43022-t38-a01 43022t38a01 فحمات فرامل خلفيه هوندا اكورد 2024 - اصلي honda accord 2024 rear brake pads (genuine) honda فحمات فرامل خلفيه لهوندا اكورد موديل 2024، 1.5 تيربو والهايبرد. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. rear brake pads for honda accord 2024, 1.5t and hybrid.'),
  ('45251-30A-A00', 'هوب فرامل أمامي 293 مم هوندا أكورد 2024 - أصلي', 'Honda Accord 2024 Front Brake Disc 293mm (Genuine)', 'هوب فرامل أمامي 293 مم هوندا أكورد 2024 - أصلي', 'Honda Accord 2024 Front Brake Disc 293mm (Genuine)', 'هوب فرامل أمامي 293 مم لهوندا أكورد موديل 2024، محرك 1.5 تيربو. أسماء ثانية للقطعة: ديسك فرامل، قرص فرامل.

القرص اللي تضغط عليه الفحمات عشان توقف العجلة. سلامة سطحه تفرق في قوة الفرملة وثباتها.

متى يكون وقت التغيير؟
• رجّة في الدركسون أو الدعسة وقت الفرملة
• خدوش عميقة أو حافة بارزة على الهوب
• صوت حك حتى مع فحمات جديدة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2024
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: العجلات الأمامية
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• يتغيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد من مقاس الهوب وعدد مسامير العجل قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Disc 293mm for Honda Accord 2024, 1.5T.

The disc the pads grip to stop the wheel. Its condition decides how strong and steady the braking feels.

When to replace it
• Steering wheel or pedal shaking when braking
• Deep scores or a raised edge on the disc
• Grinding even with new pads

Part details
• Models: Honda Accord 2024
• Engine or trim: 1.5T
• Location: Front wheels
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Check the disc size and number of wheel bolts before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '4525130aa00 45251-30a-a00 4525130aa00 هوب فرامل امامي 293 مم هوندا اكورد 2024 - اصلي honda accord 2024 front brake disc 293mm (genuine) honda هوب فرامل امامي 293 مم لهوندا اكورد موديل 2024، محرك 1.5 تيربو. اسماء ثانيه للقطعه: ديسك فرامل، قرص فرامل. front brake disc 293mm for honda accord 2024, 1.5t.'),
  ('76620-30A-A01', 'مساحة زجاج أمامي - جهة السائق 600 مم هوندا أكورد 2024 إلى 2025 - أصلي', 'Honda Accord 2024-2025 Wiper Blade Driver 600mm (Genuine)', 'مساحة زجاج أمامي - جهة السائق 600 مم هوندا أكورد 2024 إلى 2025 - أصلي', 'Honda Accord 2024-2025 Wiper Blade Driver 600mm (Genuine)', 'مساحة زجاج أمامي - جهة السائق 600 مم لهوندا أكورد من 2024 إلى 2025. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 2024 إلى 2025
• المكان: الزجاج الأمامي، جهة السائق
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة الراكب رقمها 76630-30A-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Driver 600mm for Honda Accord 2024-2025.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 2024-2025
• Location: Windshield, driver side
• Quantity: One blade

Before you order
• The passenger-side blade is 76630-30A-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '7662030aa01 76620-30a-a01 7662030aa01 مساحه زجاج امامي - جهه السايق 600 مم هوندا اكورد 2024 الي 2025 - اصلي honda accord 2024-2025 wiper blade driver 600mm (genuine) honda مساحه زجاج امامي - جهه السايق 600 مم لهوندا اكورد من 2024 الي 2025. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade driver 600mm for honda accord 2024-2025. 2024 2025'),
  ('76630-30A-A01', 'مساحة زجاج أمامي - جهة الراكب 425 مم هوندا أكورد 2024 إلى 2025 - أصلي', 'Honda Accord 2024-2025 Wiper Blade Passenger 425mm (Genuine)', 'مساحة زجاج أمامي - جهة الراكب 425 مم هوندا أكورد 2024 إلى 2025 - أصلي', 'Honda Accord 2024-2025 Wiper Blade Passenger 425mm (Genuine)', 'مساحة زجاج أمامي - جهة الراكب 425 مم لهوندا أكورد من 2024 إلى 2025. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 2024 إلى 2025
• المكان: الزجاج الأمامي، جهة الراكب
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة السائق رقمها 76620-30A-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Passenger 425mm for Honda Accord 2024-2025.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 2024-2025
• Location: Windshield, passenger side
• Quantity: One blade

Before you order
• The driver-side blade is 76620-30A-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '7663030aa01 76630-30a-a01 7663030aa01 مساحه زجاج امامي - جهه الراكب 425 مم هوندا اكورد 2024 الي 2025 - اصلي honda accord 2024-2025 wiper blade passenger 425mm (genuine) honda مساحه زجاج امامي - جهه الراكب 425 مم لهوندا اكورد من 2024 الي 2025. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade passenger 425mm for honda accord 2024-2025. 2024 2025'),
  ('76622-T6P-H03', 'مطاط مساحة - جهة السائق 600 مم هوندا أكورد 2024 - أصلي', 'Honda Accord 2024 Wiper Refill Driver 600mm (Genuine)', 'مطاط مساحة - جهة السائق 600 مم هوندا أكورد 2024 - أصلي', 'Honda Accord 2024 Wiper Refill Driver 600mm (Genuine)', 'مطاط مساحة - جهة السائق 600 مم لهوندا أكورد موديل 2024. أسماء ثانية للقطعة: مطاط مساحات، ربل مساحة.

تجدّد المساحة بدون ما تغيّر هيكلها: تركّب المطاط الجديد مكان القديم وترجع تمسح الزجاج زين.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير على الزجاج
• المطاط ناشف أو متشقق، والهيكل سليم

تفاصيل القطعة
• الموديلات: هوندا أكورد 2024
• المكان: الزجاج الأمامي، جهة السائق
• الكمية: مطاط واحد

قبل ما تطلب
• المطاط فقط، بدون هيكل المساحة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Refill Driver 600mm for Honda Accord 2024.

Renews the wiper without replacing the frame: slide the new rubber in and it wipes cleanly again.

When to replace it
• Streaks or missed areas
• Squeaking on the glass
• Rubber dried out or cracked while the frame is still good

Part details
• Models: Honda Accord 2024
• Location: Windshield, driver side
• Quantity: One rubber insert

Before you order
• Rubber only; the blade frame is not included
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76622t6ph03 76622-t6p-h03 76622t6ph03 مطاط مساحه - جهه السايق 600 مم هوندا اكورد 2024 - اصلي honda accord 2024 wiper refill driver 600mm (genuine) honda مطاط مساحه - جهه السايق 600 مم لهوندا اكورد موديل 2024. اسماء ثانيه للقطعه: مطاط مساحات، ربل مساحه. wiper refill driver 600mm for honda accord 2024.'),
  ('76632-TZ3-A04', 'مطاط مساحة - جهة الراكب هوندا أكورد 2023 إلى 2025 - أصلي', 'Honda Accord 2023-2025 Wiper Refill Passenger (Genuine)', 'مطاط مساحة - جهة الراكب هوندا أكورد 2023 إلى 2025 - أصلي', 'Honda Accord 2023-2025 Wiper Refill Passenger (Genuine)', 'مطاط مساحة - جهة الراكب لهوندا أكورد من 2023 إلى 2025. أسماء ثانية للقطعة: مطاط مساحات، ربل مساحة.

تجدّد المساحة بدون ما تغيّر هيكلها: تركّب المطاط الجديد مكان القديم وترجع تمسح الزجاج زين.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير على الزجاج
• المطاط ناشف أو متشقق، والهيكل سليم

تفاصيل القطعة
• الموديلات: هوندا أكورد 2023 إلى 2025
• المكان: الزجاج الأمامي، جهة الراكب
• الكمية: مطاط واحد

قبل ما تطلب
• المطاط فقط، بدون هيكل المساحة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Refill Passenger for Honda Accord 2023-2025.

Renews the wiper without replacing the frame: slide the new rubber in and it wipes cleanly again.

When to replace it
• Streaks or missed areas
• Squeaking on the glass
• Rubber dried out or cracked while the frame is still good

Part details
• Models: Honda Accord 2023-2025
• Location: Windshield, passenger side
• Quantity: One rubber insert

Before you order
• Rubber only; the blade frame is not included
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76632tz3a04 76632-tz3-a04 76632tz3a04 مطاط مساحه - جهه الراكب هوندا اكورد 2023 الي 2025 - اصلي honda accord 2023-2025 wiper refill passenger (genuine) honda مطاط مساحه - جهه الراكب لهوندا اكورد من 2023 الي 2025. اسماء ثانيه للقطعه: مطاط مساحات، ربل مساحه. wiper refill passenger for honda accord 2023-2025. 2023 2024 2025'),
  ('31110-5AG-Z01', 'سير مكينة (سير الدينمو) هوندا أكورد 2023 - أصلي', 'Honda Accord 2023 Serpentine Belt (Genuine)', 'سير مكينة (سير الدينمو) هوندا أكورد 2023 - أصلي', 'Honda Accord 2023 Serpentine Belt (Genuine)', 'سير مكينة (سير الدينمو) لهوندا أكورد موديل 2023، محرك 1.5 تيربو. أسماء ثانية للقطعة: سير دينمو، قايش.

يشغّل الدينمو وملحقات المكينة من حركة الكرنك.

متى يكون وقت التغيير؟
• صفير وقت التشغيل أو تشغيل المكيف
• تشققات أو لمعة على السير
• لمبة البطارية شغالة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2023
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: مقدمة المكينة
• الكمية: سير واحد

قبل ما تطلب
• افحص الشداد والبكرات مع السير
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Serpentine Belt for Honda Accord 2023, 1.5T.

Drives the alternator and engine accessories from the crankshaft.

When to replace it
• Squealing at start-up or when the A/C comes on
• Cracks or a glazed surface
• Battery light on

Part details
• Models: Honda Accord 2023
• Engine or trim: 1.5T
• Location: Front of the engine
• Quantity: One belt

Before you order
• Check the tensioner and pulleys along with the belt
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '311105agz01 31110-5ag-z01 311105agz01 سير مكينه (سير الدينمو) هوندا اكورد 2023 - اصلي honda accord 2023 serpentine belt (genuine) honda سير مكينه (سير الدينمو) لهوندا اكورد موديل 2023، محرك 1.5 تيربو. اسماء ثانيه للقطعه: سير دينمو، قايش. serpentine belt for honda accord 2023, 1.5t.'),
  ('30520-59B-033', 'كويل إشعال هوندا أكورد 2023 - أصلي', 'Honda Accord 2023 Ignition Coil (Genuine)', 'كويل إشعال هوندا أكورد 2023 - أصلي', 'Honda Accord 2023 Ignition Coil (Genuine)', 'كويل إشعال لهوندا أكورد موديل 2023، محرك 1.5 تيربو. أسماء ثانية للقطعة: كويلات، كويل بوجي.

يرفع كهرباء البطارية لجهد عالي ويوصلها للبوجي عشان يعطي الشرارة.

متى يكون وقت التغيير؟
• لمبة المكينة شغالة مع تفتفة
• رجّة أو ضعف وقت الدعس
• صعوبة في التشغيل

تفاصيل القطعة
• الموديلات: هوندا أكورد 2023
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: فوق البوجي على رأس المكينة
• الكمية: كويل واحد لسلندر واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر أول، عشان تعرف أي سلندر فيه المشكلة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Ignition Coil for Honda Accord 2023, 1.5T.

Steps battery voltage up to the high voltage the spark plug needs.

When to replace it
• Check-engine light with misfiring
• Hesitation or weak acceleration
• Hard starting

Part details
• Models: Honda Accord 2023
• Engine or trim: 1.5T
• Location: On top of the spark plug
• Quantity: One coil, for one cylinder

Before you order
• Scan the car first to find out which cylinder has the fault
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '3052059b033 30520-59b-033 3052059b033 كويل اشعال هوندا اكورد 2023 - اصلي honda accord 2023 ignition coil (genuine) honda كويل اشعال لهوندا اكورد موديل 2023، محرك 1.5 تيربو. اسماء ثانيه للقطعه: كويلات، كويل بوجي. ignition coil for honda accord 2023, 1.5t.'),
  ('31100-6NA-A01', 'دينمو (مولد كهرباء) هوندا أكورد 2023 - أصلي', 'Honda Accord 2023 Alternator (Genuine)', 'دينمو (مولد كهرباء) هوندا أكورد 2023 - أصلي', 'Honda Accord 2023 Alternator (Genuine)', 'دينمو (مولد كهرباء) لهوندا أكورد موديل 2023، محرك 1.5 تيربو. أسماء ثانية للقطعة: دينامو، شاحن البطارية.

يشحن البطارية ويغذّي كهرباء السيارة طول ما المكينة شغالة.

متى يكون وقت التغيير؟
• لمبة البطارية شغالة في الطبلون
• البطارية تفضى بسرعة أو الأنوار تضعف
• صوت ونين أو خشخشة من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2023
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: مقدمة المكينة، يشتغل على السير
• الكمية: دينمو واحد

قبل ما تطلب
• افحص البطارية والسير قبل ما تغيّر الدينمو
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Alternator for Honda Accord 2023, 1.5T.

Charges the battery and powers the car’s electrics while the engine is running.

When to replace it
• Battery light on the dashboard
• Battery going flat quickly or dimming lights
• Whining or rattling from the belt side

Part details
• Models: Honda Accord 2023
• Engine or trim: 1.5T
• Location: Front of the engine, driven by the belt
• Quantity: One alternator

Before you order
• Check the battery and belt before replacing the alternator
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '311006naa01 31100-6na-a01 311006naa01 دينمو (مولد كهرباء) هوندا اكورد 2023 - اصلي honda accord 2023 alternator (genuine) honda دينمو (مولد كهرباء) لهوندا اكورد موديل 2023، محرك 1.5 تيربو. اسماء ثانيه للقطعه: دينامو، شاحن البطاريه. alternator for honda accord 2023, 1.5t.'),
  ('17220-6A0-A00', 'فلتر هواء المكينة هوندا أكورد 2018 إلى 2022 (1.5 تيربو) - أصلي', 'Honda Accord 2018-2022 Engine Air Filter (1.5T) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 2018 إلى 2022 (1.5 تيربو) - أصلي', 'Honda Accord 2018-2022 Engine Air Filter (1.5T) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 2018 إلى 2022، محرك 1.5 تيربو. أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 2018-2022, 1.5T.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 1.5T
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '172206a0a00 17220-6a0-a00 172206a0a00 فلتر هواء المكينه هوندا اكورد 2018 الي 2022 (1.5 تيربو) - اصلي honda accord 2018-2022 engine air filter (1.5t) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 2018 الي 2022، محرك 1.5 تيربو. اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 2018-2022, 1.5t. 2018 2019 2020 2021 2022'),
  ('17220-6B2-A00', 'فلتر هواء المكينة هوندا أكورد 2018 إلى 2022 (2.0 تيربو) - أصلي', 'Honda Accord 2018-2022 Engine Air Filter (2.0T) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 2018 إلى 2022 (2.0 تيربو) - أصلي', 'Honda Accord 2018-2022 Engine Air Filter (2.0T) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 2018 إلى 2022، محرك 2.0 تيربو. أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: محرك 2.0 تيربو
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 2018-2022, 2.0T.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 2.0T
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '172206b2a00 17220-6b2-a00 172206b2a00 فلتر هواء المكينه هوندا اكورد 2018 الي 2022 (2.0 تيربو) - اصلي honda accord 2018-2022 engine air filter (2.0t) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 2018 الي 2022، محرك 2.0 تيربو. اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 2018-2022, 2.0t. 2018 2019 2020 2021 2022'),
  ('45022-TVA-A00', 'فحمات فرامل أمامية هوندا أكورد 2018 إلى 2022 (1.5 تيربو) - أصلي', 'Honda Accord 2018-2022 Front Brake Pads (1.5T) (Genuine)', 'فحمات فرامل أمامية هوندا أكورد 2018 إلى 2022 (1.5 تيربو) - أصلي', 'Honda Accord 2018-2022 Front Brake Pads (1.5T) (Genuine)', 'فحمات فرامل أمامية لهوندا أكورد من 2018 إلى 2022، محرك 1.5 تيربو. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب وتوقف السيارة. إذا خلصت، السيارة تاخذ مسافة أطول عشان توقف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: العجلات الأمامية
• الكمية: طقم للعجلتين الأماميتين، يمين ويسار

قبل ما تطلب
• افحص الهوبات مع الفحمات، وإذا فيها خدوش عميقة غيّرها معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Honda Accord 2018-2022, 1.5T.

Press on the brake disc to stop the car. Worn pads mean longer stopping distances and damaged discs.

When to replace it
• Squealing or metal grinding when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 1.5T
• Location: Front wheels
• Quantity: One set for both front wheels, left and right

Before you order
• Check the discs too and replace them if deeply scored
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45022tvaa00 45022-tva-a00 45022tvaa00 فحمات فرامل اماميه هوندا اكورد 2018 الي 2022 (1.5 تيربو) - اصلي honda accord 2018-2022 front brake pads (1.5t) (genuine) honda فحمات فرامل اماميه لهوندا اكورد من 2018 الي 2022، محرك 1.5 تيربو. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. front brake pads for honda accord 2018-2022, 1.5t. 2018 2019 2020 2021 2022'),
  ('45022-TVC-A51', 'فحمات فرامل أمامية هوندا أكورد 2018 إلى 2022 (2.0 تيربو وفئات Sport) - أصلي', 'Honda Accord 2018-2022 Front Brake Pads (2.0T and Sport trims) (Genuine)', 'فحمات فرامل أمامية هوندا أكورد 2018 إلى 2022 (2.0 تيربو وفئات Sport) - أصلي', 'Honda Accord 2018-2022 Front Brake Pads (2.0T and Sport trims) (Genuine)', 'فحمات فرامل أمامية لهوندا أكورد من 2018 إلى 2022، 2.0 تيربو وفئات Sport. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب وتوقف السيارة. إذا خلصت، السيارة تاخذ مسافة أطول عشان توقف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: 2.0 تيربو وفئات Sport
• المكان: العجلات الأمامية
• الكمية: طقم للعجلتين الأماميتين، يمين ويسار

قبل ما تطلب
• افحص الهوبات مع الفحمات، وإذا فيها خدوش عميقة غيّرها معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Honda Accord 2018-2022, 2.0T and Sport trims.

Press on the brake disc to stop the car. Worn pads mean longer stopping distances and damaged discs.

When to replace it
• Squealing or metal grinding when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 2.0T and Sport trims
• Location: Front wheels
• Quantity: One set for both front wheels, left and right

Before you order
• Check the discs too and replace them if deeply scored
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45022tvca51 45022-tvc-a51 45022tvca51 فحمات فرامل اماميه هوندا اكورد 2018 الي 2022 (2.0 تيربو وفيات sport) - اصلي honda accord 2018-2022 front brake pads (2.0t and sport trims) (genuine) honda فحمات فرامل اماميه لهوندا اكورد من 2018 الي 2022، 2.0 تيربو وفيات sport. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. front brake pads for honda accord 2018-2022, 2.0t and sport trims. 2018 2019 2020 2021 2022'),
  ('43022-TVA-A51', 'فحمات فرامل خلفية هوندا أكورد 2018 إلى 2021 - أصلي', 'Honda Accord 2018-2021 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية هوندا أكورد 2018 إلى 2021 - أصلي', 'Honda Accord 2018-2021 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية لهوندا أكورد من 2018 إلى 2021. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات. إذا خلصت، الفرملة تضعف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن من ورا وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2021
• المكان: العجلات الخلفية
• الكمية: طقم للعجلتين الخلفيتين، يمين ويسار

قبل ما تطلب
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Honda Accord 2018-2021.

Press on the rear brake discs and help the car stop steadily. Worn pads weaken braking and damage the discs.

When to replace it
• Squealing or metal grinding from the rear when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2018-2021
• Location: Rear wheels
• Quantity: One set for both rear wheels, left and right

Before you order
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '43022tvaa51 43022-tva-a51 43022tvaa51 فحمات فرامل خلفيه هوندا اكورد 2018 الي 2021 - اصلي honda accord 2018-2021 rear brake pads (genuine) honda فحمات فرامل خلفيه لهوندا اكورد من 2018 الي 2021. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. rear brake pads for honda accord 2018-2021. 2018 2019 2020 2021'),
  ('45251-TVC-A00', 'هوب فرامل أمامي هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Front Brake Disc (Genuine)', 'هوب فرامل أمامي هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Front Brake Disc (Genuine)', 'هوب فرامل أمامي لهوندا أكورد من 2018 إلى 2022، 2.0 تيربو وفئات Sport. أسماء ثانية للقطعة: ديسك فرامل، قرص فرامل.

القرص اللي تضغط عليه الفحمات عشان توقف العجلة. سلامة سطحه تفرق في قوة الفرملة وثباتها.

متى يكون وقت التغيير؟
• رجّة في الدركسون أو الدعسة وقت الفرملة
• خدوش عميقة أو حافة بارزة على الهوب
• صوت حك حتى مع فحمات جديدة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: 2.0 تيربو وفئات Sport
• المكان: العجلات الأمامية
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• يتغيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد من مقاس الهوب وعدد مسامير العجل قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Disc for Honda Accord 2018-2022, 2.0T and Sport trims.

The disc the pads grip to stop the wheel. Its condition decides how strong and steady the braking feels.

When to replace it
• Steering wheel or pedal shaking when braking
• Deep scores or a raised edge on the disc
• Grinding even with new pads

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 2.0T and Sport trims
• Location: Front wheels
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Check the disc size and number of wheel bolts before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45251tvca00 45251-tvc-a00 45251tvca00 هوب فرامل امامي هوندا اكورد 2018 الي 2022 - اصلي honda accord 2018-2022 front brake disc (genuine) honda هوب فرامل امامي لهوندا اكورد من 2018 الي 2022، 2.0 تيربو وفيات sport. اسماء ثانيه للقطعه: ديسك فرامل، قرص فرامل. front brake disc for honda accord 2018-2022, 2.0t and sport trims. 2018 2019 2020 2021 2022'),
  ('76620-TVA-A01', 'مساحة زجاج أمامي - جهة السائق 650 مم هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Wiper Blade Driver 650mm (Genuine)', 'مساحة زجاج أمامي - جهة السائق 650 مم هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Wiper Blade Driver 650mm (Genuine)', 'مساحة زجاج أمامي - جهة السائق 650 مم لهوندا أكورد من 2018 إلى 2022. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المكان: الزجاج الأمامي، جهة السائق
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة الراكب رقمها 76630-TVA-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Driver 650mm for Honda Accord 2018-2022.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 2018-2022
• Location: Windshield, driver side
• Quantity: One blade

Before you order
• The passenger-side blade is 76630-TVA-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76620tvaa01 76620-tva-a01 76620tvaa01 مساحه زجاج امامي - جهه السايق 650 مم هوندا اكورد 2018 الي 2022 - اصلي honda accord 2018-2022 wiper blade driver 650mm (genuine) honda مساحه زجاج امامي - جهه السايق 650 مم لهوندا اكورد من 2018 الي 2022. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade driver 650mm for honda accord 2018-2022. 2018 2019 2020 2021 2022'),
  ('76630-TVA-A01', 'مساحة زجاج أمامي - جهة الراكب 400 مم هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Wiper Blade Passenger 400mm (Genuine)', 'مساحة زجاج أمامي - جهة الراكب 400 مم هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Wiper Blade Passenger 400mm (Genuine)', 'مساحة زجاج أمامي - جهة الراكب 400 مم لهوندا أكورد من 2018 إلى 2022. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المكان: الزجاج الأمامي، جهة الراكب
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة السائق رقمها 76620-TVA-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Passenger 400mm for Honda Accord 2018-2022.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 2018-2022
• Location: Windshield, passenger side
• Quantity: One blade

Before you order
• The driver-side blade is 76620-TVA-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76630tvaa01 76630-tva-a01 76630tvaa01 مساحه زجاج امامي - جهه الراكب 400 مم هوندا اكورد 2018 الي 2022 - اصلي honda accord 2018-2022 wiper blade passenger 400mm (genuine) honda مساحه زجاج امامي - جهه الراكب 400 مم لهوندا اكورد من 2018 الي 2022. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade passenger 400mm for honda accord 2018-2022. 2018 2019 2020 2021 2022'),
  ('36531-6A0-A01', 'حساس أكسجين أمامي (حساس نسبة الهواء) هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Air-Fuel Ratio Sensor (Upstream) (Genuine)', 'حساس أكسجين أمامي (حساس نسبة الهواء) هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Air-Fuel Ratio Sensor (Upstream) (Genuine)', 'حساس أكسجين أمامي (حساس نسبة الهواء) لهوندا أكورد من 2018 إلى 2022، محرك 1.5 تيربو. أسماء ثانية للقطعة: سنسر أكسجين أمامي، حساس شكمان.

يقيس نسبة الهواء والبنزين في العادم، وعلى قراءته يضبط كمبيوتر المكينة الخليط.

متى يكون وقت التغيير؟
• لمبة المكينة شغالة
• زيادة في صرف البنزين
• ضعف في العزم أو رجّة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: قبل دبة التلوث، الأقرب للمكينة
• الكمية: حساس واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر قبل الشراء، وتأكد إن العطل في الحساس الأمامي
• الحساس الخلفي رقمه 36532-6A0-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Air-Fuel Ratio Sensor (Upstream) for Honda Accord 2018-2022, 1.5T.

Measures the air-fuel ratio in the exhaust so the engine computer can adjust the mixture.

When to replace it
• Check-engine light
• Higher fuel use
• Loss of power or rough running

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 1.5T
• Location: Before the catalytic converter, closest to the engine
• Quantity: One sensor

Before you order
• Scan the car before buying and confirm the fault is on the upstream sensor
• The downstream sensor is 36532-6A0-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '365316a0a01 36531-6a0-a01 365316a0a01 حساس اكسجين امامي (حساس نسبه الهواء) هوندا اكورد 2018 الي 2022 - اصلي honda accord 2018-2022 air-fuel ratio sensor (upstream) (genuine) honda حساس اكسجين امامي (حساس نسبه الهواء) لهوندا اكورد من 2018 الي 2022، محرك 1.5 تيربو. اسماء ثانيه للقطعه: سنسر اكسجين امامي، حساس شكمان. air-fuel ratio sensor (upstream) for honda accord 2018-2022, 1.5t. 2018 2019 2020 2021 2022'),
  ('36532-6A0-A01', 'حساس أكسجين خلفي هوندا أكورد 2018 إلى 2020 - أصلي', 'Honda Accord 2018-2020 Oxygen Sensor (Downstream) (Genuine)', 'حساس أكسجين خلفي هوندا أكورد 2018 إلى 2020 - أصلي', 'Honda Accord 2018-2020 Oxygen Sensor (Downstream) (Genuine)', 'حساس أكسجين خلفي لهوندا أكورد من 2018 إلى 2020، محرك 1.5 تيربو. أسماء ثانية للقطعة: سنسر أكسجين خلفي، حساس شكمان.

يراقب العادم بعد دبة التلوث ويبلّغ كمبيوتر المكينة إذا ضعف شغلها.

متى يكون وقت التغيير؟
• لمبة المكينة شغالة
• السيارة ما تعدّي فحص العادم في الفحص الدوري
• كود عطل يخص الحساس الخلفي

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2020
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: بعد دبة التلوث
• الكمية: حساس واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر قبل الشراء، وتأكد إن العطل في الحساس الخلفي
• الحساس الأمامي رقمه 36531-6A0-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oxygen Sensor (Downstream) for Honda Accord 2018-2020, 1.5T.

Monitors the exhaust after the catalytic converter and tells the engine computer if the converter is weakening.

When to replace it
• Check-engine light
• Failing the emissions test at periodic inspection
• A fault code for the downstream sensor

Part details
• Models: Honda Accord 2018-2020
• Engine or trim: 1.5T
• Location: After the catalytic converter
• Quantity: One sensor

Before you order
• Scan the car before buying and confirm the fault is on the downstream sensor
• The upstream sensor is 36531-6A0-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '365326a0a01 36532-6a0-a01 365326a0a01 حساس اكسجين خلفي هوندا اكورد 2018 الي 2020 - اصلي honda accord 2018-2020 oxygen sensor (downstream) (genuine) honda حساس اكسجين خلفي لهوندا اكورد من 2018 الي 2020، محرك 1.5 تيربو. اسماء ثانيه للقطعه: سنسر اكسجين خلفي، حساس شكمان. oxygen sensor (downstream) for honda accord 2018-2020, 1.5t. 2018 2019 2020'),
  ('19200-6A0-A01', 'طرمبة ماء هوندا أكورد 2018 إلى 2022 (1.5 تيربو) - أصلي', 'Honda Accord 2018-2022 Water Pump (1.5T) (Genuine)', 'طرمبة ماء هوندا أكورد 2018 إلى 2022 (1.5 تيربو) - أصلي', 'Honda Accord 2018-2022 Water Pump (1.5T) (Genuine)', 'طرمبة ماء لهوندا أكورد من 2018 إلى 2022، محرك 1.5 تيربو. أسماء ثانية للقطعة: مضخة ماء، طلمبة ماء.

تدوّر ماء الرديتر داخل المكينة عشان ما ترتفع حرارتها.

متى يكون وقت التغيير؟
• حرارة المكينة ترتفع
• تنقيط ماء من مقدمة المكينة
• ونين أو صوت حك من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: محرك 1.5 تيربو
• المكان: مقدمة المكينة
• الكمية: طرمبة وحدة

قبل ما تطلب
• لا تكمل سواقة والحرارة مرتفعة
• التركيب يحتاج ماء رديتر جديد
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Water Pump for Honda Accord 2018-2022, 1.5T.

Circulates coolant through the engine so it does not overheat.

When to replace it
• Engine temperature rising
• Coolant dripping from the front of the engine
• Whining or grinding from the belt side

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 1.5T
• Location: Front of the engine
• Quantity: One pump

Before you order
• Do not keep driving with the engine overheating
• New coolant is needed when fitting it
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '192006a0a01 19200-6a0-a01 192006a0a01 طرمبه ماء هوندا اكورد 2018 الي 2022 (1.5 تيربو) - اصلي honda accord 2018-2022 water pump (1.5t) (genuine) honda طرمبه ماء لهوندا اكورد من 2018 الي 2022، محرك 1.5 تيربو. اسماء ثانيه للقطعه: مضخه ماء، طلمبه ماء. water pump for honda accord 2018-2022, 1.5t. 2018 2019 2020 2021 2022'),
  ('19200-6B2-A01', 'طرمبة ماء هوندا أكورد 2018 إلى 2022 (2.0 تيربو) - أصلي', 'Honda Accord 2018-2022 Water Pump (2.0T) (Genuine)', 'طرمبة ماء هوندا أكورد 2018 إلى 2022 (2.0 تيربو) - أصلي', 'Honda Accord 2018-2022 Water Pump (2.0T) (Genuine)', 'طرمبة ماء لهوندا أكورد من 2018 إلى 2022، محرك 2.0 تيربو. أسماء ثانية للقطعة: مضخة ماء، طلمبة ماء.

تدوّر ماء الرديتر داخل المكينة عشان ما ترتفع حرارتها.

متى يكون وقت التغيير؟
• حرارة المكينة ترتفع
• تنقيط ماء من مقدمة المكينة
• ونين أو صوت حك من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: محرك 2.0 تيربو
• المكان: مقدمة المكينة
• الكمية: طرمبة وحدة

قبل ما تطلب
• لا تكمل سواقة والحرارة مرتفعة
• التركيب يحتاج ماء رديتر جديد
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Water Pump for Honda Accord 2018-2022, 2.0T.

Circulates coolant through the engine so it does not overheat.

When to replace it
• Engine temperature rising
• Coolant dripping from the front of the engine
• Whining or grinding from the belt side

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 2.0T
• Location: Front of the engine
• Quantity: One pump

Before you order
• Do not keep driving with the engine overheating
• New coolant is needed when fitting it
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '192006b2a01 19200-6b2-a01 192006b2a01 طرمبه ماء هوندا اكورد 2018 الي 2022 (2.0 تيربو) - اصلي honda accord 2018-2022 water pump (2.0t) (genuine) honda طرمبه ماء لهوندا اكورد من 2018 الي 2022، محرك 2.0 تيربو. اسماء ثانيه للقطعه: مضخه ماء، طلمبه ماء. water pump for honda accord 2018-2022, 2.0t. 2018 2019 2020 2021 2022'),
  ('31100-5PA-A02', 'دينمو (مولد كهرباء) هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Alternator (Genuine)', 'دينمو (مولد كهرباء) هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Alternator (Genuine)', 'دينمو (مولد كهرباء) لهوندا أكورد من 2018 إلى 2022، محرك 1.5 تيربو (يحل محل 31100-5PA-A01). أسماء ثانية للقطعة: دينامو، شاحن البطارية.

يشحن البطارية ويغذّي كهرباء السيارة طول ما المكينة شغالة.

متى يكون وقت التغيير؟
• لمبة البطارية شغالة في الطبلون
• البطارية تفضى بسرعة أو الأنوار تضعف
• صوت ونين أو خشخشة من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: محرك 1.5 تيربو (يحل محل 31100-5PA-A01)
• المكان: مقدمة المكينة، يشتغل على السير
• الكمية: دينمو واحد

قبل ما تطلب
• افحص البطارية والسير قبل ما تغيّر الدينمو
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Alternator for Honda Accord 2018-2022, 1.5T (supersedes 31100-5PA-A01).

Charges the battery and powers the car’s electrics while the engine is running.

When to replace it
• Battery light on the dashboard
• Battery going flat quickly or dimming lights
• Whining or rattling from the belt side

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 1.5T (supersedes 31100-5PA-A01)
• Location: Front of the engine, driven by the belt
• Quantity: One alternator

Before you order
• Check the battery and belt before replacing the alternator
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '311005paa02 31100-5pa-a02 311005paa02 دينمو (مولد كهرباء) هوندا اكورد 2018 الي 2022 - اصلي honda accord 2018-2022 alternator (genuine) honda دينمو (مولد كهرباء) لهوندا اكورد من 2018 الي 2022، محرك 1.5 تيربو (يحل محل 31100-5pa-a01). اسماء ثانيه للقطعه: دينامو، شاحن البطاريه. alternator for honda accord 2018-2022, 1.5t (supersedes 31100-5pa-a01). 2018 2019 2020 2021 2022'),
  ('44305-TVA-A51', 'عكس (محور) أمامي يمين هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Front Axle Right (Genuine)', 'عكس (محور) أمامي يمين هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Front Axle Right (Genuine)', 'عكس (محور) أمامي يمين لهوندا أكورد من 2018 إلى 2022، محرك 1.5 تيربو - CVT. أسماء ثانية للقطعة: عكوس، أكس أمامي.

ينقل الحركة من القير للعجلة الأمامية اليمين، ويخليها تلف وتتحرك مع المقصات بدون ما تنقطع الحركة.

متى يكون وقت التغيير؟
• طقطقة لما تلف الدركسون
• شحم حول جلدة العكس أو الجلدة مشقوقة
• رجّة وقت التسارع

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: محرك 1.5 تيربو - CVT
• المكان: العجلة الأمامية اليمين
• الكمية: عكس واحد

قبل ما تطلب
• عكس الجهة اليسار رقمه 44306-TVA-A51
• تأكد من نوع القير والمكينة قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Axle Right for Honda Accord 2018-2022, 1.5T CVT.

Carries drive from the transmission to the front right wheel while letting it steer and move with the suspension.

When to replace it
• Clicking when turning
• Grease around the CV boot, or a torn boot
• Vibration when accelerating

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 1.5T CVT
• Location: Front right wheel
• Quantity: One axle

Before you order
• The left-side axle is 44306-TVA-A51
• Check your transmission and engine type before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44305tvaa51 44305-tva-a51 44305tvaa51 عكس (محور) امامي يمين هوندا اكورد 2018 الي 2022 - اصلي honda accord 2018-2022 front axle right (genuine) honda عكس (محور) امامي يمين لهوندا اكورد من 2018 الي 2022، محرك 1.5 تيربو - cvt. اسماء ثانيه للقطعه: عكوس، اكس امامي. front axle right for honda accord 2018-2022, 1.5t cvt. 2018 2019 2020 2021 2022'),
  ('44306-TVA-A51', 'عكس (محور) أمامي يسار هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Front Axle Left (Genuine)', 'عكس (محور) أمامي يسار هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Front Axle Left (Genuine)', 'عكس (محور) أمامي يسار لهوندا أكورد من 2018 إلى 2022، محرك 1.5 تيربو - CVT. أسماء ثانية للقطعة: عكوس، أكس أمامي.

ينقل الحركة من القير للعجلة الأمامية اليسار، ويخليها تلف وتتحرك مع المقصات بدون ما تنقطع الحركة.

متى يكون وقت التغيير؟
• طقطقة لما تلف الدركسون
• شحم حول جلدة العكس أو الجلدة مشقوقة
• رجّة وقت التسارع

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: محرك 1.5 تيربو - CVT
• المكان: العجلة الأمامية اليسار
• الكمية: عكس واحد

قبل ما تطلب
• عكس الجهة اليمين رقمه 44305-TVA-A51
• تأكد من نوع القير والمكينة قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Axle Left for Honda Accord 2018-2022, 1.5T CVT.

Carries drive from the transmission to the front left wheel while letting it steer and move with the suspension.

When to replace it
• Clicking when turning
• Grease around the CV boot, or a torn boot
• Vibration when accelerating

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 1.5T CVT
• Location: Front left wheel
• Quantity: One axle

Before you order
• The right-side axle is 44305-TVA-A51
• Check your transmission and engine type before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44306tvaa51 44306-tva-a51 44306tvaa51 عكس (محور) امامي يسار هوندا اكورد 2018 الي 2022 - اصلي honda accord 2018-2022 front axle left (genuine) honda عكس (محور) امامي يسار لهوندا اكورد من 2018 الي 2022، محرك 1.5 تيربو - cvt. اسماء ثانيه للقطعه: عكوس، اكس امامي. front axle left for honda accord 2018-2022, 1.5t cvt. 2018 2019 2020 2021 2022'),
  ('12341-RPY-G01', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) لهوندا أكورد من 2018 إلى 2022، محرك 2.0 تيربو. أسماء ثانية للقطعة: وجه غطاء البلوف، جوان غطاء الصبابات.

تقفل الفراغ بين غطاء البلوف ورأس المكينة وتمنع تهريب الزيت.

متى يكون وقت التغيير؟
• زيت حول غطاء البلوف أو على جوانب المكينة
• ريحة زيت محروق
• زيت داخل حفر البواجي

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: محرك 2.0 تيربو
• المكان: تحت غطاء البلوف، فوق المكينة
• الكمية: جلدة وحدة

قبل ما تطلب
• نظّف السطح زين قبل التركيب عشان ما يرجع التهريب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Valve Cover Gasket for Honda Accord 2018-2022, 2.0T.

Seals the valve cover to the cylinder head and stops oil leaks.

When to replace it
• Oil around the valve cover or down the engine
• Burning oil smell
• Oil in the spark plug wells

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 2.0T
• Location: Under the valve cover, on top of the engine
• Quantity: One gasket

Before you order
• Clean the surface well before fitting so the leak does not come back
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '12341rpyg01 12341-rpy-g01 12341rpyg01 جلده غطاء البلوف (الصبابات) هوندا اكورد 2018 الي 2022 - اصلي honda accord 2018-2022 valve cover gasket (genuine) honda جلده غطاء البلوف (الصبابات) لهوندا اكورد من 2018 الي 2022، محرك 2.0 تيربو. اسماء ثانيه للقطعه: وجه غطاء البلوف، جوان غطاء الصبابات. valve cover gasket for honda accord 2018-2022, 2.0t. 2018 2019 2020 2021 2022'),
  ('19310-5MS-H01', 'ثرموستات مع الغطاء هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Thermostat with Cover (Genuine)', 'ثرموستات مع الغطاء هوندا أكورد 2018 إلى 2022 - أصلي', 'Honda Accord 2018-2022 Thermostat with Cover (Genuine)', 'ثرموستات مع الغطاء لهوندا أكورد من 2018 إلى 2022، محرك 2.0 تيربو. أسماء ثانية للقطعة: بلف حرارة، ثيرموستات.

يتحكم في مرور ماء الرديتر ويثبّت حرارة المكينة على الدرجة الصحيحة.

متى يكون وقت التغيير؟
• الحرارة ترتفع، أو تتأخر لين توصل الطبيعي
• الدفاية ما تسخن زين
• تنقيط ماء حول الثرموستات

تفاصيل القطعة
• الموديلات: هوندا أكورد 2018 إلى 2022
• المحرك أو الفئة: محرك 2.0 تيربو
• المكان: على خط ماء الرديتر في المكينة
• الكمية: قطعة وحدة

قبل ما تطلب
• لا تفتحه والمكينة حارة
• التركيب يحتاج ماء رديتر جديد
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Thermostat with Cover for Honda Accord 2018-2022, 2.0T.

Controls coolant flow and keeps the engine at the right temperature.

When to replace it
• Overheating, or taking too long to warm up
• Weak cabin heater
• Coolant dripping around the thermostat

Part details
• Models: Honda Accord 2018-2022
• Engine or trim: 2.0T
• Location: On the engine’s coolant line
• Quantity: One unit

Before you order
• Do not open it while the engine is hot
• New coolant is needed when fitting it
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '193105msh01 19310-5ms-h01 193105msh01 ثرموستات مع الغطاء هوندا اكورد 2018 الي 2022 - اصلي honda accord 2018-2022 thermostat with cover (genuine) honda ثرموستات مع الغطاء لهوندا اكورد من 2018 الي 2022، محرك 2.0 تيربو. اسماء ثانيه للقطعه: بلف حراره، ثيرموستات. thermostat with cover for honda accord 2018-2022, 2.0t. 2018 2019 2020 2021 2022'),
  ('17220-5A2-A00', 'فلتر هواء المكينة هوندا أكورد 2013 إلى 2017 (2.4 - 4 سلندر) - أصلي', 'Honda Accord 2013-2017 Engine Air Filter (2.4L 4-cyl) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 2013 إلى 2017 (2.4 - 4 سلندر) - أصلي', 'Honda Accord 2013-2017 Engine Air Filter (2.4L 4-cyl) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 2013 إلى 2017، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 2013-2017, 2.4L 4-cyl.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 2013-2017
• Engine or trim: 2.4L 4-cyl
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '172205a2a00 17220-5a2-a00 172205a2a00 فلتر هواء المكينه هوندا اكورد 2013 الي 2017 (2.4 - 4 سلندر) - اصلي honda accord 2013-2017 engine air filter (2.4l 4-cyl) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 2013 الي 2017، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 2013-2017, 2.4l 4-cyl. 2013 2014 2015 2016 2017'),
  ('17220-5G0-A00', 'فلتر هواء المكينة هوندا أكورد 2013 إلى 2017 (V6) - أصلي', 'Honda Accord 2013-2017 Engine Air Filter (V6) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 2013 إلى 2017 (V6) - أصلي', 'Honda Accord 2013-2017 Engine Air Filter (V6) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 2013 إلى 2017، محرك V6. أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المحرك أو الفئة: محرك V6
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 2013-2017, V6.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 2013-2017
• Engine or trim: V6
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '172205g0a00 17220-5g0-a00 172205g0a00 فلتر هواء المكينه هوندا اكورد 2013 الي 2017 (v6) - اصلي honda accord 2013-2017 engine air filter (v6) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 2013 الي 2017، محرك v6. اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 2013-2017, v6. 2013 2014 2015 2016 2017'),
  ('12290-5A2-A02', 'بوجي (شمعة احتراق) هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Spark Plug (Genuine)', 'بوجي (شمعة احتراق) هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Spark Plug (Genuine)', 'بوجي (شمعة احتراق) لهوندا أكورد من 2013 إلى 2017، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: بواجي، شمعات، بلك.

يعطي الشرارة اللي تحرق خليط البنزين والهواء داخل السلندر.

متى يكون وقت التغيير؟
• تفتفة أو رجّة والسيارة واقفة
• صعوبة في التشغيل
• ضعف في العزم أو زيادة في صرف البنزين

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: رأس المكينة، بوجي لكل سلندر
• الكمية: بوجي واحد، والمكينة تحتاج 4

قبل ما تطلب
• يفضّل تغيّر الطقم كامل مع بعض
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Spark Plug for Honda Accord 2013-2017, 2.4L 4-cyl.

Makes the spark that ignites the fuel and air mixture inside the cylinder.

When to replace it
• Rough idle or misfiring
• Hard starting
• Loss of power or higher fuel use

Part details
• Models: Honda Accord 2013-2017
• Engine or trim: 2.4L 4-cyl
• Location: Cylinder head, one plug per cylinder
• Quantity: One plug; the engine needs 4

Before you order
• Best replaced as a full set
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '122905a2a02 12290-5a2-a02 122905a2a02 بوجي (شمعه احتراق) هوندا اكورد 2013 الي 2017 - اصلي honda accord 2013-2017 spark plug (genuine) honda بوجي (شمعه احتراق) لهوندا اكورد من 2013 الي 2017، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: بواجي، شمعات، بلك. spark plug for honda accord 2013-2017, 2.4l 4-cyl. 2013 2014 2015 2016 2017'),
  ('45022-T2G-A01', 'فحمات فرامل أمامية هوندا أكورد 2013 إلى 2017 (فئات EX و EX-L و V6 و Sport) - أصلي', 'Honda Accord 2013-2017 Front Brake Pads (EX, EX-L, V6, Sport) (Genuine)', 'فحمات فرامل أمامية هوندا أكورد 2013 إلى 2017 (فئات EX و EX-L و V6 و Sport) - أصلي', 'Honda Accord 2013-2017 Front Brake Pads (EX, EX-L, V6, Sport) (Genuine)', 'فحمات فرامل أمامية لهوندا أكورد من 2013 إلى 2017، فئات EX و EX-L و V6 و Sport. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب وتوقف السيارة. إذا خلصت، السيارة تاخذ مسافة أطول عشان توقف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المحرك أو الفئة: فئات EX و EX-L و V6 و Sport
• المكان: العجلات الأمامية
• الكمية: طقم للعجلتين الأماميتين، يمين ويسار

قبل ما تطلب
• افحص الهوبات مع الفحمات، وإذا فيها خدوش عميقة غيّرها معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Honda Accord 2013-2017, EX, EX-L, V6, Sport.

Press on the brake disc to stop the car. Worn pads mean longer stopping distances and damaged discs.

When to replace it
• Squealing or metal grinding when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2013-2017
• Engine or trim: EX, EX-L, V6, Sport
• Location: Front wheels
• Quantity: One set for both front wheels, left and right

Before you order
• Check the discs too and replace them if deeply scored
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45022t2ga01 45022-t2g-a01 45022t2ga01 فحمات فرامل اماميه هوندا اكورد 2013 الي 2017 (فيات ex و ex-l و v6 و sport) - اصلي honda accord 2013-2017 front brake pads (ex, ex-l, v6, sport) (genuine) honda فحمات فرامل اماميه لهوندا اكورد من 2013 الي 2017، فيات ex و ex-l و v6 و sport. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. front brake pads for honda accord 2013-2017, ex, ex-l, v6, sport. 2013 2014 2015 2016 2017'),
  ('45022-T2F-A01', 'فحمات فرامل أمامية هوندا أكورد 2013 إلى 2017 (فئات LX و LX-S) - أصلي', 'Honda Accord 2013-2017 Front Brake Pads (LX / LX-S) (Genuine)', 'فحمات فرامل أمامية هوندا أكورد 2013 إلى 2017 (فئات LX و LX-S) - أصلي', 'Honda Accord 2013-2017 Front Brake Pads (LX / LX-S) (Genuine)', 'فحمات فرامل أمامية لهوندا أكورد من 2013 إلى 2017، فئات LX و LX-S. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب وتوقف السيارة. إذا خلصت، السيارة تاخذ مسافة أطول عشان توقف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المحرك أو الفئة: فئات LX و LX-S
• المكان: العجلات الأمامية
• الكمية: طقم للعجلتين الأماميتين، يمين ويسار

قبل ما تطلب
• افحص الهوبات مع الفحمات، وإذا فيها خدوش عميقة غيّرها معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Honda Accord 2013-2017, LX / LX-S.

Press on the brake disc to stop the car. Worn pads mean longer stopping distances and damaged discs.

When to replace it
• Squealing or metal grinding when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2013-2017
• Engine or trim: LX / LX-S
• Location: Front wheels
• Quantity: One set for both front wheels, left and right

Before you order
• Check the discs too and replace them if deeply scored
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45022t2fa01 45022-t2f-a01 45022t2fa01 فحمات فرامل اماميه هوندا اكورد 2013 الي 2017 (فيات lx و lx-s) - اصلي honda accord 2013-2017 front brake pads (lx / lx-s) (genuine) honda فحمات فرامل اماميه لهوندا اكورد من 2013 الي 2017، فيات lx و lx-s. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. front brake pads for honda accord 2013-2017, lx / lx-s. 2013 2014 2015 2016 2017'),
  ('42510-T2F-A00', 'هوب فرامل خلفي هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Rear Brake Disc (Genuine)', 'هوب فرامل خلفي هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Rear Brake Disc (Genuine)', 'هوب فرامل خلفي لهوندا أكورد من 2013 إلى 2017. أسماء ثانية للقطعة: ديسك فرامل، قرص فرامل.

القرص الخلفي اللي تضغط عليه الفحمات عشان توقف العجلة.

متى يكون وقت التغيير؟
• رجّة في السيارة وقت الفرملة
• خدوش عميقة أو حافة بارزة على الهوب
• صوت حك من ورا حتى مع فحمات جديدة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المكان: العجلات الخلفية
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• يتغيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Disc for Honda Accord 2013-2017.

The rear disc the pads grip to stop the wheel.

When to replace it
• Vibration when braking
• Deep scores or a raised edge on the disc
• Grinding from the rear even with new pads

Part details
• Models: Honda Accord 2013-2017
• Location: Rear wheels
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Make sure your car has rear discs, not drums
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '42510t2fa00 42510-t2f-a00 42510t2fa00 هوب فرامل خلفي هوندا اكورد 2013 الي 2017 - اصلي honda accord 2013-2017 rear brake disc (genuine) honda هوب فرامل خلفي لهوندا اكورد من 2013 الي 2017. اسماء ثانيه للقطعه: ديسك فرامل، قرص فرامل. rear brake disc for honda accord 2013-2017. 2013 2014 2015 2016 2017'),
  ('44300-T2A-A51', 'رمان بلي عجلة أمامي كامل هوندا أكورد 2013 إلى 2015 - أصلي', 'Honda Accord 2013-2015 Front Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة أمامي هوندا أكورد 2013 إلى 2015 - أصلي', 'Honda Accord 2013-2015 Front Wheel Bearing (Genuine)', 'رمان بلي عجلة أمامي لهوندا أكورد من 2013 إلى 2015. أسماء ثانية للقطعة: رولمان بلي، بيرنج عجلة.

يخلي العجلة الأمامية تدور بسلاسة ويشيل حملها.

متى يكون وقت التغيير؟
• ونين يزيد مع السرعة
• الصوت يتغيّر لما تلف الدركسون
• رخاوة أو اهتزاز في العجلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2015
• المكان: العجلات الأمامية
• الكمية: بلي واحد لعجلة وحدة

قبل ما تطلب
• البلي فقط، بدون الصرة (الهب)
• التركيب يحتاج مكبس، فيفضّل عند ورشة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Wheel Bearing for Honda Accord 2013-2015.

Lets the front wheel spin smoothly while carrying its load.

When to replace it
• A hum that gets louder with speed
• The noise changes when you turn the steering wheel
• Play or vibration in the wheel

Part details
• Models: Honda Accord 2013-2015
• Location: Front wheels
• Quantity: One bearing, for one wheel

Before you order
• Bearing only; the wheel hub is not included
• Needs a press to fit, so a workshop is recommended
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44300t2aa51 44300-t2a-a51 44300t2aa51 رمان بلي عجله امامي هوندا اكورد 2013 الي 2015 - اصلي honda accord 2013-2015 front wheel bearing (genuine) honda رمان بلي عجله امامي لهوندا اكورد من 2013 الي 2015. اسماء ثانيه للقطعه: رولمان بلي، بيرنج عجله. front wheel bearing for honda accord 2013-2015. 2013 2014 2015'),
  ('44300-T2A-A61', 'رمان بلي عجلة أمامي كامل هوندا أكورد 2016 إلى 2017 - أصلي', 'Honda Accord 2016-2017 Front Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة أمامي هوندا أكورد 2016 إلى 2017 - أصلي', 'Honda Accord 2016-2017 Front Wheel Bearing (Genuine)', 'رمان بلي عجلة أمامي لهوندا أكورد من 2016 إلى 2017. أسماء ثانية للقطعة: رولمان بلي، بيرنج عجلة.

يخلي العجلة الأمامية تدور بسلاسة ويشيل حملها.

متى يكون وقت التغيير؟
• ونين يزيد مع السرعة
• الصوت يتغيّر لما تلف الدركسون
• رخاوة أو اهتزاز في العجلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2016 إلى 2017
• المكان: العجلات الأمامية
• الكمية: بلي واحد لعجلة وحدة

قبل ما تطلب
• البلي فقط، بدون الصرة (الهب)
• التركيب يحتاج مكبس، فيفضّل عند ورشة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Wheel Bearing for Honda Accord 2016-2017.

Lets the front wheel spin smoothly while carrying its load.

When to replace it
• A hum that gets louder with speed
• The noise changes when you turn the steering wheel
• Play or vibration in the wheel

Part details
• Models: Honda Accord 2016-2017
• Location: Front wheels
• Quantity: One bearing, for one wheel

Before you order
• Bearing only; the wheel hub is not included
• Needs a press to fit, so a workshop is recommended
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44300t2aa61 44300-t2a-a61 44300t2aa61 رمان بلي عجله امامي هوندا اكورد 2016 الي 2017 - اصلي honda accord 2016-2017 front wheel bearing (genuine) honda رمان بلي عجله امامي لهوندا اكورد من 2016 الي 2017. اسماء ثانيه للقطعه: رولمان بلي، بيرنج عجله. front wheel bearing for honda accord 2016-2017. 2016 2017'),
  ('42200-T2A-A51', 'رمان بلي عجلة خلفي كامل هوندا أكورد 2013 إلى 2015 - أصلي', 'Honda Accord 2013-2015 Rear Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة خلفي كامل هوندا أكورد 2013 إلى 2015 - أصلي', 'Honda Accord 2013-2015 Rear Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة خلفي كامل لهوندا أكورد من 2013 إلى 2015. أسماء ثانية للقطعة: رولمان بلي، صرة خلفية، بيرنج عجلة.

يخلي العجلة الخلفية تدور بسلاسة. القطعة كاملة: البلي مع الصرة اللي تتركب عليها العجلة.

متى يكون وقت التغيير؟
• ونين من ورا يزيد مع السرعة
• رخاوة أو اهتزاز في العجلة الخلفية
• لمبة ABS شغالة مع صوت من العجلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2015
• المكان: العجلات الخلفية
• الكمية: قطعة وحدة لعجلة وحدة

قبل ما تطلب
• تأكد من نوع الفرامل الخلفية (هوبات أو درامات) قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Hub Bearing Assembly for Honda Accord 2013-2015.

Lets the rear wheel spin smoothly. A complete unit: the bearing together with the hub the wheel bolts onto.

When to replace it
• A hum from the rear that gets louder with speed
• Play or vibration in the rear wheel
• ABS light together with wheel noise

Part details
• Models: Honda Accord 2013-2015
• Location: Rear wheels
• Quantity: One unit, for one wheel

Before you order
• Check your rear brake type (disc or drum) before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '42200t2aa51 42200-t2a-a51 42200t2aa51 رمان بلي عجله خلفي كامل هوندا اكورد 2013 الي 2015 - اصلي honda accord 2013-2015 rear hub bearing assembly (genuine) honda رمان بلي عجله خلفي كامل لهوندا اكورد من 2013 الي 2015. اسماء ثانيه للقطعه: رولمان بلي، صره خلفيه، بيرنج عجله. rear hub bearing assembly for honda accord 2013-2015. 2013 2014 2015'),
  ('76620-T2F-A01', 'مساحة زجاج أمامي - جهة السائق هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Wiper Blade Driver (Genuine)', 'مساحة زجاج أمامي - جهة السائق هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Wiper Blade Driver (Genuine)', 'مساحة زجاج أمامي - جهة السائق لهوندا أكورد من 2013 إلى 2017. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المكان: الزجاج الأمامي، جهة السائق
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة الراكب رقمها 76630-T2F-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Driver for Honda Accord 2013-2017.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 2013-2017
• Location: Windshield, driver side
• Quantity: One blade

Before you order
• The passenger-side blade is 76630-T2F-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76620t2fa01 76620-t2f-a01 76620t2fa01 مساحه زجاج امامي - جهه السايق هوندا اكورد 2013 الي 2017 - اصلي honda accord 2013-2017 wiper blade driver (genuine) honda مساحه زجاج امامي - جهه السايق لهوندا اكورد من 2013 الي 2017. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade driver for honda accord 2013-2017. 2013 2014 2015 2016 2017'),
  ('76630-T2F-A01', 'مساحة زجاج أمامي - جهة الراكب هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Wiper Blade Passenger (Genuine)', 'مساحة زجاج أمامي - جهة الراكب هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Wiper Blade Passenger (Genuine)', 'مساحة زجاج أمامي - جهة الراكب لهوندا أكورد من 2013 إلى 2017. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المكان: الزجاج الأمامي، جهة الراكب
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة السائق رقمها 76620-T2F-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Passenger for Honda Accord 2013-2017.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 2013-2017
• Location: Windshield, passenger side
• Quantity: One blade

Before you order
• The driver-side blade is 76620-T2F-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76630t2fa01 76630-t2f-a01 76630t2fa01 مساحه زجاج امامي - جهه الراكب هوندا اكورد 2013 الي 2017 - اصلي honda accord 2013-2017 wiper blade passenger (genuine) honda مساحه زجاج امامي - جهه الراكب لهوندا اكورد من 2013 الي 2017. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade passenger for honda accord 2013-2017. 2013 2014 2015 2016 2017'),
  ('36531-5A2-A01', 'حساس أكسجين أمامي (حساس نسبة الهواء) هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Air-Fuel Ratio Sensor (Upstream) (Genuine)', 'حساس أكسجين أمامي (حساس نسبة الهواء) هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Air-Fuel Ratio Sensor (Upstream) (Genuine)', 'حساس أكسجين أمامي (حساس نسبة الهواء) لهوندا أكورد من 2013 إلى 2017، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: سنسر أكسجين أمامي، حساس شكمان.

يقيس نسبة الهواء والبنزين في العادم، وعلى قراءته يضبط كمبيوتر المكينة الخليط.

متى يكون وقت التغيير؟
• لمبة المكينة شغالة
• زيادة في صرف البنزين
• ضعف في العزم أو رجّة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: قبل دبة التلوث، الأقرب للمكينة
• الكمية: حساس واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر قبل الشراء، وتأكد إن العطل في الحساس الأمامي
• الحساس الخلفي رقمه 36532-5A2-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Air-Fuel Ratio Sensor (Upstream) for Honda Accord 2013-2017, 2.4L 4-cyl.

Measures the air-fuel ratio in the exhaust so the engine computer can adjust the mixture.

When to replace it
• Check-engine light
• Higher fuel use
• Loss of power or rough running

Part details
• Models: Honda Accord 2013-2017
• Engine or trim: 2.4L 4-cyl
• Location: Before the catalytic converter, closest to the engine
• Quantity: One sensor

Before you order
• Scan the car before buying and confirm the fault is on the upstream sensor
• The downstream sensor is 36532-5A2-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '365315a2a01 36531-5a2-a01 365315a2a01 حساس اكسجين امامي (حساس نسبه الهواء) هوندا اكورد 2013 الي 2017 - اصلي honda accord 2013-2017 air-fuel ratio sensor (upstream) (genuine) honda حساس اكسجين امامي (حساس نسبه الهواء) لهوندا اكورد من 2013 الي 2017، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: سنسر اكسجين امامي، حساس شكمان. air-fuel ratio sensor (upstream) for honda accord 2013-2017, 2.4l 4-cyl. 2013 2014 2015 2016 2017'),
  ('36532-5A2-A01', 'حساس أكسجين خلفي هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Oxygen Sensor (Downstream) (Genuine)', 'حساس أكسجين خلفي هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Oxygen Sensor (Downstream) (Genuine)', 'حساس أكسجين خلفي لهوندا أكورد من 2013 إلى 2017، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: سنسر أكسجين خلفي، حساس شكمان.

يراقب العادم بعد دبة التلوث ويبلّغ كمبيوتر المكينة إذا ضعف شغلها.

متى يكون وقت التغيير؟
• لمبة المكينة شغالة
• السيارة ما تعدّي فحص العادم في الفحص الدوري
• كود عطل يخص الحساس الخلفي

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: بعد دبة التلوث
• الكمية: حساس واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر قبل الشراء، وتأكد إن العطل في الحساس الخلفي
• الحساس الأمامي رقمه 36531-5A2-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oxygen Sensor (Downstream) for Honda Accord 2013-2017, 2.4L 4-cyl.

Monitors the exhaust after the catalytic converter and tells the engine computer if the converter is weakening.

When to replace it
• Check-engine light
• Failing the emissions test at periodic inspection
• A fault code for the downstream sensor

Part details
• Models: Honda Accord 2013-2017
• Engine or trim: 2.4L 4-cyl
• Location: After the catalytic converter
• Quantity: One sensor

Before you order
• Scan the car before buying and confirm the fault is on the downstream sensor
• The upstream sensor is 36531-5A2-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '365325a2a01 36532-5a2-a01 365325a2a01 حساس اكسجين خلفي هوندا اكورد 2013 الي 2017 - اصلي honda accord 2013-2017 oxygen sensor (downstream) (genuine) honda حساس اكسجين خلفي لهوندا اكورد من 2013 الي 2017، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: سنسر اكسجين خلفي، حساس شكمان. oxygen sensor (downstream) for honda accord 2013-2017, 2.4l 4-cyl. 2013 2014 2015 2016 2017'),
  ('12341-5A2-A01', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) لهوندا أكورد من 2013 إلى 2017، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: وجه غطاء البلوف، جوان غطاء الصبابات.

تقفل الفراغ بين غطاء البلوف ورأس المكينة وتمنع تهريب الزيت.

متى يكون وقت التغيير؟
• زيت حول غطاء البلوف أو على جوانب المكينة
• ريحة زيت محروق
• زيت داخل حفر البواجي

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: تحت غطاء البلوف، فوق المكينة
• الكمية: جلدة وحدة

قبل ما تطلب
• نظّف السطح زين قبل التركيب عشان ما يرجع التهريب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Valve Cover Gasket for Honda Accord 2013-2017, 2.4L 4-cyl.

Seals the valve cover to the cylinder head and stops oil leaks.

When to replace it
• Oil around the valve cover or down the engine
• Burning oil smell
• Oil in the spark plug wells

Part details
• Models: Honda Accord 2013-2017
• Engine or trim: 2.4L 4-cyl
• Location: Under the valve cover, on top of the engine
• Quantity: One gasket

Before you order
• Clean the surface well before fitting so the leak does not come back
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '123415a2a01 12341-5a2-a01 123415a2a01 جلده غطاء البلوف (الصبابات) هوندا اكورد 2013 الي 2017 - اصلي honda accord 2013-2017 valve cover gasket (genuine) honda جلده غطاء البلوف (الصبابات) لهوندا اكورد من 2013 الي 2017، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: وجه غطاء البلوف، جوان غطاء الصبابات. valve cover gasket for honda accord 2013-2017, 2.4l 4-cyl. 2013 2014 2015 2016 2017'),
  ('19200-5A2-A01', 'طرمبة ماء هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Water Pump (Genuine)', 'طرمبة ماء هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Water Pump (Genuine)', 'طرمبة ماء لهوندا أكورد من 2013 إلى 2017، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: مضخة ماء، طلمبة ماء.

تدوّر ماء الرديتر داخل المكينة عشان ما ترتفع حرارتها.

متى يكون وقت التغيير؟
• حرارة المكينة ترتفع
• تنقيط ماء من مقدمة المكينة
• ونين أو صوت حك من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: مقدمة المكينة
• الكمية: طرمبة وحدة

قبل ما تطلب
• لا تكمل سواقة والحرارة مرتفعة
• التركيب يحتاج ماء رديتر جديد
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Water Pump for Honda Accord 2013-2017, 2.4L 4-cyl.

Circulates coolant through the engine so it does not overheat.

When to replace it
• Engine temperature rising
• Coolant dripping from the front of the engine
• Whining or grinding from the belt side

Part details
• Models: Honda Accord 2013-2017
• Engine or trim: 2.4L 4-cyl
• Location: Front of the engine
• Quantity: One pump

Before you order
• Do not keep driving with the engine overheating
• New coolant is needed when fitting it
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '192005a2a01 19200-5a2-a01 192005a2a01 طرمبه ماء هوندا اكورد 2013 الي 2017 - اصلي honda accord 2013-2017 water pump (genuine) honda طرمبه ماء لهوندا اكورد من 2013 الي 2017، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: مضخه ماء، طلمبه ماء. water pump for honda accord 2013-2017, 2.4l 4-cyl. 2013 2014 2015 2016 2017'),
  ('31100-5A2-A02', 'دينمو (مولد كهرباء) هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Alternator (Genuine)', 'دينمو (مولد كهرباء) هوندا أكورد 2013 إلى 2017 - أصلي', 'Honda Accord 2013-2017 Alternator (Genuine)', 'دينمو (مولد كهرباء) لهوندا أكورد من 2013 إلى 2017، محرك 2.4 - CVT. أسماء ثانية للقطعة: دينامو، شاحن البطارية.

يشحن البطارية ويغذّي كهرباء السيارة طول ما المكينة شغالة.

متى يكون وقت التغيير؟
• لمبة البطارية شغالة في الطبلون
• البطارية تفضى بسرعة أو الأنوار تضعف
• صوت ونين أو خشخشة من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2013 إلى 2017
• المحرك أو الفئة: محرك 2.4 - CVT
• المكان: مقدمة المكينة، يشتغل على السير
• الكمية: دينمو واحد

قبل ما تطلب
• افحص البطارية والسير قبل ما تغيّر الدينمو
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Alternator for Honda Accord 2013-2017, 2.4L CVT.

Charges the battery and powers the car’s electrics while the engine is running.

When to replace it
• Battery light on the dashboard
• Battery going flat quickly or dimming lights
• Whining or rattling from the belt side

Part details
• Models: Honda Accord 2013-2017
• Engine or trim: 2.4L CVT
• Location: Front of the engine, driven by the belt
• Quantity: One alternator

Before you order
• Check the battery and belt before replacing the alternator
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '311005a2a02 31100-5a2-a02 311005a2a02 دينمو (مولد كهرباء) هوندا اكورد 2013 الي 2017 - اصلي honda accord 2013-2017 alternator (genuine) honda دينمو (مولد كهرباء) لهوندا اكورد من 2013 الي 2017، محرك 2.4 - cvt. اسماء ثانيه للقطعه: دينامو، شاحن البطاريه. alternator for honda accord 2013-2017, 2.4l cvt. 2013 2014 2015 2016 2017'),
  ('44305-T2A-A21', 'عكس (محور) أمامي يمين هوندا أكورد 2015 إلى 2017 - أصلي', 'Honda Accord 2015-2017 Front Axle Right (Genuine)', 'عكس (محور) أمامي يمين هوندا أكورد 2015 إلى 2017 - أصلي', 'Honda Accord 2015-2017 Front Axle Right (Genuine)', 'عكس (محور) أمامي يمين لهوندا أكورد من 2015 إلى 2017، محرك 2.4 - CVT. أسماء ثانية للقطعة: عكوس، أكس أمامي.

ينقل الحركة من القير للعجلة الأمامية اليمين، ويخليها تلف وتتحرك مع المقصات بدون ما تنقطع الحركة.

متى يكون وقت التغيير؟
• طقطقة لما تلف الدركسون
• شحم حول جلدة العكس أو الجلدة مشقوقة
• رجّة وقت التسارع

تفاصيل القطعة
• الموديلات: هوندا أكورد 2015 إلى 2017
• المحرك أو الفئة: محرك 2.4 - CVT
• المكان: العجلة الأمامية اليمين
• الكمية: عكس واحد

قبل ما تطلب
• عكس الجهة اليسار رقمه 44306-T2A-A21
• تأكد من نوع القير والمكينة قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Axle Right for Honda Accord 2015-2017, 2.4L CVT.

Carries drive from the transmission to the front right wheel while letting it steer and move with the suspension.

When to replace it
• Clicking when turning
• Grease around the CV boot, or a torn boot
• Vibration when accelerating

Part details
• Models: Honda Accord 2015-2017
• Engine or trim: 2.4L CVT
• Location: Front right wheel
• Quantity: One axle

Before you order
• The left-side axle is 44306-T2A-A21
• Check your transmission and engine type before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44305t2aa21 44305-t2a-a21 44305t2aa21 عكس (محور) امامي يمين هوندا اكورد 2015 الي 2017 - اصلي honda accord 2015-2017 front axle right (genuine) honda عكس (محور) امامي يمين لهوندا اكورد من 2015 الي 2017، محرك 2.4 - cvt. اسماء ثانيه للقطعه: عكوس، اكس امامي. front axle right for honda accord 2015-2017, 2.4l cvt. 2015 2016 2017'),
  ('44306-T2A-A21', 'عكس (محور) أمامي يسار هوندا أكورد 2015 إلى 2017 - أصلي', 'Honda Accord 2015-2017 Front Axle Left (Genuine)', 'عكس (محور) أمامي يسار هوندا أكورد 2015 إلى 2017 - أصلي', 'Honda Accord 2015-2017 Front Axle Left (Genuine)', 'عكس (محور) أمامي يسار لهوندا أكورد من 2015 إلى 2017، محرك 2.4 - CVT. أسماء ثانية للقطعة: عكوس، أكس أمامي.

ينقل الحركة من القير للعجلة الأمامية اليسار، ويخليها تلف وتتحرك مع المقصات بدون ما تنقطع الحركة.

متى يكون وقت التغيير؟
• طقطقة لما تلف الدركسون
• شحم حول جلدة العكس أو الجلدة مشقوقة
• رجّة وقت التسارع

تفاصيل القطعة
• الموديلات: هوندا أكورد 2015 إلى 2017
• المحرك أو الفئة: محرك 2.4 - CVT
• المكان: العجلة الأمامية اليسار
• الكمية: عكس واحد

قبل ما تطلب
• عكس الجهة اليمين رقمه 44305-T2A-A21
• تأكد من نوع القير والمكينة قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Axle Left for Honda Accord 2015-2017, 2.4L CVT.

Carries drive from the transmission to the front left wheel while letting it steer and move with the suspension.

When to replace it
• Clicking when turning
• Grease around the CV boot, or a torn boot
• Vibration when accelerating

Part details
• Models: Honda Accord 2015-2017
• Engine or trim: 2.4L CVT
• Location: Front left wheel
• Quantity: One axle

Before you order
• The right-side axle is 44305-T2A-A21
• Check your transmission and engine type before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44306t2aa21 44306-t2a-a21 44306t2aa21 عكس (محور) امامي يسار هوندا اكورد 2015 الي 2017 - اصلي honda accord 2015-2017 front axle left (genuine) honda عكس (محور) امامي يسار لهوندا اكورد من 2015 الي 2017، محرك 2.4 - cvt. اسماء ثانيه للقطعه: عكوس، اكس امامي. front axle left for honda accord 2015-2017, 2.4l cvt. 2015 2016 2017'),
  ('17220-R40-A00', 'فلتر هواء المكينة هوندا أكورد 2008 إلى 2012 (2.4 - 4 سلندر) - أصلي', 'Honda Accord 2008-2012 Engine Air Filter (2.4L 4-cyl) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 2008 إلى 2012 (2.4 - 4 سلندر) - أصلي', 'Honda Accord 2008-2012 Engine Air Filter (2.4L 4-cyl) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 2008 إلى 2012، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 2008-2012, 2.4L 4-cyl.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 2008-2012
• Engine or trim: 2.4L 4-cyl
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '17220r40a00 17220-r40-a00 17220r40a00 فلتر هواء المكينه هوندا اكورد 2008 الي 2012 (2.4 - 4 سلندر) - اصلي honda accord 2008-2012 engine air filter (2.4l 4-cyl) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 2008 الي 2012، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 2008-2012, 2.4l 4-cyl. 2008 2009 2010 2011 2012'),
  ('17220-R70-A00', 'فلتر هواء المكينة هوندا أكورد 2008 إلى 2012 (V6) - أصلي', 'Honda Accord 2008-2012 Engine Air Filter (V6) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 2008 إلى 2012 (V6) - أصلي', 'Honda Accord 2008-2012 Engine Air Filter (V6) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 2008 إلى 2012، محرك V6. أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المحرك أو الفئة: محرك V6
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 2008-2012, V6.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 2008-2012
• Engine or trim: V6
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '17220r70a00 17220-r70-a00 17220r70a00 فلتر هواء المكينه هوندا اكورد 2008 الي 2012 (v6) - اصلي honda accord 2008-2012 engine air filter (v6) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 2008 الي 2012، محرك v6. اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 2008-2012, v6. 2008 2009 2010 2011 2012'),
  ('12290-R40-A02', 'بوجي (شمعة احتراق) Denso هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Spark Plug Denso (Genuine)', 'بوجي (شمعة احتراق) Denso هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Spark Plug Denso (Genuine)', 'بوجي (شمعة احتراق) Denso لهوندا أكورد من 2008 إلى 2012، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: بواجي، شمعات، بلك.

يعطي الشرارة اللي تحرق خليط البنزين والهواء داخل السلندر.

متى يكون وقت التغيير؟
• تفتفة أو رجّة والسيارة واقفة
• صعوبة في التشغيل
• ضعف في العزم أو زيادة في صرف البنزين

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: رأس المكينة، بوجي لكل سلندر
• الكمية: بوجي واحد، والمكينة تحتاج 4

قبل ما تطلب
• يفضّل تغيّر الطقم كامل مع بعض
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Spark Plug Denso for Honda Accord 2008-2012, 2.4L 4-cyl.

Makes the spark that ignites the fuel and air mixture inside the cylinder.

When to replace it
• Rough idle or misfiring
• Hard starting
• Loss of power or higher fuel use

Part details
• Models: Honda Accord 2008-2012
• Engine or trim: 2.4L 4-cyl
• Location: Cylinder head, one plug per cylinder
• Quantity: One plug; the engine needs 4

Before you order
• Best replaced as a full set
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '12290r40a02 12290-r40-a02 12290r40a02 بوجي (شمعه احتراق) denso هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 spark plug denso (genuine) honda بوجي (شمعه احتراق) denso لهوندا اكورد من 2008 الي 2012، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: بواجي، شمعات، بلك. spark plug denso for honda accord 2008-2012, 2.4l 4-cyl. 2008 2009 2010 2011 2012'),
  ('45022-TA5-X01', 'فحمات فرامل أمامية هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Front Brake Pads (Genuine)', 'فحمات فرامل أمامية هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Front Brake Pads (Genuine)', 'فحمات فرامل أمامية لهوندا أكورد من 2008 إلى 2012، فئات LX و LX-S و SE. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب وتوقف السيارة. إذا خلصت، السيارة تاخذ مسافة أطول عشان توقف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المحرك أو الفئة: فئات LX و LX-S و SE
• المكان: العجلات الأمامية
• الكمية: طقم للعجلتين الأماميتين، يمين ويسار

قبل ما تطلب
• افحص الهوبات مع الفحمات، وإذا فيها خدوش عميقة غيّرها معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Honda Accord 2008-2012, LX / LX-S / SE.

Press on the brake disc to stop the car. Worn pads mean longer stopping distances and damaged discs.

When to replace it
• Squealing or metal grinding when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2008-2012
• Engine or trim: LX / LX-S / SE
• Location: Front wheels
• Quantity: One set for both front wheels, left and right

Before you order
• Check the discs too and replace them if deeply scored
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45022ta5x01 45022-ta5-x01 45022ta5x01 فحمات فرامل اماميه هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 front brake pads (genuine) honda فحمات فرامل اماميه لهوندا اكورد من 2008 الي 2012، فيات lx و lx-s و se. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. front brake pads for honda accord 2008-2012, lx / lx-s / se. 2008 2009 2010 2011 2012'),
  ('43022-TA0-A41', 'فحمات فرامل خلفية هوندا أكورد 2008 إلى 2009 - أصلي', 'Honda Accord 2008-2009 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية هوندا أكورد 2008 إلى 2009 - أصلي', 'Honda Accord 2008-2009 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية لهوندا أكورد من 2008 إلى 2009. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات. إذا خلصت، الفرملة تضعف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن من ورا وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2009
• المكان: العجلات الخلفية
• الكمية: طقم للعجلتين الخلفيتين، يمين ويسار

قبل ما تطلب
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Honda Accord 2008-2009.

Press on the rear brake discs and help the car stop steadily. Worn pads weaken braking and damage the discs.

When to replace it
• Squealing or metal grinding from the rear when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2008-2009
• Location: Rear wheels
• Quantity: One set for both rear wheels, left and right

Before you order
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '43022ta0a41 43022-ta0-a41 43022ta0a41 فحمات فرامل خلفيه هوندا اكورد 2008 الي 2009 - اصلي honda accord 2008-2009 rear brake pads (genuine) honda فحمات فرامل خلفيه لهوندا اكورد من 2008 الي 2009. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. rear brake pads for honda accord 2008-2009. 2008 2009'),
  ('42510-TA0-A02', 'هوب فرامل خلفي هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Rear Brake Disc (Genuine)', 'هوب فرامل خلفي هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Rear Brake Disc (Genuine)', 'هوب فرامل خلفي لهوندا أكورد من 2008 إلى 2012. أسماء ثانية للقطعة: ديسك فرامل، قرص فرامل.

القرص الخلفي اللي تضغط عليه الفحمات عشان توقف العجلة.

متى يكون وقت التغيير؟
• رجّة في السيارة وقت الفرملة
• خدوش عميقة أو حافة بارزة على الهوب
• صوت حك من ورا حتى مع فحمات جديدة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المكان: العجلات الخلفية
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• يتغيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Disc for Honda Accord 2008-2012.

The rear disc the pads grip to stop the wheel.

When to replace it
• Vibration when braking
• Deep scores or a raised edge on the disc
• Grinding from the rear even with new pads

Part details
• Models: Honda Accord 2008-2012
• Location: Rear wheels
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Make sure your car has rear discs, not drums
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '42510ta0a02 42510-ta0-a02 42510ta0a02 هوب فرامل خلفي هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 rear brake disc (genuine) honda هوب فرامل خلفي لهوندا اكورد من 2008 الي 2012. اسماء ثانيه للقطعه: ديسك فرامل، قرص فرامل. rear brake disc for honda accord 2008-2012. 2008 2009 2010 2011 2012'),
  ('44300-TA0-A62', 'رمان بلي عجلة أمامي كامل هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Front Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة أمامي هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Front Wheel Bearing (Genuine)', 'رمان بلي عجلة أمامي لهوندا أكورد من 2008 إلى 2012. أسماء ثانية للقطعة: رولمان بلي، بيرنج عجلة.

يخلي العجلة الأمامية تدور بسلاسة ويشيل حملها.

متى يكون وقت التغيير؟
• ونين يزيد مع السرعة
• الصوت يتغيّر لما تلف الدركسون
• رخاوة أو اهتزاز في العجلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المكان: العجلات الأمامية
• الكمية: بلي واحد لعجلة وحدة

قبل ما تطلب
• البلي فقط، بدون الصرة (الهب)
• التركيب يحتاج مكبس، فيفضّل عند ورشة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Wheel Bearing for Honda Accord 2008-2012.

Lets the front wheel spin smoothly while carrying its load.

When to replace it
• A hum that gets louder with speed
• The noise changes when you turn the steering wheel
• Play or vibration in the wheel

Part details
• Models: Honda Accord 2008-2012
• Location: Front wheels
• Quantity: One bearing, for one wheel

Before you order
• Bearing only; the wheel hub is not included
• Needs a press to fit, so a workshop is recommended
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44300ta0a62 44300-ta0-a62 44300ta0a62 رمان بلي عجله امامي هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 front wheel bearing (genuine) honda رمان بلي عجله امامي لهوندا اكورد من 2008 الي 2012. اسماء ثانيه للقطعه: رولمان بلي، بيرنج عجله. front wheel bearing for honda accord 2008-2012. 2008 2009 2010 2011 2012'),
  ('42200-TA0-A51', 'رمان بلي عجلة خلفي كامل هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Rear Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة خلفي كامل هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Rear Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة خلفي كامل لهوندا أكورد من 2008 إلى 2012. أسماء ثانية للقطعة: رولمان بلي، صرة خلفية، بيرنج عجلة.

يخلي العجلة الخلفية تدور بسلاسة. القطعة كاملة: البلي مع الصرة اللي تتركب عليها العجلة.

متى يكون وقت التغيير؟
• ونين من ورا يزيد مع السرعة
• رخاوة أو اهتزاز في العجلة الخلفية
• لمبة ABS شغالة مع صوت من العجلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المكان: العجلات الخلفية
• الكمية: قطعة وحدة لعجلة وحدة

قبل ما تطلب
• تأكد من نوع الفرامل الخلفية (هوبات أو درامات) قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Hub Bearing Assembly for Honda Accord 2008-2012.

Lets the rear wheel spin smoothly. A complete unit: the bearing together with the hub the wheel bolts onto.

When to replace it
• A hum from the rear that gets louder with speed
• Play or vibration in the rear wheel
• ABS light together with wheel noise

Part details
• Models: Honda Accord 2008-2012
• Location: Rear wheels
• Quantity: One unit, for one wheel

Before you order
• Check your rear brake type (disc or drum) before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '42200ta0a51 42200-ta0-a51 42200ta0a51 رمان بلي عجله خلفي كامل هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 rear hub bearing assembly (genuine) honda رمان بلي عجله خلفي كامل لهوندا اكورد من 2008 الي 2012. اسماء ثانيه للقطعه: رولمان بلي، صره خلفيه، بيرنج عجله. rear hub bearing assembly for honda accord 2008-2012. 2008 2009 2010 2011 2012'),
  ('76620-TA0-A02', 'مساحة زجاج أمامي - جهة السائق هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Wiper Blade Driver (Genuine)', 'مساحة زجاج أمامي - جهة السائق هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Wiper Blade Driver (Genuine)', 'مساحة زجاج أمامي - جهة السائق لهوندا أكورد من 2008 إلى 2012. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المكان: الزجاج الأمامي، جهة السائق
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة الراكب رقمها 76630-TA0-A02
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Driver for Honda Accord 2008-2012.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 2008-2012
• Location: Windshield, driver side
• Quantity: One blade

Before you order
• The passenger-side blade is 76630-TA0-A02
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76620ta0a02 76620-ta0-a02 76620ta0a02 مساحه زجاج امامي - جهه السايق هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 wiper blade driver (genuine) honda مساحه زجاج امامي - جهه السايق لهوندا اكورد من 2008 الي 2012. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade driver for honda accord 2008-2012. 2008 2009 2010 2011 2012'),
  ('76630-TA0-A02', 'مساحة زجاج أمامي - جهة الراكب 475 مم هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Wiper Blade Passenger 475mm (Genuine)', 'مساحة زجاج أمامي - جهة الراكب 475 مم هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Wiper Blade Passenger 475mm (Genuine)', 'مساحة زجاج أمامي - جهة الراكب 475 مم لهوندا أكورد من 2008 إلى 2012. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المكان: الزجاج الأمامي، جهة الراكب
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة السائق رقمها 76620-TA0-A02
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Passenger 475mm for Honda Accord 2008-2012.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 2008-2012
• Location: Windshield, passenger side
• Quantity: One blade

Before you order
• The driver-side blade is 76620-TA0-A02
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76630ta0a02 76630-ta0-a02 76630ta0a02 مساحه زجاج امامي - جهه الراكب 475 مم هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 wiper blade passenger 475mm (genuine) honda مساحه زجاج امامي - جهه الراكب 475 مم لهوندا اكورد من 2008 الي 2012. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade passenger 475mm for honda accord 2008-2012. 2008 2009 2010 2011 2012'),
  ('36531-R40-A01', 'حساس أكسجين أمامي (حساس نسبة الهواء) هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Air-Fuel Ratio Sensor (Upstream) (Genuine)', 'حساس أكسجين أمامي (حساس نسبة الهواء) هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Air-Fuel Ratio Sensor (Upstream) (Genuine)', 'حساس أكسجين أمامي (حساس نسبة الهواء) لهوندا أكورد من 2008 إلى 2012، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: سنسر أكسجين أمامي، حساس شكمان.

يقيس نسبة الهواء والبنزين في العادم، وعلى قراءته يضبط كمبيوتر المكينة الخليط.

متى يكون وقت التغيير؟
• لمبة المكينة شغالة
• زيادة في صرف البنزين
• ضعف في العزم أو رجّة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: قبل دبة التلوث، الأقرب للمكينة
• الكمية: حساس واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر قبل الشراء، وتأكد إن العطل في الحساس الأمامي
• الحساس الخلفي رقمه 36532-R40-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Air-Fuel Ratio Sensor (Upstream) for Honda Accord 2008-2012, 2.4L 4-cyl.

Measures the air-fuel ratio in the exhaust so the engine computer can adjust the mixture.

When to replace it
• Check-engine light
• Higher fuel use
• Loss of power or rough running

Part details
• Models: Honda Accord 2008-2012
• Engine or trim: 2.4L 4-cyl
• Location: Before the catalytic converter, closest to the engine
• Quantity: One sensor

Before you order
• Scan the car before buying and confirm the fault is on the upstream sensor
• The downstream sensor is 36532-R40-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '36531r40a01 36531-r40-a01 36531r40a01 حساس اكسجين امامي (حساس نسبه الهواء) هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 air-fuel ratio sensor (upstream) (genuine) honda حساس اكسجين امامي (حساس نسبه الهواء) لهوندا اكورد من 2008 الي 2012، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: سنسر اكسجين امامي، حساس شكمان. air-fuel ratio sensor (upstream) for honda accord 2008-2012, 2.4l 4-cyl. 2008 2009 2010 2011 2012'),
  ('36532-R40-A01', 'حساس أكسجين خلفي هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Oxygen Sensor (Downstream) (Genuine)', 'حساس أكسجين خلفي هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Oxygen Sensor (Downstream) (Genuine)', 'حساس أكسجين خلفي لهوندا أكورد من 2008 إلى 2012، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: سنسر أكسجين خلفي، حساس شكمان.

يراقب العادم بعد دبة التلوث ويبلّغ كمبيوتر المكينة إذا ضعف شغلها.

متى يكون وقت التغيير؟
• لمبة المكينة شغالة
• السيارة ما تعدّي فحص العادم في الفحص الدوري
• كود عطل يخص الحساس الخلفي

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: بعد دبة التلوث
• الكمية: حساس واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر قبل الشراء، وتأكد إن العطل في الحساس الخلفي
• الحساس الأمامي رقمه 36531-R40-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oxygen Sensor (Downstream) for Honda Accord 2008-2012, 2.4L 4-cyl.

Monitors the exhaust after the catalytic converter and tells the engine computer if the converter is weakening.

When to replace it
• Check-engine light
• Failing the emissions test at periodic inspection
• A fault code for the downstream sensor

Part details
• Models: Honda Accord 2008-2012
• Engine or trim: 2.4L 4-cyl
• Location: After the catalytic converter
• Quantity: One sensor

Before you order
• Scan the car before buying and confirm the fault is on the downstream sensor
• The upstream sensor is 36531-R40-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '36532r40a01 36532-r40-a01 36532r40a01 حساس اكسجين خلفي هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 oxygen sensor (downstream) (genuine) honda حساس اكسجين خلفي لهوندا اكورد من 2008 الي 2012، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: سنسر اكسجين خلفي، حساس شكمان. oxygen sensor (downstream) for honda accord 2008-2012, 2.4l 4-cyl. 2008 2009 2010 2011 2012'),
  ('12341-R40-A00', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) لهوندا أكورد من 2008 إلى 2012، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: وجه غطاء البلوف، جوان غطاء الصبابات.

تقفل الفراغ بين غطاء البلوف ورأس المكينة وتمنع تهريب الزيت.

متى يكون وقت التغيير؟
• زيت حول غطاء البلوف أو على جوانب المكينة
• ريحة زيت محروق
• زيت داخل حفر البواجي

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: تحت غطاء البلوف، فوق المكينة
• الكمية: جلدة وحدة

قبل ما تطلب
• نظّف السطح زين قبل التركيب عشان ما يرجع التهريب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Valve Cover Gasket for Honda Accord 2008-2012, 2.4L 4-cyl.

Seals the valve cover to the cylinder head and stops oil leaks.

When to replace it
• Oil around the valve cover or down the engine
• Burning oil smell
• Oil in the spark plug wells

Part details
• Models: Honda Accord 2008-2012
• Engine or trim: 2.4L 4-cyl
• Location: Under the valve cover, on top of the engine
• Quantity: One gasket

Before you order
• Clean the surface well before fitting so the leak does not come back
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '12341r40a00 12341-r40-a00 12341r40a00 جلده غطاء البلوف (الصبابات) هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 valve cover gasket (genuine) honda جلده غطاء البلوف (الصبابات) لهوندا اكورد من 2008 الي 2012، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: وجه غطاء البلوف، جوان غطاء الصبابات. valve cover gasket for honda accord 2008-2012, 2.4l 4-cyl. 2008 2009 2010 2011 2012'),
  ('19200-R40-A01', 'طرمبة ماء هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Water Pump (Genuine)', 'طرمبة ماء هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Water Pump (Genuine)', 'طرمبة ماء لهوندا أكورد من 2008 إلى 2012، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: مضخة ماء، طلمبة ماء.

تدوّر ماء الرديتر داخل المكينة عشان ما ترتفع حرارتها.

متى يكون وقت التغيير؟
• حرارة المكينة ترتفع
• تنقيط ماء من مقدمة المكينة
• ونين أو صوت حك من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: مقدمة المكينة
• الكمية: طرمبة وحدة

قبل ما تطلب
• لا تكمل سواقة والحرارة مرتفعة
• التركيب يحتاج ماء رديتر جديد
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Water Pump for Honda Accord 2008-2012, 2.4L 4-cyl.

Circulates coolant through the engine so it does not overheat.

When to replace it
• Engine temperature rising
• Coolant dripping from the front of the engine
• Whining or grinding from the belt side

Part details
• Models: Honda Accord 2008-2012
• Engine or trim: 2.4L 4-cyl
• Location: Front of the engine
• Quantity: One pump

Before you order
• Do not keep driving with the engine overheating
• New coolant is needed when fitting it
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '19200r40a01 19200-r40-a01 19200r40a01 طرمبه ماء هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 water pump (genuine) honda طرمبه ماء لهوندا اكورد من 2008 الي 2012، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: مضخه ماء، طلمبه ماء. water pump for honda accord 2008-2012, 2.4l 4-cyl. 2008 2009 2010 2011 2012'),
  ('31100-R40-A01', 'دينمو (مولد كهرباء) Denso هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Alternator Denso (Genuine)', 'دينمو (مولد كهرباء) Denso هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Alternator Denso (Genuine)', 'دينمو (مولد كهرباء) Denso لهوندا أكورد من 2008 إلى 2012، محرك 2.4 (4 سلندر). أسماء ثانية للقطعة: دينامو، شاحن البطارية.

يشحن البطارية ويغذّي كهرباء السيارة طول ما المكينة شغالة.

متى يكون وقت التغيير؟
• لمبة البطارية شغالة في الطبلون
• البطارية تفضى بسرعة أو الأنوار تضعف
• صوت ونين أو خشخشة من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المحرك أو الفئة: محرك 2.4 (4 سلندر)
• المكان: مقدمة المكينة، يشتغل على السير
• الكمية: دينمو واحد

قبل ما تطلب
• افحص البطارية والسير قبل ما تغيّر الدينمو
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Alternator Denso for Honda Accord 2008-2012, 2.4L 4-cyl.

Charges the battery and powers the car’s electrics while the engine is running.

When to replace it
• Battery light on the dashboard
• Battery going flat quickly or dimming lights
• Whining or rattling from the belt side

Part details
• Models: Honda Accord 2008-2012
• Engine or trim: 2.4L 4-cyl
• Location: Front of the engine, driven by the belt
• Quantity: One alternator

Before you order
• Check the battery and belt before replacing the alternator
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '31100r40a01 31100-r40-a01 31100r40a01 دينمو (مولد كهرباء) denso هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 alternator denso (genuine) honda دينمو (مولد كهرباء) denso لهوندا اكورد من 2008 الي 2012، محرك 2.4 (4 سلندر). اسماء ثانيه للقطعه: دينامو، شاحن البطاريه. alternator denso for honda accord 2008-2012, 2.4l 4-cyl. 2008 2009 2010 2011 2012'),
  ('44305-TA0-A50', 'عكس (محور) أمامي يمين هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Front Axle Right (Genuine)', 'عكس (محور) أمامي يمين هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Front Axle Right (Genuine)', 'عكس (محور) أمامي يمين لهوندا أكورد من 2008 إلى 2012، فئات LX و EX (4 سلندر). أسماء ثانية للقطعة: عكوس، أكس أمامي.

ينقل الحركة من القير للعجلة الأمامية اليمين، ويخليها تلف وتتحرك مع المقصات بدون ما تنقطع الحركة.

متى يكون وقت التغيير؟
• طقطقة لما تلف الدركسون
• شحم حول جلدة العكس أو الجلدة مشقوقة
• رجّة وقت التسارع

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المحرك أو الفئة: فئات LX و EX (4 سلندر)
• المكان: العجلة الأمامية اليمين
• الكمية: عكس واحد

قبل ما تطلب
• عكس الجهة اليسار رقمه 44306-TA0-A50
• تأكد من نوع القير والمكينة قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Axle Right for Honda Accord 2008-2012, LX / EX 4-cyl.

Carries drive from the transmission to the front right wheel while letting it steer and move with the suspension.

When to replace it
• Clicking when turning
• Grease around the CV boot, or a torn boot
• Vibration when accelerating

Part details
• Models: Honda Accord 2008-2012
• Engine or trim: LX / EX 4-cyl
• Location: Front right wheel
• Quantity: One axle

Before you order
• The left-side axle is 44306-TA0-A50
• Check your transmission and engine type before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44305ta0a50 44305-ta0-a50 44305ta0a50 عكس (محور) امامي يمين هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 front axle right (genuine) honda عكس (محور) امامي يمين لهوندا اكورد من 2008 الي 2012، فيات lx و ex (4 سلندر). اسماء ثانيه للقطعه: عكوس، اكس امامي. front axle right for honda accord 2008-2012, lx / ex 4-cyl. 2008 2009 2010 2011 2012'),
  ('44306-TA0-A50', 'عكس (محور) أمامي يسار هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Front Axle Left (Genuine)', 'عكس (محور) أمامي يسار هوندا أكورد 2008 إلى 2012 - أصلي', 'Honda Accord 2008-2012 Front Axle Left (Genuine)', 'عكس (محور) أمامي يسار لهوندا أكورد من 2008 إلى 2012، فئات LX و EX (4 سلندر). أسماء ثانية للقطعة: عكوس، أكس أمامي.

ينقل الحركة من القير للعجلة الأمامية اليسار، ويخليها تلف وتتحرك مع المقصات بدون ما تنقطع الحركة.

متى يكون وقت التغيير؟
• طقطقة لما تلف الدركسون
• شحم حول جلدة العكس أو الجلدة مشقوقة
• رجّة وقت التسارع

تفاصيل القطعة
• الموديلات: هوندا أكورد 2008 إلى 2012
• المحرك أو الفئة: فئات LX و EX (4 سلندر)
• المكان: العجلة الأمامية اليسار
• الكمية: عكس واحد

قبل ما تطلب
• عكس الجهة اليمين رقمه 44305-TA0-A50
• تأكد من نوع القير والمكينة قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Axle Left for Honda Accord 2008-2012, LX / EX 4-cyl.

Carries drive from the transmission to the front left wheel while letting it steer and move with the suspension.

When to replace it
• Clicking when turning
• Grease around the CV boot, or a torn boot
• Vibration when accelerating

Part details
• Models: Honda Accord 2008-2012
• Engine or trim: LX / EX 4-cyl
• Location: Front left wheel
• Quantity: One axle

Before you order
• The right-side axle is 44305-TA0-A50
• Check your transmission and engine type before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44306ta0a50 44306-ta0-a50 44306ta0a50 عكس (محور) امامي يسار هوندا اكورد 2008 الي 2012 - اصلي honda accord 2008-2012 front axle left (genuine) honda عكس (محور) امامي يسار لهوندا اكورد من 2008 الي 2012، فيات lx و ex (4 سلندر). اسماء ثانيه للقطعه: عكوس، اكس امامي. front axle left for honda accord 2008-2012, lx / ex 4-cyl. 2008 2009 2010 2011 2012'),
  ('15400-PLC-004', 'فلتر زيت هوندا أكورد 2003 إلى 2005 - أصلي', 'Honda Accord 2003-2005 Oil Filter (Genuine)', 'فلتر زيت هوندا أكورد 2003 إلى 2005 - أصلي', 'Honda Accord 2003-2005 Oil Filter (Genuine)', 'فلتر زيت لهوندا أكورد من 2003 إلى 2005. أسماء ثانية للقطعة: فلتر الزيت، صفاية زيت.

يصفّي زيت المكينة من الشوائب قبل ما يرجع يدور بين أجزائها، ويحميها من التآكل.

متى يكون وقت التغيير؟
• مع كل تغيير زيت
• إذا لاحظت تهريب زيت حول الفلتر

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2005
• المكان: على جسم المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• يفضّل تغيّر معه وردة بلف الزيت 94109-14000
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oil Filter for Honda Accord 2003-2005.

Filters dirt out of the engine oil before it circulates again, protecting the engine from wear.

When to replace it
• With every oil change
• If you see oil leaking around the filter

Part details
• Models: Honda Accord 2003-2005
• Location: On the engine block
• Quantity: One filter

Before you order
• Best replaced together with the drain plug washer 94109-14000
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '15400plc004 15400-plc-004 15400plc004 فلتر زيت هوندا اكورد 2003 الي 2005 - اصلي honda accord 2003-2005 oil filter (genuine) honda فلتر زيت لهوندا اكورد من 2003 الي 2005. اسماء ثانيه للقطعه: فلتر الزيت، صفايه زيت. oil filter for honda accord 2003-2005. 2003 2004 2005'),
  ('17220-RAA-A00', 'فلتر هواء المكينة هوندا أكورد 2003 إلى 2005 (4 سلندر) - أصلي', 'Honda Accord 2003-2005 Engine Air Filter (4-cyl) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 2003 إلى 2005 (4 سلندر) - أصلي', 'Honda Accord 2003-2005 Engine Air Filter (4-cyl) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 2003 إلى 2005، محرك 4 سلندر. أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2005
• المحرك أو الفئة: محرك 4 سلندر
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 2003-2005, 4-cyl.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 2003-2005
• Engine or trim: 4-cyl
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '17220raaa00 17220-raa-a00 17220raaa00 فلتر هواء المكينه هوندا اكورد 2003 الي 2005 (4 سلندر) - اصلي honda accord 2003-2005 engine air filter (4-cyl) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 2003 الي 2005، محرك 4 سلندر. اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 2003-2005, 4-cyl. 2003 2004 2005'),
  ('17220-RAA-A01', 'فلتر هواء المكينة هوندا أكورد 2006 إلى 2007 (4 سلندر) - أصلي', 'Honda Accord 2006-2007 Engine Air Filter (4-cyl) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 2006 إلى 2007 (4 سلندر) - أصلي', 'Honda Accord 2006-2007 Engine Air Filter (4-cyl) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 2006 إلى 2007، محرك 4 سلندر. أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 2006 إلى 2007
• المحرك أو الفئة: محرك 4 سلندر
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 2006-2007, 4-cyl.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 2006-2007
• Engine or trim: 4-cyl
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '17220raaa01 17220-raa-a01 17220raaa01 فلتر هواء المكينه هوندا اكورد 2006 الي 2007 (4 سلندر) - اصلي honda accord 2006-2007 engine air filter (4-cyl) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 2006 الي 2007، محرك 4 سلندر. اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 2006-2007, 4-cyl. 2006 2007'),
  ('17220-RCA-A00', 'فلتر هواء المكينة هوندا أكورد 2003 إلى 2005 (V6) - أصلي', 'Honda Accord 2003-2005 Engine Air Filter (V6) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 2003 إلى 2005 (V6) - أصلي', 'Honda Accord 2003-2005 Engine Air Filter (V6) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 2003 إلى 2005، محرك V6. أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2005
• المحرك أو الفئة: محرك V6
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 2003-2005, V6.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 2003-2005
• Engine or trim: V6
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '17220rcaa00 17220-rca-a00 17220rcaa00 فلتر هواء المكينه هوندا اكورد 2003 الي 2005 (v6) - اصلي honda accord 2003-2005 engine air filter (v6) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 2003 الي 2005، محرك v6. اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 2003-2005, v6. 2003 2004 2005'),
  ('17220-RDA-A00', 'فلتر هواء المكينة هوندا أكورد 2006 إلى 2007 (V6) - أصلي', 'Honda Accord 2006-2007 Engine Air Filter (V6) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 2006 إلى 2007 (V6) - أصلي', 'Honda Accord 2006-2007 Engine Air Filter (V6) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 2006 إلى 2007، محرك V6. أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 2006 إلى 2007
• المحرك أو الفئة: محرك V6
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 2006-2007, V6.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 2006-2007
• Engine or trim: V6
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '17220rdaa00 17220-rda-a00 17220rdaa00 فلتر هواء المكينه هوندا اكورد 2006 الي 2007 (v6) - اصلي honda accord 2006-2007 engine air filter (v6) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 2006 الي 2007، محرك v6. اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 2006-2007, v6. 2006 2007'),
  ('80292-SDA-A01', 'فلتر مكيف هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Cabin Air Filter (Genuine)', 'فلتر مكيف هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Cabin Air Filter (Genuine)', 'فلتر مكيف لهوندا أكورد من 2003 إلى 2007. أسماء ثانية للقطعة: فلتر المقصورة، فلتر مكيف داخلي.

ينقّي الهواء الداخل للمقصورة من الغبار وحبوب اللقاح قبل ما يوصلك من فتحات المكيف.

متى يكون وقت التغيير؟
• هواء المكيف صار أضعف من أول
• ريحة غبار أو رطوبة لما تشغّل المكيف
• الغبار يرجع بسرعة على الطبلون

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المكان: خلف درج الطبلون جهة الراكب
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Cabin Air Filter for Honda Accord 2003-2007.

Cleans dust and pollen from the air before it reaches the cabin through the A/C vents.

When to replace it
• Weaker airflow from the vents
• Dusty or musty smell when the A/C is on
• Dust settling quickly on the dashboard

Part details
• Models: Honda Accord 2003-2007
• Location: Behind the glove box
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '80292sdaa01 80292-sda-a01 80292sdaa01 فلتر مكيف هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 cabin air filter (genuine) honda فلتر مكيف لهوندا اكورد من 2003 الي 2007. اسماء ثانيه للقطعه: فلتر المقصوره، فلتر مكيف داخلي. cabin air filter for honda accord 2003-2007. 2003 2004 2005 2006 2007'),
  ('9807B-5617W', 'بوجي (شمعة احتراق) NGK IZFR6K-11 هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Spark Plug NGK IZFR6K-11 (Genuine)', 'بوجي (شمعة احتراق) NGK IZFR6K-11 هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Spark Plug NGK IZFR6K-11 (Genuine)', 'بوجي (شمعة احتراق) NGK IZFR6K-11 لهوندا أكورد من 2003 إلى 2007، 4 سلندر و V6. أسماء ثانية للقطعة: بواجي، شمعات، بلك.

يعطي الشرارة اللي تحرق خليط البنزين والهواء داخل السلندر.

متى يكون وقت التغيير؟
• تفتفة أو رجّة والسيارة واقفة
• صعوبة في التشغيل
• ضعف في العزم أو زيادة في صرف البنزين

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المحرك أو الفئة: 4 سلندر و V6
• المكان: رأس المكينة، بوجي لكل سلندر
• الكمية: بوجي واحد. مكينة 4 سلندر تحتاج 4، وV6 تحتاج 6

قبل ما تطلب
• يفضّل تغيّر الطقم كامل مع بعض
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Spark Plug NGK IZFR6K-11 for Honda Accord 2003-2007, 4-cyl and V6.

Makes the spark that ignites the fuel and air mixture inside the cylinder.

When to replace it
• Rough idle or misfiring
• Hard starting
• Loss of power or higher fuel use

Part details
• Models: Honda Accord 2003-2007
• Engine or trim: 4-cyl and V6
• Location: Cylinder head, one plug per cylinder
• Quantity: One plug. A 4-cylinder needs 4, a V6 needs 6

Before you order
• Best replaced as a full set
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '9807b5617w 9807b-5617w 9807b5617w بوجي (شمعه احتراق) ngk izfr6k-11 هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 spark plug ngk izfr6k-11 (genuine) honda بوجي (شمعه احتراق) ngk izfr6k-11 لهوندا اكورد من 2003 الي 2007، 4 سلندر و v6. اسماء ثانيه للقطعه: بواجي، شمعات، بلك. spark plug ngk izfr6k-11 for honda accord 2003-2007, 4-cyl and v6. 2003 2004 2005 2006 2007'),
  ('45022-SDA-A10', 'فحمات فرامل أمامية هوندا أكورد 2003 إلى 2007 (4 سلندر) - أصلي', 'Honda Accord 2003-2007 Front Brake Pads (4-cyl) (Genuine)', 'فحمات فرامل أمامية هوندا أكورد 2003 إلى 2007 (4 سلندر) - أصلي', 'Honda Accord 2003-2007 Front Brake Pads (4-cyl) (Genuine)', 'فحمات فرامل أمامية لهوندا أكورد من 2003 إلى 2007، محرك 4 سلندر. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب وتوقف السيارة. إذا خلصت، السيارة تاخذ مسافة أطول عشان توقف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المحرك أو الفئة: محرك 4 سلندر
• المكان: العجلات الأمامية
• الكمية: طقم للعجلتين الأماميتين، يمين ويسار

قبل ما تطلب
• افحص الهوبات مع الفحمات، وإذا فيها خدوش عميقة غيّرها معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Honda Accord 2003-2007, 4-cyl.

Press on the brake disc to stop the car. Worn pads mean longer stopping distances and damaged discs.

When to replace it
• Squealing or metal grinding when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2003-2007
• Engine or trim: 4-cyl
• Location: Front wheels
• Quantity: One set for both front wheels, left and right

Before you order
• Check the discs too and replace them if deeply scored
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45022sdaa10 45022-sda-a10 45022sdaa10 فحمات فرامل اماميه هوندا اكورد 2003 الي 2007 (4 سلندر) - اصلي honda accord 2003-2007 front brake pads (4-cyl) (genuine) honda فحمات فرامل اماميه لهوندا اكورد من 2003 الي 2007، محرك 4 سلندر. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. front brake pads for honda accord 2003-2007, 4-cyl. 2003 2004 2005 2006 2007'),
  ('45022-SDB-A11', 'فحمات فرامل أمامية هوندا أكورد 2003 إلى 2007 (V6) - أصلي', 'Honda Accord 2003-2007 Front Brake Pads (V6) (Genuine)', 'فحمات فرامل أمامية هوندا أكورد 2003 إلى 2007 (V6) - أصلي', 'Honda Accord 2003-2007 Front Brake Pads (V6) (Genuine)', 'فحمات فرامل أمامية لهوندا أكورد من 2003 إلى 2007، محرك V6. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب وتوقف السيارة. إذا خلصت، السيارة تاخذ مسافة أطول عشان توقف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المحرك أو الفئة: محرك V6
• المكان: العجلات الأمامية
• الكمية: طقم للعجلتين الأماميتين، يمين ويسار

قبل ما تطلب
• افحص الهوبات مع الفحمات، وإذا فيها خدوش عميقة غيّرها معها
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Pads for Honda Accord 2003-2007, V6.

Press on the brake disc to stop the car. Worn pads mean longer stopping distances and damaged discs.

When to replace it
• Squealing or metal grinding when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2003-2007
• Engine or trim: V6
• Location: Front wheels
• Quantity: One set for both front wheels, left and right

Before you order
• Check the discs too and replace them if deeply scored
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45022sdba11 45022-sdb-a11 45022sdba11 فحمات فرامل اماميه هوندا اكورد 2003 الي 2007 (v6) - اصلي honda accord 2003-2007 front brake pads (v6) (genuine) honda فحمات فرامل اماميه لهوندا اكورد من 2003 الي 2007، محرك v6. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. front brake pads for honda accord 2003-2007, v6. 2003 2004 2005 2006 2007'),
  ('43022-SV4-G23', 'فحمات فرامل خلفية هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية لهوندا أكورد من 2003 إلى 2007. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات. إذا خلصت، الفرملة تضعف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن من ورا وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المكان: العجلات الخلفية
• الكمية: طقم للعجلتين الخلفيتين، يمين ويسار

قبل ما تطلب
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Honda Accord 2003-2007.

Press on the rear brake discs and help the car stop steadily. Worn pads weaken braking and damage the discs.

When to replace it
• Squealing or metal grinding from the rear when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 2003-2007
• Location: Rear wheels
• Quantity: One set for both rear wheels, left and right

Before you order
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '43022sv4g23 43022-sv4-g23 43022sv4g23 فحمات فرامل خلفيه هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 rear brake pads (genuine) honda فحمات فرامل خلفيه لهوندا اكورد من 2003 الي 2007. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. rear brake pads for honda accord 2003-2007. 2003 2004 2005 2006 2007'),
  ('42510-SDA-A00', 'هوب فرامل خلفي هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Rear Brake Disc (Genuine)', 'هوب فرامل خلفي هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Rear Brake Disc (Genuine)', 'هوب فرامل خلفي لهوندا أكورد من 2003 إلى 2007. أسماء ثانية للقطعة: ديسك فرامل، قرص فرامل.

القرص الخلفي اللي تضغط عليه الفحمات عشان توقف العجلة.

متى يكون وقت التغيير؟
• رجّة في السيارة وقت الفرملة
• خدوش عميقة أو حافة بارزة على الهوب
• صوت حك من ورا حتى مع فحمات جديدة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المكان: العجلات الخلفية
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• يتغيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Disc for Honda Accord 2003-2007.

The rear disc the pads grip to stop the wheel.

When to replace it
• Vibration when braking
• Deep scores or a raised edge on the disc
• Grinding from the rear even with new pads

Part details
• Models: Honda Accord 2003-2007
• Location: Rear wheels
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Make sure your car has rear discs, not drums
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '42510sdaa00 42510-sda-a00 42510sdaa00 هوب فرامل خلفي هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 rear brake disc (genuine) honda هوب فرامل خلفي لهوندا اكورد من 2003 الي 2007. اسماء ثانيه للقطعه: ديسك فرامل، قرص فرامل. rear brake disc for honda accord 2003-2007. 2003 2004 2005 2006 2007'),
  ('44300-TR4-A51', 'رمان بلي عجلة أمامي كامل هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Front Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة أمامي هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Front Wheel Bearing (Genuine)', 'رمان بلي عجلة أمامي لهوندا أكورد من 2003 إلى 2007. أسماء ثانية للقطعة: رولمان بلي، بيرنج عجلة.

يخلي العجلة الأمامية تدور بسلاسة ويشيل حملها.

متى يكون وقت التغيير؟
• ونين يزيد مع السرعة
• الصوت يتغيّر لما تلف الدركسون
• رخاوة أو اهتزاز في العجلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المكان: العجلات الأمامية
• الكمية: بلي واحد لعجلة وحدة

قبل ما تطلب
• البلي فقط، بدون الصرة (الهب)
• التركيب يحتاج مكبس، فيفضّل عند ورشة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Wheel Bearing for Honda Accord 2003-2007.

Lets the front wheel spin smoothly while carrying its load.

When to replace it
• A hum that gets louder with speed
• The noise changes when you turn the steering wheel
• Play or vibration in the wheel

Part details
• Models: Honda Accord 2003-2007
• Location: Front wheels
• Quantity: One bearing, for one wheel

Before you order
• Bearing only; the wheel hub is not included
• Needs a press to fit, so a workshop is recommended
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44300tr4a51 44300-tr4-a51 44300tr4a51 رمان بلي عجله امامي هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 front wheel bearing (genuine) honda رمان بلي عجله امامي لهوندا اكورد من 2003 الي 2007. اسماء ثانيه للقطعه: رولمان بلي، بيرنج عجله. front wheel bearing for honda accord 2003-2007. 2003 2004 2005 2006 2007'),
  ('42200-SDA-A51', 'رمان بلي عجلة خلفي كامل هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Rear Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة خلفي كامل هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Rear Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة خلفي كامل لهوندا أكورد من 2003 إلى 2007. أسماء ثانية للقطعة: رولمان بلي، صرة خلفية، بيرنج عجلة.

يخلي العجلة الخلفية تدور بسلاسة. القطعة كاملة: البلي مع الصرة اللي تتركب عليها العجلة.

متى يكون وقت التغيير؟
• ونين من ورا يزيد مع السرعة
• رخاوة أو اهتزاز في العجلة الخلفية
• لمبة ABS شغالة مع صوت من العجلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المكان: العجلات الخلفية
• الكمية: قطعة وحدة لعجلة وحدة

قبل ما تطلب
• تأكد من نوع الفرامل الخلفية (هوبات أو درامات) قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Hub Bearing Assembly for Honda Accord 2003-2007.

Lets the rear wheel spin smoothly. A complete unit: the bearing together with the hub the wheel bolts onto.

When to replace it
• A hum from the rear that gets louder with speed
• Play or vibration in the rear wheel
• ABS light together with wheel noise

Part details
• Models: Honda Accord 2003-2007
• Location: Rear wheels
• Quantity: One unit, for one wheel

Before you order
• Check your rear brake type (disc or drum) before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '42200sdaa51 42200-sda-a51 42200sdaa51 رمان بلي عجله خلفي كامل هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 rear hub bearing assembly (genuine) honda رمان بلي عجله خلفي كامل لهوندا اكورد من 2003 الي 2007. اسماء ثانيه للقطعه: رولمان بلي، صره خلفيه، بيرنج عجله. rear hub bearing assembly for honda accord 2003-2007. 2003 2004 2005 2006 2007'),
  ('76620-SDA-A01', 'مساحة زجاج أمامي - جهة السائق هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Wiper Blade Driver (Genuine)', 'مساحة زجاج أمامي - جهة السائق هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Wiper Blade Driver (Genuine)', 'مساحة زجاج أمامي - جهة السائق لهوندا أكورد من 2003 إلى 2007. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المكان: الزجاج الأمامي، جهة السائق
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة الراكب رقمها 76630-SDA-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Driver for Honda Accord 2003-2007.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 2003-2007
• Location: Windshield, driver side
• Quantity: One blade

Before you order
• The passenger-side blade is 76630-SDA-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76620sdaa01 76620-sda-a01 76620sdaa01 مساحه زجاج امامي - جهه السايق هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 wiper blade driver (genuine) honda مساحه زجاج امامي - جهه السايق لهوندا اكورد من 2003 الي 2007. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade driver for honda accord 2003-2007. 2003 2004 2005 2006 2007'),
  ('76630-SDA-A01', 'مساحة زجاج أمامي - جهة الراكب هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Wiper Blade Passenger (Genuine)', 'مساحة زجاج أمامي - جهة الراكب هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Wiper Blade Passenger (Genuine)', 'مساحة زجاج أمامي - جهة الراكب لهوندا أكورد من 2003 إلى 2007. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المكان: الزجاج الأمامي، جهة الراكب
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة السائق رقمها 76620-SDA-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Passenger for Honda Accord 2003-2007.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 2003-2007
• Location: Windshield, passenger side
• Quantity: One blade

Before you order
• The driver-side blade is 76620-SDA-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76630sdaa01 76630-sda-a01 76630sdaa01 مساحه زجاج امامي - جهه الراكب هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 wiper blade passenger (genuine) honda مساحه زجاج امامي - جهه الراكب لهوندا اكورد من 2003 الي 2007. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade passenger for honda accord 2003-2007. 2003 2004 2005 2006 2007'),
  ('36531-RAA-A02', 'حساس أكسجين أمامي (حساس نسبة الهواء) هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Air-Fuel Ratio Sensor (Upstream) (Genuine)', 'حساس أكسجين أمامي (حساس نسبة الهواء) هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Air-Fuel Ratio Sensor (Upstream) (Genuine)', 'حساس أكسجين أمامي (حساس نسبة الهواء) لهوندا أكورد من 2003 إلى 2007، محرك 4 سلندر. أسماء ثانية للقطعة: سنسر أكسجين أمامي، حساس شكمان.

يقيس نسبة الهواء والبنزين في العادم، وعلى قراءته يضبط كمبيوتر المكينة الخليط.

متى يكون وقت التغيير؟
• لمبة المكينة شغالة
• زيادة في صرف البنزين
• ضعف في العزم أو رجّة

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المحرك أو الفئة: محرك 4 سلندر
• المكان: قبل دبة التلوث، الأقرب للمكينة
• الكمية: حساس واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر قبل الشراء، وتأكد إن العطل في الحساس الأمامي
• الحساس الخلفي رقمه 36532-RAA-A02
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Air-Fuel Ratio Sensor (Upstream) for Honda Accord 2003-2007, 4-cyl.

Measures the air-fuel ratio in the exhaust so the engine computer can adjust the mixture.

When to replace it
• Check-engine light
• Higher fuel use
• Loss of power or rough running

Part details
• Models: Honda Accord 2003-2007
• Engine or trim: 4-cyl
• Location: Before the catalytic converter, closest to the engine
• Quantity: One sensor

Before you order
• Scan the car before buying and confirm the fault is on the upstream sensor
• The downstream sensor is 36532-RAA-A02
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '36531raaa02 36531-raa-a02 36531raaa02 حساس اكسجين امامي (حساس نسبه الهواء) هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 air-fuel ratio sensor (upstream) (genuine) honda حساس اكسجين امامي (حساس نسبه الهواء) لهوندا اكورد من 2003 الي 2007، محرك 4 سلندر. اسماء ثانيه للقطعه: سنسر اكسجين امامي، حساس شكمان. air-fuel ratio sensor (upstream) for honda accord 2003-2007, 4-cyl. 2003 2004 2005 2006 2007'),
  ('36532-RAA-A02', 'حساس أكسجين خلفي هوندا أكورد 2004 إلى 2007 - أصلي', 'Honda Accord 2004-2007 Oxygen Sensor (Downstream) (Genuine)', 'حساس أكسجين خلفي هوندا أكورد 2004 إلى 2007 - أصلي', 'Honda Accord 2004-2007 Oxygen Sensor (Downstream) (Genuine)', 'حساس أكسجين خلفي لهوندا أكورد من 2004 إلى 2007، محرك 4 سلندر. أسماء ثانية للقطعة: سنسر أكسجين خلفي، حساس شكمان.

يراقب العادم بعد دبة التلوث ويبلّغ كمبيوتر المكينة إذا ضعف شغلها.

متى يكون وقت التغيير؟
• لمبة المكينة شغالة
• السيارة ما تعدّي فحص العادم في الفحص الدوري
• كود عطل يخص الحساس الخلفي

تفاصيل القطعة
• الموديلات: هوندا أكورد 2004 إلى 2007
• المحرك أو الفئة: محرك 4 سلندر
• المكان: بعد دبة التلوث
• الكمية: حساس واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر قبل الشراء، وتأكد إن العطل في الحساس الخلفي
• الحساس الأمامي رقمه 36531-RAA-A02
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Oxygen Sensor (Downstream) for Honda Accord 2004-2007, 4-cyl.

Monitors the exhaust after the catalytic converter and tells the engine computer if the converter is weakening.

When to replace it
• Check-engine light
• Failing the emissions test at periodic inspection
• A fault code for the downstream sensor

Part details
• Models: Honda Accord 2004-2007
• Engine or trim: 4-cyl
• Location: After the catalytic converter
• Quantity: One sensor

Before you order
• Scan the car before buying and confirm the fault is on the downstream sensor
• The upstream sensor is 36531-RAA-A02
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '36532raaa02 36532-raa-a02 36532raaa02 حساس اكسجين خلفي هوندا اكورد 2004 الي 2007 - اصلي honda accord 2004-2007 oxygen sensor (downstream) (genuine) honda حساس اكسجين خلفي لهوندا اكورد من 2004 الي 2007، محرك 4 سلندر. اسماء ثانيه للقطعه: سنسر اكسجين خلفي، حساس شكمان. oxygen sensor (downstream) for honda accord 2004-2007, 4-cyl. 2004 2005 2006 2007'),
  ('12341-RTA-000', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) لهوندا أكورد من 2003 إلى 2007، محرك 4 سلندر. أسماء ثانية للقطعة: وجه غطاء البلوف، جوان غطاء الصبابات.

تقفل الفراغ بين غطاء البلوف ورأس المكينة وتمنع تهريب الزيت.

متى يكون وقت التغيير؟
• زيت حول غطاء البلوف أو على جوانب المكينة
• ريحة زيت محروق
• زيت داخل حفر البواجي

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المحرك أو الفئة: محرك 4 سلندر
• المكان: تحت غطاء البلوف، فوق المكينة
• الكمية: جلدة وحدة

قبل ما تطلب
• نظّف السطح زين قبل التركيب عشان ما يرجع التهريب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Valve Cover Gasket for Honda Accord 2003-2007, 4-cyl.

Seals the valve cover to the cylinder head and stops oil leaks.

When to replace it
• Oil around the valve cover or down the engine
• Burning oil smell
• Oil in the spark plug wells

Part details
• Models: Honda Accord 2003-2007
• Engine or trim: 4-cyl
• Location: Under the valve cover, on top of the engine
• Quantity: One gasket

Before you order
• Clean the surface well before fitting so the leak does not come back
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '12341rta000 12341-rta-000 12341rta000 جلده غطاء البلوف (الصبابات) هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 valve cover gasket (genuine) honda جلده غطاء البلوف (الصبابات) لهوندا اكورد من 2003 الي 2007، محرك 4 سلندر. اسماء ثانيه للقطعه: وجه غطاء البلوف، جوان غطاء الصبابات. valve cover gasket for honda accord 2003-2007, 4-cyl. 2003 2004 2005 2006 2007'),
  ('19200-RAA-A01', 'طرمبة ماء هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Water Pump (Genuine)', 'طرمبة ماء هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Water Pump (Genuine)', 'طرمبة ماء لهوندا أكورد من 2003 إلى 2007، محرك 4 سلندر. أسماء ثانية للقطعة: مضخة ماء، طلمبة ماء.

تدوّر ماء الرديتر داخل المكينة عشان ما ترتفع حرارتها.

متى يكون وقت التغيير؟
• حرارة المكينة ترتفع
• تنقيط ماء من مقدمة المكينة
• ونين أو صوت حك من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المحرك أو الفئة: محرك 4 سلندر
• المكان: مقدمة المكينة
• الكمية: طرمبة وحدة

قبل ما تطلب
• لا تكمل سواقة والحرارة مرتفعة
• التركيب يحتاج ماء رديتر جديد
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Water Pump for Honda Accord 2003-2007, 4-cyl.

Circulates coolant through the engine so it does not overheat.

When to replace it
• Engine temperature rising
• Coolant dripping from the front of the engine
• Whining or grinding from the belt side

Part details
• Models: Honda Accord 2003-2007
• Engine or trim: 4-cyl
• Location: Front of the engine
• Quantity: One pump

Before you order
• Do not keep driving with the engine overheating
• New coolant is needed when fitting it
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '19200raaa01 19200-raa-a01 19200raaa01 طرمبه ماء هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 water pump (genuine) honda طرمبه ماء لهوندا اكورد من 2003 الي 2007، محرك 4 سلندر. اسماء ثانيه للقطعه: مضخه ماء، طلمبه ماء. water pump for honda accord 2003-2007, 4-cyl. 2003 2004 2005 2006 2007'),
  ('19301-RAA-A02', 'ثرموستات هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Thermostat (Genuine)', 'ثرموستات هوندا أكورد 2003 إلى 2007 - أصلي', 'Honda Accord 2003-2007 Thermostat (Genuine)', 'ثرموستات لهوندا أكورد من 2003 إلى 2007، محرك 4 سلندر. أسماء ثانية للقطعة: بلف حرارة، ثيرموستات.

يتحكم في مرور ماء الرديتر ويثبّت حرارة المكينة على الدرجة الصحيحة.

متى يكون وقت التغيير؟
• الحرارة ترتفع، أو تتأخر لين توصل الطبيعي
• الدفاية ما تسخن زين
• تنقيط ماء حول الثرموستات

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المحرك أو الفئة: محرك 4 سلندر
• المكان: على خط ماء الرديتر في المكينة
• الكمية: قطعة وحدة

قبل ما تطلب
• لا تفتحه والمكينة حارة
• التركيب يحتاج ماء رديتر جديد
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Thermostat for Honda Accord 2003-2007, 4-cyl.

Controls coolant flow and keeps the engine at the right temperature.

When to replace it
• Overheating, or taking too long to warm up
• Weak cabin heater
• Coolant dripping around the thermostat

Part details
• Models: Honda Accord 2003-2007
• Engine or trim: 4-cyl
• Location: On the engine’s coolant line
• Quantity: One unit

Before you order
• Do not open it while the engine is hot
• New coolant is needed when fitting it
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '19301raaa02 19301-raa-a02 19301raaa02 ثرموستات هوندا اكورد 2003 الي 2007 - اصلي honda accord 2003-2007 thermostat (genuine) honda ثرموستات لهوندا اكورد من 2003 الي 2007، محرك 4 سلندر. اسماء ثانيه للقطعه: بلف حراره، ثيرموستات. thermostat for honda accord 2003-2007, 4-cyl. 2003 2004 2005 2006 2007'),
  ('30520-RRA-007', 'كويل إشعال هوندا أكورد 2003 إلى 2007 (4 سلندر) - أصلي', 'Honda Accord 2003-2007 Ignition Coil (4-cyl) (Genuine)', 'كويل إشعال هوندا أكورد 2003 إلى 2007 (4 سلندر) - أصلي', 'Honda Accord 2003-2007 Ignition Coil (4-cyl) (Genuine)', 'كويل إشعال لهوندا أكورد من 2003 إلى 2007، محرك 4 سلندر. أسماء ثانية للقطعة: كويلات، كويل بوجي.

يرفع كهرباء البطارية لجهد عالي ويوصلها للبوجي عشان يعطي الشرارة.

متى يكون وقت التغيير؟
• لمبة المكينة شغالة مع تفتفة
• رجّة أو ضعف وقت الدعس
• صعوبة في التشغيل

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المحرك أو الفئة: محرك 4 سلندر
• المكان: فوق البوجي على رأس المكينة
• الكمية: كويل واحد لسلندر واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر أول، عشان تعرف أي سلندر فيه المشكلة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Ignition Coil for Honda Accord 2003-2007, 4-cyl.

Steps battery voltage up to the high voltage the spark plug needs.

When to replace it
• Check-engine light with misfiring
• Hesitation or weak acceleration
• Hard starting

Part details
• Models: Honda Accord 2003-2007
• Engine or trim: 4-cyl
• Location: On top of the spark plug
• Quantity: One coil, for one cylinder

Before you order
• Scan the car first to find out which cylinder has the fault
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '30520rra007 30520-rra-007 30520rra007 كويل اشعال هوندا اكورد 2003 الي 2007 (4 سلندر) - اصلي honda accord 2003-2007 ignition coil (4-cyl) (genuine) honda كويل اشعال لهوندا اكورد من 2003 الي 2007، محرك 4 سلندر. اسماء ثانيه للقطعه: كويلات، كويل بوجي. ignition coil for honda accord 2003-2007, 4-cyl. 2003 2004 2005 2006 2007'),
  ('30520-RCA-S01', 'كويل إشعال هوندا أكورد 2003 إلى 2007 (V6) - أصلي', 'Honda Accord 2003-2007 Ignition Coil (V6) (Genuine)', 'كويل إشعال هوندا أكورد 2003 إلى 2007 (V6) - أصلي', 'Honda Accord 2003-2007 Ignition Coil (V6) (Genuine)', 'كويل إشعال لهوندا أكورد من 2003 إلى 2007، محرك V6. أسماء ثانية للقطعة: كويلات، كويل بوجي.

يرفع كهرباء البطارية لجهد عالي ويوصلها للبوجي عشان يعطي الشرارة.

متى يكون وقت التغيير؟
• لمبة المكينة شغالة مع تفتفة
• رجّة أو ضعف وقت الدعس
• صعوبة في التشغيل

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2007
• المحرك أو الفئة: محرك V6
• المكان: فوق البوجي على رأس المكينة
• الكمية: كويل واحد لسلندر واحد

قبل ما تطلب
• افحص السيارة بالكمبيوتر أول، عشان تعرف أي سلندر فيه المشكلة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Ignition Coil for Honda Accord 2003-2007, V6.

Steps battery voltage up to the high voltage the spark plug needs.

When to replace it
• Check-engine light with misfiring
• Hesitation or weak acceleration
• Hard starting

Part details
• Models: Honda Accord 2003-2007
• Engine or trim: V6
• Location: On top of the spark plug
• Quantity: One coil, for one cylinder

Before you order
• Scan the car first to find out which cylinder has the fault
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '30520rcas01 30520-rca-s01 30520rcas01 كويل اشعال هوندا اكورد 2003 الي 2007 (v6) - اصلي honda accord 2003-2007 ignition coil (v6) (genuine) honda كويل اشعال لهوندا اكورد من 2003 الي 2007، محرك v6. اسماء ثانيه للقطعه: كويلات، كويل بوجي. ignition coil for honda accord 2003-2007, v6. 2003 2004 2005 2006 2007'),
  ('31100-RAA-A05', 'دينمو (مولد كهرباء) Denso هوندا أكورد 2003 إلى 2005 - أصلي', 'Honda Accord 2003-2005 Alternator Denso (Genuine)', 'دينمو (مولد كهرباء) Denso هوندا أكورد 2003 إلى 2005 - أصلي', 'Honda Accord 2003-2005 Alternator Denso (Genuine)', 'دينمو (مولد كهرباء) Denso لهوندا أكورد من 2003 إلى 2005، محرك 4 سلندر. أسماء ثانية للقطعة: دينامو، شاحن البطارية.

يشحن البطارية ويغذّي كهرباء السيارة طول ما المكينة شغالة.

متى يكون وقت التغيير؟
• لمبة البطارية شغالة في الطبلون
• البطارية تفضى بسرعة أو الأنوار تضعف
• صوت ونين أو خشخشة من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2003 إلى 2005
• المحرك أو الفئة: محرك 4 سلندر
• المكان: مقدمة المكينة، يشتغل على السير
• الكمية: دينمو واحد

قبل ما تطلب
• افحص البطارية والسير قبل ما تغيّر الدينمو
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Alternator Denso for Honda Accord 2003-2005, 4-cyl.

Charges the battery and powers the car’s electrics while the engine is running.

When to replace it
• Battery light on the dashboard
• Battery going flat quickly or dimming lights
• Whining or rattling from the belt side

Part details
• Models: Honda Accord 2003-2005
• Engine or trim: 4-cyl
• Location: Front of the engine, driven by the belt
• Quantity: One alternator

Before you order
• Check the battery and belt before replacing the alternator
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '31100raaa05 31100-raa-a05 31100raaa05 دينمو (مولد كهرباء) denso هوندا اكورد 2003 الي 2005 - اصلي honda accord 2003-2005 alternator denso (genuine) honda دينمو (مولد كهرباء) denso لهوندا اكورد من 2003 الي 2005، محرك 4 سلندر. اسماء ثانيه للقطعه: دينامو، شاحن البطاريه. alternator denso for honda accord 2003-2005, 4-cyl. 2003 2004 2005'),
  ('31100-RTA-033', 'دينمو (مولد كهرباء) Denso هوندا أكورد 2006 إلى 2007 - أصلي', 'Honda Accord 2006-2007 Alternator Denso (Genuine)', 'دينمو (مولد كهرباء) Denso هوندا أكورد 2006 إلى 2007 - أصلي', 'Honda Accord 2006-2007 Alternator Denso (Genuine)', 'دينمو (مولد كهرباء) Denso لهوندا أكورد من 2006 إلى 2007، محرك 4 سلندر. أسماء ثانية للقطعة: دينامو، شاحن البطارية.

يشحن البطارية ويغذّي كهرباء السيارة طول ما المكينة شغالة.

متى يكون وقت التغيير؟
• لمبة البطارية شغالة في الطبلون
• البطارية تفضى بسرعة أو الأنوار تضعف
• صوت ونين أو خشخشة من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 2006 إلى 2007
• المحرك أو الفئة: محرك 4 سلندر
• المكان: مقدمة المكينة، يشتغل على السير
• الكمية: دينمو واحد

قبل ما تطلب
• افحص البطارية والسير قبل ما تغيّر الدينمو
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Alternator Denso for Honda Accord 2006-2007, 4-cyl.

Charges the battery and powers the car’s electrics while the engine is running.

When to replace it
• Battery light on the dashboard
• Battery going flat quickly or dimming lights
• Whining or rattling from the belt side

Part details
• Models: Honda Accord 2006-2007
• Engine or trim: 4-cyl
• Location: Front of the engine, driven by the belt
• Quantity: One alternator

Before you order
• Check the battery and belt before replacing the alternator
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '31100rta033 31100-rta-033 31100rta033 دينمو (مولد كهرباء) denso هوندا اكورد 2006 الي 2007 - اصلي honda accord 2006-2007 alternator denso (genuine) honda دينمو (مولد كهرباء) denso لهوندا اكورد من 2006 الي 2007، محرك 4 سلندر. اسماء ثانيه للقطعه: دينامو، شاحن البطاريه. alternator denso for honda accord 2006-2007, 4-cyl. 2006 2007'),
  ('17220-PAA-A00', 'فلتر هواء المكينة هوندا أكورد 1998 إلى 2002 (4 سلندر) - أصلي', 'Honda Accord 1998-2002 Engine Air Filter (4-cyl) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 1998 إلى 2002 (4 سلندر) - أصلي', 'Honda Accord 1998-2002 Engine Air Filter (4-cyl) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 1998 إلى 2002، محرك 4 سلندر. أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: محرك 4 سلندر
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 1998-2002, 4-cyl.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: 4-cyl
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '17220paaa00 17220-paa-a00 17220paaa00 فلتر هواء المكينه هوندا اكورد 1998 الي 2002 (4 سلندر) - اصلي honda accord 1998-2002 engine air filter (4-cyl) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 1998 الي 2002، محرك 4 سلندر. اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 1998-2002, 4-cyl. 1998 1999 2000 2001 2002'),
  ('17220-P8C-A00', 'فلتر هواء المكينة هوندا أكورد 1998 إلى 2002 (V6) - أصلي', 'Honda Accord 1998-2002 Engine Air Filter (V6) (Genuine)', 'فلتر هواء المكينة هوندا أكورد 1998 إلى 2002 (V6) - أصلي', 'Honda Accord 1998-2002 Engine Air Filter (V6) (Genuine)', 'فلتر هواء المكينة لهوندا أكورد من 1998 إلى 2002، محرك V6. أسماء ثانية للقطعة: صفاية هواء، فلتر هواء المحرك.

يمنع الغبار والرمل من دخول المكينة، ويخلي الهواء يوصلها نظيف.

متى يكون وقت التغيير؟
• لون الفلتر غامق أو مليان غبار
• ضعف في العزم أو زيادة في صرف البنزين
• بعد موجات الغبار أو السواقة في طرق ترابية

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: محرك V6
• المكان: علبة الفلتر في حوض المكينة
• الكمية: فلتر واحد

قبل ما تطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Engine Air Filter for Honda Accord 1998-2002, V6.

Keeps dust and sand out of the engine so it breathes clean air.

When to replace it
• The filter looks dark or packed with dust
• Loss of power or higher fuel use
• After dust storms or driving on unpaved roads

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: V6
• Location: Air filter box in the engine bay
• Quantity: One filter

Before you order
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '17220p8ca00 17220-p8c-a00 17220p8ca00 فلتر هواء المكينه هوندا اكورد 1998 الي 2002 (v6) - اصلي honda accord 1998-2002 engine air filter (v6) (genuine) honda فلتر هواء المكينه لهوندا اكورد من 1998 الي 2002، محرك v6. اسماء ثانيه للقطعه: صفايه هواء، فلتر هواء المحرك. engine air filter for honda accord 1998-2002, v6. 1998 1999 2000 2001 2002'),
  ('80291-S84-A01', 'فلتر مكيف هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Cabin Air Filter (Genuine)', 'فلتر مكيف هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Cabin Air Filter (Genuine)', 'فلتر مكيف لهوندا أكورد من 1998 إلى 2002. أسماء ثانية للقطعة: فلتر المقصورة، فلتر مكيف داخلي.

ينقّي الهواء الداخل للمقصورة من الغبار وحبوب اللقاح قبل ما يوصلك من فتحات المكيف.

متى يكون وقت التغيير؟
• هواء المكيف صار أضعف من أول
• ريحة غبار أو رطوبة لما تشغّل المكيف
• الغبار يرجع بسرعة على الطبلون

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المكان: خلف درج الطبلون جهة الراكب
• الكمية: فلتر واحد

قبل ما تطلب
• تأكد كم فلتر مركّب في سيارتك (واحد أو اثنين) قبل ما تحدد الكمية
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Cabin Air Filter for Honda Accord 1998-2002.

Cleans dust and pollen from the air before it reaches the cabin through the A/C vents.

When to replace it
• Weaker airflow from the vents
• Dusty or musty smell when the A/C is on
• Dust settling quickly on the dashboard

Part details
• Models: Honda Accord 1998-2002
• Location: Behind the glove box
• Quantity: One filter

Before you order
• Check whether your car takes one or two filters before choosing the quantity
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '80291s84a01 80291-s84-a01 80291s84a01 فلتر مكيف هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 cabin air filter (genuine) honda فلتر مكيف لهوندا اكورد من 1998 الي 2002. اسماء ثانيه للقطعه: فلتر المقصوره، فلتر مكيف داخلي. cabin air filter for honda accord 1998-2002. 1998 1999 2000 2001 2002'),
  ('98079-5514N', 'بوجي (شمعة احتراق) NGK PZFR5F-11 هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Spark Plug NGK PZFR5F-11 (Genuine)', 'بوجي (شمعة احتراق) NGK PZFR5F-11 هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Spark Plug NGK PZFR5F-11 (Genuine)', 'بوجي (شمعة احتراق) NGK PZFR5F-11 لهوندا أكورد من 1998 إلى 2002، 4 سلندر و V6. أسماء ثانية للقطعة: بواجي، شمعات، بلك.

يعطي الشرارة اللي تحرق خليط البنزين والهواء داخل السلندر.

متى يكون وقت التغيير؟
• تفتفة أو رجّة والسيارة واقفة
• صعوبة في التشغيل
• ضعف في العزم أو زيادة في صرف البنزين

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: 4 سلندر و V6
• المكان: رأس المكينة، بوجي لكل سلندر
• الكمية: بوجي واحد. مكينة 4 سلندر تحتاج 4، وV6 تحتاج 6

قبل ما تطلب
• يفضّل تغيّر الطقم كامل مع بعض
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Spark Plug NGK PZFR5F-11 for Honda Accord 1998-2002, 4-cyl and V6.

Makes the spark that ignites the fuel and air mixture inside the cylinder.

When to replace it
• Rough idle or misfiring
• Hard starting
• Loss of power or higher fuel use

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: 4-cyl and V6
• Location: Cylinder head, one plug per cylinder
• Quantity: One plug. A 4-cylinder needs 4, a V6 needs 6

Before you order
• Best replaced as a full set
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '980795514n 98079-5514n 980795514n بوجي (شمعه احتراق) ngk pzfr5f-11 هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 spark plug ngk pzfr5f-11 (genuine) honda بوجي (شمعه احتراق) ngk pzfr5f-11 لهوندا اكورد من 1998 الي 2002، 4 سلندر و v6. اسماء ثانيه للقطعه: بواجي، شمعات، بلك. spark plug ngk pzfr5f-11 for honda accord 1998-2002, 4-cyl and v6. 1998 1999 2000 2001 2002'),
  ('43022-SY8-A02', 'فحمات فرامل خلفية هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Rear Brake Pads (Genuine)', 'فحمات فرامل خلفية لهوندا أكورد من 1998 إلى 2002. أسماء ثانية للقطعة: تيل فرامل، أقمشة، سفايف.

تضغط على الهوب الخلفي وتساعد السيارة توقف بثبات. إذا خلصت، الفرملة تضعف والهوب يتلف.

متى يكون وقت التغيير؟
• صفير أو صوت حك معدن من ورا وقت الفرملة
• الدعسة تنزل أكثر من أول
• سماكة الفحمة الباقية قليلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المكان: العجلات الخلفية
• الكمية: طقم للعجلتين الخلفيتين، يمين ويسار

قبل ما تطلب
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• التركيب عند فني فرامل
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Pads for Honda Accord 1998-2002.

Press on the rear brake discs and help the car stop steadily. Worn pads weaken braking and damage the discs.

When to replace it
• Squealing or metal grinding from the rear when braking
• The pedal goes down further than before
• Little friction material left on the pad

Part details
• Models: Honda Accord 1998-2002
• Location: Rear wheels
• Quantity: One set for both rear wheels, left and right

Before you order
• Make sure your car has rear discs, not drums
• Have them fitted by a brake technician
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '43022sy8a02 43022-sy8-a02 43022sy8a02 فحمات فرامل خلفيه هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 rear brake pads (genuine) honda فحمات فرامل خلفيه لهوندا اكورد من 1998 الي 2002. اسماء ثانيه للقطعه: تيل فرامل، اقمشه، سفايف. rear brake pads for honda accord 1998-2002. 1998 1999 2000 2001 2002'),
  ('45251-S84-A01', 'هوب فرامل أمامي هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Front Brake Disc (Genuine)', 'هوب فرامل أمامي هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Front Brake Disc (Genuine)', 'هوب فرامل أمامي لهوندا أكورد من 1998 إلى 2002. أسماء ثانية للقطعة: ديسك فرامل، قرص فرامل.

القرص اللي تضغط عليه الفحمات عشان توقف العجلة. سلامة سطحه تفرق في قوة الفرملة وثباتها.

متى يكون وقت التغيير؟
• رجّة في الدركسون أو الدعسة وقت الفرملة
• خدوش عميقة أو حافة بارزة على الهوب
• صوت حك حتى مع فحمات جديدة

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المكان: العجلات الأمامية
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• يتغيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد من مقاس الهوب وعدد مسامير العجل قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Brake Disc for Honda Accord 1998-2002.

The disc the pads grip to stop the wheel. Its condition decides how strong and steady the braking feels.

When to replace it
• Steering wheel or pedal shaking when braking
• Deep scores or a raised edge on the disc
• Grinding even with new pads

Part details
• Models: Honda Accord 1998-2002
• Location: Front wheels
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Check the disc size and number of wheel bolts before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '45251s84a01 45251-s84-a01 45251s84a01 هوب فرامل امامي هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 front brake disc (genuine) honda هوب فرامل امامي لهوندا اكورد من 1998 الي 2002. اسماء ثانيه للقطعه: ديسك فرامل، قرص فرامل. front brake disc for honda accord 1998-2002. 1998 1999 2000 2001 2002'),
  ('42510-S84-A50', 'هوب فرامل خلفي هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Rear Brake Disc (Genuine)', 'هوب فرامل خلفي هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Rear Brake Disc (Genuine)', 'هوب فرامل خلفي لهوندا أكورد من 1998 إلى 2002، فئات EX. أسماء ثانية للقطعة: ديسك فرامل، قرص فرامل.

القرص الخلفي اللي تضغط عليه الفحمات عشان توقف العجلة.

متى يكون وقت التغيير؟
• رجّة في السيارة وقت الفرملة
• خدوش عميقة أو حافة بارزة على الهوب
• صوت حك من ورا حتى مع فحمات جديدة

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: فئات EX
• المكان: العجلات الخلفية
• الكمية: هوب واحد، والعجلتين تحتاج حبتين

قبل ما تطلب
• يتغيّر الهوبين مع بعض ومعهم فحمات جديدة
• تأكد إن فرامل سيارتك الخلفية هوبات مو درامات
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Brake Disc for Honda Accord 1998-2002, EX trims.

The rear disc the pads grip to stop the wheel.

When to replace it
• Vibration when braking
• Deep scores or a raised edge on the disc
• Grinding from the rear even with new pads

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: EX trims
• Location: Rear wheels
• Quantity: One disc; both wheels need two

Before you order
• Replace both sides together, with new pads
• Make sure your car has rear discs, not drums
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '42510s84a50 42510-s84-a50 42510s84a50 هوب فرامل خلفي هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 rear brake disc (genuine) honda هوب فرامل خلفي لهوندا اكورد من 1998 الي 2002، فيات ex. اسماء ثانيه للقطعه: ديسك فرامل، قرص فرامل. rear brake disc for honda accord 1998-2002, ex trims. 1998 1999 2000 2001 2002'),
  ('44300-S84-A02', 'رمان بلي عجلة أمامي كامل هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Front Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة أمامي هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Front Wheel Bearing (Genuine)', 'رمان بلي عجلة أمامي لهوندا أكورد من 1998 إلى 2002. أسماء ثانية للقطعة: رولمان بلي، بيرنج عجلة.

يخلي العجلة الأمامية تدور بسلاسة ويشيل حملها.

متى يكون وقت التغيير؟
• ونين يزيد مع السرعة
• الصوت يتغيّر لما تلف الدركسون
• رخاوة أو اهتزاز في العجلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المكان: العجلات الأمامية
• الكمية: بلي واحد لعجلة وحدة

قبل ما تطلب
• البلي فقط، بدون الصرة (الهب)
• التركيب يحتاج مكبس، فيفضّل عند ورشة
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Front Wheel Bearing for Honda Accord 1998-2002.

Lets the front wheel spin smoothly while carrying its load.

When to replace it
• A hum that gets louder with speed
• The noise changes when you turn the steering wheel
• Play or vibration in the wheel

Part details
• Models: Honda Accord 1998-2002
• Location: Front wheels
• Quantity: One bearing, for one wheel

Before you order
• Bearing only; the wheel hub is not included
• Needs a press to fit, so a workshop is recommended
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '44300s84a02 44300-s84-a02 44300s84a02 رمان بلي عجله امامي هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 front wheel bearing (genuine) honda رمان بلي عجله امامي لهوندا اكورد من 1998 الي 2002. اسماء ثانيه للقطعه: رولمان بلي، بيرنج عجله. front wheel bearing for honda accord 1998-2002. 1998 1999 2000 2001 2002'),
  ('42200-S84-C52', 'رمان بلي عجلة خلفي كامل هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Rear Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة خلفي كامل هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Rear Hub Bearing Assembly (Genuine)', 'رمان بلي عجلة خلفي كامل لهوندا أكورد من 1998 إلى 2002، فئات EX. أسماء ثانية للقطعة: رولمان بلي، صرة خلفية، بيرنج عجلة.

يخلي العجلة الخلفية تدور بسلاسة. القطعة كاملة: البلي مع الصرة اللي تتركب عليها العجلة.

متى يكون وقت التغيير؟
• ونين من ورا يزيد مع السرعة
• رخاوة أو اهتزاز في العجلة الخلفية
• لمبة ABS شغالة مع صوت من العجلة

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: فئات EX
• المكان: العجلات الخلفية
• الكمية: قطعة وحدة لعجلة وحدة

قبل ما تطلب
• تأكد من نوع الفرامل الخلفية (هوبات أو درامات) قبل الطلب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Rear Hub Bearing Assembly for Honda Accord 1998-2002, EX trims.

Lets the rear wheel spin smoothly. A complete unit: the bearing together with the hub the wheel bolts onto.

When to replace it
• A hum from the rear that gets louder with speed
• Play or vibration in the rear wheel
• ABS light together with wheel noise

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: EX trims
• Location: Rear wheels
• Quantity: One unit, for one wheel

Before you order
• Check your rear brake type (disc or drum) before ordering
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '42200s84c52 42200-s84-c52 42200s84c52 رمان بلي عجله خلفي كامل هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 rear hub bearing assembly (genuine) honda رمان بلي عجله خلفي كامل لهوندا اكورد من 1998 الي 2002، فيات ex. اسماء ثانيه للقطعه: رولمان بلي، صره خلفيه، بيرنج عجله. rear hub bearing assembly for honda accord 1998-2002, ex trims. 1998 1999 2000 2001 2002'),
  ('76620-S84-A01', 'مساحة زجاج أمامي - جهة السائق هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Wiper Blade Driver (Genuine)', 'مساحة زجاج أمامي - جهة السائق هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Wiper Blade Driver (Genuine)', 'مساحة زجاج أمامي - جهة السائق لهوندا أكورد من 1998 إلى 2002. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المكان: الزجاج الأمامي، جهة السائق
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة الراكب رقمها 76630-S84-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Driver for Honda Accord 1998-2002.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 1998-2002
• Location: Windshield, driver side
• Quantity: One blade

Before you order
• The passenger-side blade is 76630-S84-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76620s84a01 76620-s84-a01 76620s84a01 مساحه زجاج امامي - جهه السايق هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 wiper blade driver (genuine) honda مساحه زجاج امامي - جهه السايق لهوندا اكورد من 1998 الي 2002. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade driver for honda accord 1998-2002. 1998 1999 2000 2001 2002'),
  ('76630-S84-A01', 'مساحة زجاج أمامي - جهة الراكب هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Wiper Blade Passenger (Genuine)', 'مساحة زجاج أمامي - جهة الراكب هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Wiper Blade Passenger (Genuine)', 'مساحة زجاج أمامي - جهة الراكب لهوندا أكورد من 1998 إلى 2002. أسماء ثانية للقطعة: مساحات، ماسحة، شفرة مساحة.

تنظّف الزجاج الأمامي من المطر والغبار عشان تشوف الطريق واضح.

متى يكون وقت التغيير؟
• تترك خطوط أو أماكن ما تنمسح
• صرير أو نطّ على الزجاج
• المطاط ناشف أو متشقق من الشمس

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المكان: الزجاج الأمامي، جهة الراكب
• الكمية: مساحة وحدة

قبل ما تطلب
• مساحة جهة السائق رقمها 76620-S84-A01
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Wiper Blade Passenger for Honda Accord 1998-2002.

Clears rain and dust from the windshield so you can see the road.

When to replace it
• Streaks or missed areas
• Squeaking or jumping across the glass
• Rubber dried out or cracked by the sun

Part details
• Models: Honda Accord 1998-2002
• Location: Windshield, passenger side
• Quantity: One blade

Before you order
• The driver-side blade is 76620-S84-A01
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '76630s84a01 76630-s84-a01 76630s84a01 مساحه زجاج امامي - جهه الراكب هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 wiper blade passenger (genuine) honda مساحه زجاج امامي - جهه الراكب لهوندا اكورد من 1998 الي 2002. اسماء ثانيه للقطعه: مساحات، ماسحه، شفره مساحه. wiper blade passenger for honda accord 1998-2002. 1998 1999 2000 2001 2002'),
  ('12341-P0A-000', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Valve Cover Gasket (Genuine)', 'جلدة غطاء البلوف (الصبابات) لهوندا أكورد من 1998 إلى 2002، محرك 4 سلندر. أسماء ثانية للقطعة: وجه غطاء البلوف، جوان غطاء الصبابات.

تقفل الفراغ بين غطاء البلوف ورأس المكينة وتمنع تهريب الزيت.

متى يكون وقت التغيير؟
• زيت حول غطاء البلوف أو على جوانب المكينة
• ريحة زيت محروق
• زيت داخل حفر البواجي

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: محرك 4 سلندر
• المكان: تحت غطاء البلوف، فوق المكينة
• الكمية: جلدة وحدة

قبل ما تطلب
• نظّف السطح زين قبل التركيب عشان ما يرجع التهريب
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Valve Cover Gasket for Honda Accord 1998-2002, 4-cyl.

Seals the valve cover to the cylinder head and stops oil leaks.

When to replace it
• Oil around the valve cover or down the engine
• Burning oil smell
• Oil in the spark plug wells

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: 4-cyl
• Location: Under the valve cover, on top of the engine
• Quantity: One gasket

Before you order
• Clean the surface well before fitting so the leak does not come back
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '12341p0a000 12341-p0a-000 12341p0a000 جلده غطاء البلوف (الصبابات) هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 valve cover gasket (genuine) honda جلده غطاء البلوف (الصبابات) لهوندا اكورد من 1998 الي 2002، محرك 4 سلندر. اسماء ثانيه للقطعه: وجه غطاء البلوف، جوان غطاء الصبابات. valve cover gasket for honda accord 1998-2002, 4-cyl. 1998 1999 2000 2001 2002'),
  ('12030-P0A-000', 'طقم جلود غطاء البلوف هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Valve Cover Gasket Set (Genuine)', 'طقم جلود غطاء البلوف هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Valve Cover Gasket Set (Genuine)', 'طقم جلود غطاء البلوف لهوندا أكورد من 1998 إلى 2002، محرك 4 سلندر. أسماء ثانية للقطعة: وجيه غطاء البلوف، جوانات غطاء الصبابات.

طقم جلود يقفل غطاء البلوف ويمنع تهريب الزيت، ويغنيك عن طلب كل جلدة لحالها.

متى يكون وقت التغيير؟
• زيت حول غطاء البلوف أو على جوانب المكينة
• ريحة زيت محروق
• زيت داخل حفر البواجي

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: محرك 4 سلندر
• المكان: تحت غطاء البلوف، فوق المكينة
• الكمية: طقم واحد

قبل ما تطلب
• إذا تحتاج الجلدة الرئيسية فقط، رقمها 12341-P0A-000
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Valve Cover Gasket Set for Honda Accord 1998-2002, 4-cyl.

A gasket set that seals the valve cover and stops oil leaks, so you do not have to order each seal separately.

When to replace it
• Oil around the valve cover or down the engine
• Burning oil smell
• Oil in the spark plug wells

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: 4-cyl
• Location: Under the valve cover, on top of the engine
• Quantity: One set

Before you order
• If you only need the main gasket, its number is 12341-P0A-000
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '12030p0a000 12030-p0a-000 12030p0a000 طقم جلود غطاء البلوف هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 valve cover gasket set (genuine) honda طقم جلود غطاء البلوف لهوندا اكورد من 1998 الي 2002، محرك 4 سلندر. اسماء ثانيه للقطعه: وجيه غطاء البلوف، جوانات غطاء الصبابات. valve cover gasket set for honda accord 1998-2002, 4-cyl. 1998 1999 2000 2001 2002'),
  ('19200-P0A-003', 'طرمبة ماء هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Water Pump (Genuine)', 'طرمبة ماء هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Water Pump (Genuine)', 'طرمبة ماء لهوندا أكورد من 1998 إلى 2002، محرك 4 سلندر. أسماء ثانية للقطعة: مضخة ماء، طلمبة ماء.

تدوّر ماء الرديتر داخل المكينة عشان ما ترتفع حرارتها.

متى يكون وقت التغيير؟
• حرارة المكينة ترتفع
• تنقيط ماء من مقدمة المكينة
• ونين أو صوت حك من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: محرك 4 سلندر
• المكان: مقدمة المكينة
• الكمية: طرمبة وحدة

قبل ما تطلب
• لا تكمل سواقة والحرارة مرتفعة
• التركيب يحتاج ماء رديتر جديد
• تشتغل على سير التايمن، فيفضّل تغيّرهم مع بعض (السير رقمه 14400-PAA-A02)
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Water Pump for Honda Accord 1998-2002, 4-cyl.

Circulates coolant through the engine so it does not overheat.

When to replace it
• Engine temperature rising
• Coolant dripping from the front of the engine
• Whining or grinding from the belt side

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: 4-cyl
• Location: Front of the engine
• Quantity: One pump

Before you order
• Do not keep driving with the engine overheating
• New coolant is needed when fitting it
• Driven by the timing belt, so best replaced together (belt number 14400-PAA-A02)
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '19200p0a003 19200-p0a-003 19200p0a003 طرمبه ماء هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 water pump (genuine) honda طرمبه ماء لهوندا اكورد من 1998 الي 2002، محرك 4 سلندر. اسماء ثانيه للقطعه: مضخه ماء، طلمبه ماء. water pump for honda accord 1998-2002, 4-cyl. 1998 1999 2000 2001 2002'),
  ('14400-PAA-A02', 'سير تايمن هوندا أكورد 1998 إلى 2002 (4 سلندر) - أصلي', 'Honda Accord 1998-2002 Timing Belt (4-cyl) (Genuine)', 'سير تايمن هوندا أكورد 1998 إلى 2002 (4 سلندر) - أصلي', 'Honda Accord 1998-2002 Timing Belt (4-cyl) (Genuine)', 'سير تايمن لهوندا أكورد من 1998 إلى 2002، محرك 4 سلندر. أسماء ثانية للقطعة: سير صدر، سير تايمنق.

يربط الكرنك بالكامات ويخلي البلوف تفتح وتقفل في وقتها بالضبط.

متى يكون وقت التغيير؟
• عند المسافة أو المدة المذكورة في كتيب السيارة
• تشققات أو تآكل في أسنان السير
• وصول زيت أو ماء للسير

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: محرك 4 سلندر
• المكان: خلف أغطية التايمن في جنب المكينة
• الكمية: سير واحد

قبل ما تطلب
• لا تأخر تغييره، لأن انقطاعه ممكن يتلف المكينة
• يفضّل تغيّر معه الشداد وطرمبة الماء
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Timing Belt for Honda Accord 1998-2002, 4-cyl.

Links the crankshaft to the camshafts so the valves open and close at exactly the right moment.

When to replace it
• At the mileage or age given in the owner’s manual
• Cracks or worn teeth on the belt
• Oil or coolant getting onto the belt

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: 4-cyl
• Location: Behind the timing covers at the side of the engine
• Quantity: One belt

Before you order
• Do not delay it: a snapped belt can badly damage the engine
• Best replaced together with the tensioner and water pump
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '14400paaa02 14400-paa-a02 14400paaa02 سير تايمن هوندا اكورد 1998 الي 2002 (4 سلندر) - اصلي honda accord 1998-2002 timing belt (4-cyl) (genuine) honda سير تايمن لهوندا اكورد من 1998 الي 2002، محرك 4 سلندر. اسماء ثانيه للقطعه: سير صدر، سير تايمنق. timing belt for honda accord 1998-2002, 4-cyl. 1998 1999 2000 2001 2002'),
  ('13405-PAA-A03', 'سير البلانس هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Balancer Timing Belt (Genuine)', 'سير البلانس هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Balancer Timing Belt (Genuine)', 'سير البلانس لهوندا أكورد من 1998 إلى 2002، محرك 4 سلندر. أسماء ثانية للقطعة: سير التوازن، سير بلنس.

يشغّل أعمدة التوازن اللي تخفف اهتزاز المكينة.

متى يكون وقت التغيير؟
• مع تغيير سير التايمن
• تشققات أو تآكل في أسنان السير
• وصول زيت أو ماء للسير

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: محرك 4 سلندر
• المكان: خلف أغطية التايمن في جنب المكينة
• الكمية: سير واحد

قبل ما تطلب
• سير التايمن لنفس المكينة رقمه 14400-PAA-A02
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Balancer Timing Belt for Honda Accord 1998-2002, 4-cyl.

Drives the balance shafts that smooth out engine vibration.

When to replace it
• When the timing belt is replaced
• Cracks or worn teeth on the belt
• Oil or coolant getting onto the belt

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: 4-cyl
• Location: Behind the timing covers at the side of the engine
• Quantity: One belt

Before you order
• The timing belt for the same engine is 14400-PAA-A02
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '13405paaa03 13405-paa-a03 13405paaa03 سير البلانس هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 balancer timing belt (genuine) honda سير البلانس لهوندا اكورد من 1998 الي 2002، محرك 4 سلندر. اسماء ثانيه للقطعه: سير التوازن، سير بلنس. balancer timing belt for honda accord 1998-2002, 4-cyl. 1998 1999 2000 2001 2002'),
  ('14400-P8A-A02', 'سير تايمن هوندا أكورد 1998 إلى 2002 (V6) - أصلي', 'Honda Accord 1998-2002 Timing Belt (V6) (Genuine)', 'سير تايمن هوندا أكورد 1998 إلى 2002 (V6) - أصلي', 'Honda Accord 1998-2002 Timing Belt (V6) (Genuine)', 'سير تايمن لهوندا أكورد من 1998 إلى 2002، محرك V6. أسماء ثانية للقطعة: سير صدر، سير تايمنق.

يربط الكرنك بالكامات ويخلي البلوف تفتح وتقفل في وقتها بالضبط.

متى يكون وقت التغيير؟
• عند المسافة أو المدة المذكورة في كتيب السيارة
• تشققات أو تآكل في أسنان السير
• وصول زيت أو ماء للسير

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: محرك V6
• المكان: خلف أغطية التايمن في جنب المكينة
• الكمية: سير واحد

قبل ما تطلب
• لا تأخر تغييره، لأن انقطاعه ممكن يتلف المكينة
• يفضّل تغيّر معه الشداد وطرمبة الماء
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Timing Belt for Honda Accord 1998-2002, V6.

Links the crankshaft to the camshafts so the valves open and close at exactly the right moment.

When to replace it
• At the mileage or age given in the owner’s manual
• Cracks or worn teeth on the belt
• Oil or coolant getting onto the belt

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: V6
• Location: Behind the timing covers at the side of the engine
• Quantity: One belt

Before you order
• Do not delay it: a snapped belt can badly damage the engine
• Best replaced together with the tensioner and water pump
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '14400p8aa02 14400-p8a-a02 14400p8aa02 سير تايمن هوندا اكورد 1998 الي 2002 (v6) - اصلي honda accord 1998-2002 timing belt (v6) (genuine) honda سير تايمن لهوندا اكورد من 1998 الي 2002، محرك v6. اسماء ثانيه للقطعه: سير صدر، سير تايمنق. timing belt for honda accord 1998-2002, v6. 1998 1999 2000 2001 2002'),
  ('31100-P8C-A02', 'دينمو (مولد كهرباء) هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Alternator (Genuine)', 'دينمو (مولد كهرباء) هوندا أكورد 1998 إلى 2002 - أصلي', 'Honda Accord 1998-2002 Alternator (Genuine)', 'دينمو (مولد كهرباء) لهوندا أكورد من 1998 إلى 2002، محرك V6. أسماء ثانية للقطعة: دينامو، شاحن البطارية.

يشحن البطارية ويغذّي كهرباء السيارة طول ما المكينة شغالة.

متى يكون وقت التغيير؟
• لمبة البطارية شغالة في الطبلون
• البطارية تفضى بسرعة أو الأنوار تضعف
• صوت ونين أو خشخشة من جهة السير

تفاصيل القطعة
• الموديلات: هوندا أكورد 1998 إلى 2002
• المحرك أو الفئة: محرك V6
• المكان: مقدمة المكينة، يشتغل على السير
• الكمية: دينمو واحد

قبل ما تطلب
• افحص البطارية والسير قبل ما تغيّر الدينمو
• طابق رقم القطعة مع القطعة القديمة أو برقم الهيكل (VIN)، لأن المواصفات تختلف أحياناً بين السيارات الخليجية والأمريكية
• الصورة للتوضيح، والمعتمد هو رقم القطعة', 'Alternator for Honda Accord 1998-2002, V6.

Charges the battery and powers the car’s electrics while the engine is running.

When to replace it
• Battery light on the dashboard
• Battery going flat quickly or dimming lights
• Whining or rattling from the belt side

Part details
• Models: Honda Accord 1998-2002
• Engine or trim: V6
• Location: Front of the engine, driven by the belt
• Quantity: One alternator

Before you order
• Check the battery and belt before replacing the alternator
• Match the part number with your old part or by VIN: Gulf and US cars sometimes have different specs
• The photo is for illustration; the part number is what counts', '31100p8ca02 31100-p8c-a02 31100p8ca02 دينمو (مولد كهرباء) هوندا اكورد 1998 الي 2002 - اصلي honda accord 1998-2002 alternator (genuine) honda دينمو (مولد كهرباء) لهوندا اكورد من 1998 الي 2002، محرك v6. اسماء ثانيه للقطعه: دينامو، شاحن البطاريه. alternator for honda accord 1998-2002, v6. 1998 1999 2000 2001 2002')
) AS v(oem, old_ar, old_en, new_ar, new_en, d_ar, d_en, search)
WHERE p."oemNumber" = v.oem
  AND p."brand" = 'HONDA'
  AND p."nameAr" = v.old_ar
  AND p."descriptionAr" LIKE 'قطعة هوندا أصلية (Genuine Honda). متوافقة مع هوندا أكورد%';

-- 2) Bring back the "where it sits in the car" illustration as the second image.
INSERT INTO "ProductImage" ("id", "productId", "url", "sortOrder")
SELECT 'aci' || md5(p."id"), p."id", '/parts/' || p."oemNumber" || '.png', 0
FROM "Product" p
WHERE p."brand" = 'HONDA'
  AND p."nameAr" LIKE '%أكورد%'
  AND p."oemNumber" IN ('12030-P0A-000', '12290-5A2-A02', '12290-R40-A02', '12341-5A2-A01', '12341-P0A-000', '12341-R40-A00', '12341-RPY-G01', '12341-RTA-000', '13405-PAA-A03', '14400-P8A-A02', '14400-PAA-A02', '15400-PLC-004', '17220-5A2-A00', '17220-5G0-A00', '17220-6A0-A00', '17220-6B2-A00', '17220-P8C-A00', '17220-PAA-A00', '17220-R40-A00', '17220-R70-A00', '17220-RAA-A00', '17220-RAA-A01', '17220-RCA-A00', '17220-RDA-A00', '19200-5A2-A01', '19200-6A0-A01', '19200-6B2-A01', '19200-P0A-003', '19200-R40-A01', '19200-RAA-A01', '19301-RAA-A02', '19310-5MS-H01', '30520-RCA-S01', '30520-RRA-007', '31100-5A2-A02', '31100-P8C-A02', '31100-R40-A01', '31100-RAA-A05', '31100-RTA-033', '31110-5AG-Z01', '36531-5A2-A01', '36531-6A0-A01', '36531-R40-A01', '36531-RAA-A02', '36532-5A2-A01', '36532-6A0-A01', '36532-R40-A01', '36532-RAA-A02', '42200-S84-C52', '42200-SDA-A51', '42200-T2A-A51', '42200-TA0-A51', '42510-S84-A50', '42510-SDA-A00', '42510-T2F-A00', '42510-TA0-A02', '43022-SV4-G23', '43022-SY8-A02', '43022-TA0-A41', '43022-TA0-A81', '43022-TVA-A51', '44300-S84-A02', '44300-T2A-A51', '44300-T2A-A61', '44300-TA0-A62', '44300-TR4-A51', '44305-T2A-A21', '44305-TA0-A50', '44305-TVA-A51', '44306-T2A-A21', '44306-TA0-A50', '44306-TVA-A51', '45022-SDA-A10', '45022-SDB-A11', '45022-T2F-A01', '45022-T2G-A01', '45022-TA5-X01', '45022-TE0-A61', '45022-TVA-A00', '45022-TVC-A51', '45251-S84-A01', '45251-T2F-A51', '45251-TA5-A00', '76620-S84-A01', '76620-SDA-A01', '76620-T2F-A01', '76620-TA0-A02', '76620-TVA-A01', '76630-S84-A01', '76630-SDA-A01', '76630-T2F-A01', '76630-TA0-A02', '76630-TVA-A01', '76632-TZ3-A04', '80291-S84-A01', '80292-SDA-A01', '80292-TBA-A11', '98079-5514N', '9807B-5617W')
  AND EXISTS (SELECT 1 FROM "ProductImage" i WHERE i."productId" = p."id" AND i."url" = '/parts/supplier/' || p."oemNumber" || '.jpg')
  AND NOT EXISTS (SELECT 1 FROM "ProductImage" i WHERE i."productId" = p."id" AND i."url" = '/parts/' || p."oemNumber" || '.png')
ON CONFLICT ("id") DO NOTHING;

-- 3) English names for the categories created by the import.
UPDATE "Category" c SET "nameEn" = v.en
FROM (VALUES ('تبريد', 'Cooling'), ('تعليق ومحاور', 'Suspension & Axles'), ('زيوت وسوائل', 'Oils & Fluids'), ('فرامل', 'Brakes'), ('فلاتر', 'Filters'), ('كهرباء وإشعال', 'Electrical & Ignition'), ('محرك', 'Engine'), ('مساحات', 'Wipers')) AS v(ar, en)
WHERE c."nameAr" = v.ar AND (c."nameEn" IS NULL OR c."nameEn" = '' OR c."nameEn" = c."nameAr");
