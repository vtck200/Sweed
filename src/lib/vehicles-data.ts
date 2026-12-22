// Car makes and models known in Saudi Arabia / the Gulf, model years 1990 onwards.
// One model per entry: "English|Arabic|from-to". Leave "from" out when sold since 1990 or earlier,
// and "to" out when still sold. Ranges are generous on purpose: better one extra year than a missing one.
// To add a model, add an entry here; it shows up in search, brand pages, admin and import at once.
export type Country = "jp" | "us" | "kr" | "eu";
export type RawMake = { slug: string; en: string; ar: string; country: Country; also?: string[]; models: string };

export const RAW_MAKES: RawMake[] = [
  // ---------------- Japan ----------------
  { slug: "toyota", en: "Toyota", ar: "تويوتا", country: "jp", also: ["تيوتا"], models: `
Camry|كامري; Corolla|كورولا; Corolla Cross|كورولا كروس|2020-; Yaris|يارس|1999-; Yaris Cross|يارس كروس|2020-; Echo|إيكو|1999-2006; Avalon|أفالون|1994-2023;
Crown|كراون; Cressida|كرسيدا|-1996; Corona|كورونا|-2001; Aurion|أوريون|2006-2018; Prius|بريوس|1997-; Raize|رايز|2019-; Rush|راش|2006-2023; RAV4|راف فور|1994-;
Fortuner|فورتشنر|2004-; Highlander|هايلاندر|2000-; Land Cruiser|لاندكروزر; Land Cruiser Prado|برادو; Land Cruiser 70|لاندكروزر 70 (شاص وربع); FJ Cruiser|إف جي كروزر|2006-2023;
Sequoia|سيكويا|2000-; 4Runner|فورنر; Hilux|هايلكس; Tundra|تندرا|1999-; Tacoma|تاكوما|1995-; Innova|إنوفا|2004-; Previa|بريفيا|1990-2019; Sienna|سيينا|1997-; Granvia|جرانفيا|1995-;
Avanza|أفانزا|2003-; Veloz|فيلوز|2021-; Hiace|هايس; Coaster|كوستر; Urban Cruiser|أوربان كروزر|2008-; C-HR|سي إتش آر|2016-; Zelas|زيلاس|2010-2017; Supra|سوبرا; Celica|سيليكا|-2006; MR2|إم آر 2|-2007; GR86|جي آر 86|2012-; Venza|فينزا|2008-; Matrix|ماتركس|2002-2014` },
  { slug: "lexus", en: "Lexus", ar: "لكزس", country: "jp", models: `
ES|ES; LS|إل إس; GS|جي إس|1993-2020; IS|IS|1998-; RC|آر سي|2014-; LC|إل سي|2017-; SC|إس سي|1991-2010; CT|سي تي|2011-2022; HS|إتش إس|2009-2018; UX|يو إكس|2018-; NX|إن إكس|2014-;
RX|آر إكس|1998-; RZ|آر زد|2022-; TX|تي إكس|2023-; GX|جي إكس|2002-; LX|إل إكس|1996-; LM|إل إم|2020-; LFA|إل إف إيه|2010-2013` },
  { slug: "nissan", en: "Nissan", ar: "نيسان", country: "jp", models: `
Sunny|صني; Sentra|سنترا; Altima|ألتيما|1992-; Maxima|ماكسيما|-2024; Tiida|تيدا|2004-2018; Versa|فيرسا|2006-; Micra|ميكرا|-2024; Bluebird|بلوبيرد|-2001; Cedric|سدريك|-2005; Gloria|جلوريا|-2005; Laurel|لوريل|-2003; Primera|بريميرا|1990-2008; Teana|تيانا|2003-2020;
Kicks|كيكس|2016-; Juke|جوك|2010-; Qashqai|قاشقاي|2006-; X-Trail|إكس تريل|2000-; Rogue|روج|2007-; Murano|مورانو|2002-; Pathfinder|باثفايندر; Terrano|تيرانو|-2006; X-Terra|إكستيرا|1999-; Magnite|ماجنايت|2020-; Patrol|باترول; Patrol Safari|باترول سفاري; Patrol Pickup|باترول شاص|-2022; Armada|أرمادا|2003-;
Navara|نافارا|1997-; Hardbody Pickup|ددسن (بيك أب)|-2015; Titan|تيتان|2003-2025; Frontier|فرونتير|1997-; Urvan|أورفان; Civilian|سيفيليان|-2021; Quest|كويست|1992-2017; Z / 350Z / 370Z|زد (350 و370)|2002-; 300ZX|300 زد إكس|-2000; GT-R|جي تي آر|2007-; Skyline|سكايلاين; Silvia|سيلفيا|-2002; Leaf|ليف|2010-; Tsuru / B13|سوبر صالون (B13)|1990-2017` },
  { slug: "infiniti", en: "Infiniti", ar: "إنفينيتي", country: "jp", models: `
G|جي (G25 وG35 وG37)|1990-2016; Q30|كيو 30|2015-2020; Q45|كيو 45|1990-2006; Q50|كيو 50|2013-; Q60|كيو 60|2013-2023; Q70|كيو 70|2013-2020; M|إم (M35 وM37 وM56)|1990-2013; I30 / I35|آي 30 وآي 35|1995-2004;
FX|إف إكس (FX35 وFX45 وFX50)|2002-2013; EX|إي إكس (EX35)|2007-2013; JX35|جي إكس 35|2012-2014; QX4|كيو إكس 4|1996-2003; QX30|كيو إكس 30|2016-2020; QX50|كيو إكس 50|2013-; QX55|كيو إكس 55|2021-; QX56|كيو إكس 56|2004-2013; QX60|كيو إكس 60|2013-; QX70|كيو إكس 70|2013-2018; QX80|كيو إكس 80|2013-` },
  { slug: "honda", en: "Honda", ar: "هوندا", country: "jp", models: `
Accord|أكورد; Civic|سيفيك; City|سيتي|1996-; Crosstour|كروستور|2009-2016; Legend|ليجند|-2021; Prelude|بريلود; Integra|إنتيجرا|-2006; Jazz|جاز|2001-; HR-V|إتش آر في|1998-; CR-V|سي آر في|1995-; ZR-V|زد آر في|2022-; Pilot|بايلوت|2002-; Passport|باسبورت|1993-; MR-V|إم آر في|2002-2016; Odyssey|أوديسي|1994-; Ridgeline|ريدجلاين|2005-; Element|إليمنت|2002-2011; S2000|إس 2000|1999-2009; CR-Z|سي آر زد|2010-2016; Insight|إنسايت|1999-2022` },
  { slug: "acura", en: "Acura", ar: "أكورا", country: "jp", models: `
TL|تي إل|1995-2014; TSX|تي إس إكس|2003-2014; TLX|تي إل إكس|2014-2025; ILX|آي إل إكس|2012-2022; RL|آر إل|1995-2012; RLX|آر إل إكس|2013-2020; Integra|إنتيجرا; RSX|آر إس إكس|2001-2006; MDX|إم دي إكس|2000-; RDX|آر دي إكس|2006-; ZDX|زد دي إكس|2009-; NSX|إن إس إكس|1990-2022` },
  { slug: "mazda", en: "Mazda", ar: "مازدا", country: "jp", models: `
Mazda 2|مازدا 2|2002-; Mazda 3|مازدا 3|2003-; Mazda 5|مازدا 5|2005-2018; Mazda 6|مازدا 6|2002-; 323|323|-2004; 626|626|-2003; 929|929|-1998; Xedos|زيدوس|1992-2003; CX-3|سي إكس 3|2015-; CX-30|سي إكس 30|2019-; CX-5|سي إكس 5|2012-; CX-50|سي إكس 50|2022-; CX-60|سي إكس 60|2022-; CX-7|سي إكس 7|2006-2013; CX-8|سي إكس 8|2017-; CX-80|سي إكس 80|2024-; CX-9|سي إكس 9|2006-2024; CX-90|سي إكس 90|2023-; Tribute|تريبيوت|2000-2011; MPV|إم بي في|-2016; Premacy|بريماسي|1999-2010; BT-50|بي تي 50|2006-; B-Series Pickup|بيك أب (B2200 وB2500)|-2009; MX-5|إم إكس 5; RX-7|آر إكس 7|-2002; RX-8|آر إكس 8|2003-2012` },
  { slug: "mitsubishi", en: "Mitsubishi", ar: "ميتسوبيشي", country: "jp", also: ["متسوبيشي", "ميتسوبيشى"], models: `
Lancer|لانسر|-2017; Lancer Evolution|لانسر إيفو|1992-2016; Galant|جالنت|-2012; Attrage|أتراج|2013-; Mirage|ميراج; Magna|ماجنا|-2005; Colt|كولت; Eclipse|إكلبس|-2012; Eclipse Cross|إكلبس كروس|2017-; ASX|إيه إس إكس|2010-; Outlander|أوتلاندر|2001-; Xpander|إكسباندر|2017-; Xforce|إكسفورس|2023-; Pajero|باجيرو; Pajero Sport|باجيرو سبورت (ناتيفا)|1996-; Montero Sport|مونتيرو سبورت|1996-; Endeavor|إنديفور|2003-2011; Grandis|جرانديس|2003-2011; L200|إل 200; L300|إل 300; Space Wagon|سبيس واجن|-2004; 3000GT|3000 جي تي|-2001; Canter|كانتر` },
  { slug: "suzuki", en: "Suzuki", ar: "سوزوكي", country: "jp", models: `
Swift|سويفت; Dzire|ديزاير|2008-; Baleno|بالينو|1995-; Ciaz|سياز|2014-; Celerio|سيليريو|2008-; Alto|ألتو; S-Presso|إس بريسو|2019-; Kizashi|كيزاشي|2009-2016; Liana|ليانا|2001-2008; SX4|إس إكس 4|2006-; Ertiga|إرتيجا|2012-; XL7|إكس إل 7|1998-; Fronx|فرونكس|2023-; Vitara|فيتارا; Grand Vitara|جراند فيتارا|1998-; Jimny|جيمني; Samurai|ساموراي|-2004; APV|إيه بي في|2004-; Carry|كاري` },
  { slug: "subaru", en: "Subaru", ar: "سوبارو", country: "jp", models: `
Impreza|إمبريزا|1992-; WRX|دبليو آر إكس|1992-; Legacy|ليجاسي|-2025; Outback|أوتباك|1994-; Forester|فورستر|1997-; XV / Crosstrek|إكس في (كروستريك)|2011-; BRZ|بي آر زد|2012-; Tribeca|تريبيكا|2005-2014; Ascent / Evoltis|إيفولتس (أسنت)|2018-; Solterra|سولتيرا|2022-` },
  { slug: "isuzu", en: "Isuzu", ar: "إيسوزو", country: "jp", also: ["ايسوزو"], models: `
D-Max|ديماكس|2002-; Pickup / TF|بيك أب (TF)|-2004; MU-X|إم يو إكس|2013-; Trooper|تروبر|-2005; Rodeo|روديو|1990-2004; Ascender|أسندر|2002-2008; NPR|دينا (NPR)` },
  { slug: "daihatsu", en: "Daihatsu", ar: "دايهاتسو", country: "jp", models: `
Terios|تيريوس|1997-2017; Sirion|سيريون|1998-2018; Charade|شاريد|-2013; Applause|أبلوز|-2000; Rocky / Feroza|روكي (فيروزا)|-2002; Gran Max|جران ماكس|2007-; Materia|ماتيريا|2006-2013; YRV|واي آر في|2000-2006; Delta|دلتا|-2010` },

  // ---------------- USA ----------------
  { slug: "ford", en: "Ford", ar: "فورد", country: "us", models: `
Crown Victoria|كراون فيكتوريا|-2012; Taurus|تورس; Fusion|فيوجن|2005-2020; Five Hundred|فايف هندرد|2004-2007; Focus|فوكس|1998-2025; Fiesta|فييستا|-2023; Figo|فيجو|2010-2022; Contour / Mondeo|مونديو|1993-2022; Escort|إسكورت|-2004; Mustang|موستنج; Mustang Mach-E|موستنج ماك إي|2020-; GT|جي تي|2004-2022; Thunderbird|ثندربيرد|-2005; Probe|بروب|-1997;
EcoSport|إيكو سبورت|2003-2022; Escape|إسكيب|2000-; Territory|تيريتوري|2004-; Edge|إيدج|2006-2024; Flex|فلكس|2008-2019; Explorer|إكسبلورر|1990-; Expedition|إكسبيدشن|1996-; Excursion|إكسكيرجن|1999-2006; Everest|إيفرست|2003-; Bronco|برونكو; Bronco Sport|برونكو سبورت|2020-; Freestyle|فري ستايل|2004-2007; Ranger|رينجر; F-150|إف 150; F-250|إف 250; F-350|إف 350; Sport Trac|سبورت تراك|2000-2010; Maverick|مافريك|2021-; Windstar / Freestar|ويندستار|1994-2007; Econoline / E-Series|إيكونولاين; Transit|ترانزيت; Tourneo|تورنيو|1995-` },
  { slug: "chevrolet", en: "Chevrolet", ar: "شفروليه", country: "us", also: ["شيفروليه", "شفرولية", "شفر", "chevy"], models: `
Caprice|كابريس|-2017; Lumina|لومينا|-2013; Impala|إمبالا|1994-2020; Malibu|ماليبو|1996-2025; Cruze|كروز|2008-2023; Optra|أوبترا|2003-; Aveo|أفيو|2002-; Sonic|سونيك|2011-2020; Spark|سبارك|1998-2022; Epica|إبيكا|2000-2015; Cavalier|كافالير; Corsica / Beretta|كورسيكا|-1996; Camaro|كامارو|-2024; Corvette|كورفيت; SS|إس إس|2013-2017; Monte Carlo|مونتي كارلو|1994-2007; Bolt|بولت|2016-;
Trax|تراكس|2012-; Tracker|تراكر; Groove|جروف|2020-; Captiva|كابتيفا|2006-; Equinox|إكوينوكس|2004-; Blazer|بليزر; TrailBlazer|تريل بليزر|2001-; Traverse|ترافيرس|2008-; Tahoe|تاهو|1994-; Suburban|سوبربان; Silverado|سلفرادو|-; C/K Pickup|بيك أب (C/K)|-2002; Avalanche|أفالانش|2001-2013; Colorado|كولورادو|2003-; S-10|إس 10|-2012; SSR|إس إس آر|2003-2006; Astro|أسترو|-2005; Venture / Uplander|أبلاندر|1996-2009; Express|إكسبرس|1995-; HHR|إتش إتش آر|2005-2011; Orlando|أورلاندو|2010-2018` },
  { slug: "gmc", en: "GMC", ar: "جي إم سي", country: "us", also: ["جمس", "جي ام سي"], models: `
Yukon|يوكن|1991-; Yukon XL|يوكن إكس إل|1999-; Suburban|سوبربان|-1999; Sierra|سييرا; Sierra Classic / C-K Pickup|بيك أب (C/K)|-2002; Terrain|تيرين|2009-; Acadia|أكاديا|2006-; Envoy|إنفوي|1997-2009; Jimmy|جيمي|-2005; Canyon|كانيون|2003-; Sonoma|سونوما|1990-2004; Savana|سافانا|1995-; Safari|سفاري|-2005; Hummer EV|هامر EV|2021-` },
  { slug: "dodge", en: "Dodge", ar: "دودج", country: "us", also: ["دوج"], models: `
Charger|تشارجر|2005-; Challenger|تشالنجر|2008-2023; Durango|دورانجو|1997-; Avenger|أفينجر|1994-2014; Intrepid|إنتربيد|1992-2004; Neon|نيون|1994-2020; Stratus|ستراتوس|1995-2006; Caliber|كاليبر|2006-2012; Magnum|ماجنوم|2004-2008; Nitro|نيترو|2006-2012; Journey|جورني|2008-; Dart|دارت|2012-2016; Hornet|هورنت|2022-; Caravan / Grand Caravan|كرفان|-2020; Viper|فايبر|1991-2017; Ram 1500|رام 1500|-2012; Ram 2500 / 3500|رام 2500 و3500|-2012; Dakota|داكوتا|-2011; Spirit|سبيريت|-1995; Attitude|أتيتيود|2005-` },
  { slug: "ram", en: "RAM", ar: "رام", country: "us", models: `
1500|1500|2010-; 2500|2500|2010-; 3500|3500|2010-; 700|700|2014-; ProMaster|بروماستر|2013-` },
  { slug: "chrysler", en: "Chrysler", ar: "كرايسلر", country: "us", models: `
300C|300 سي|2004-2023; 300M|300 إم|1998-2004; 200|200|2010-2017; Sebring|سيبرينج|1994-2010; Concorde|كونكورد|1992-2004; LHS|إل إتش إس|1993-2001; New Yorker|نيويوركر|-1996; Neon|نيون|1994-2005; PT Cruiser|بي تي كروزر|2000-2010; Crossfire|كروسفاير|2003-2008; Aspen|أسبن|2006-2009; Pacifica|باسيفيكا|2003-; Town & Country / Voyager|فوياجر; Cirrus|سيروس|1994-2000` },
  { slug: "jeep", en: "Jeep", ar: "جيب", country: "us", models: `
Wrangler|رانجلر; Gladiator|جلاديتور|2019-; Cherokee|شيروكي; Grand Cherokee|جراند شيروكي|1992-; Grand Cherokee L|جراند شيروكي إل|2021-; Compass|كومباس|2006-; Patriot|باتريوت|2006-2017; Renegade|رينيجيد|2014-; Liberty|ليبرتي|2001-2013; Commander|كوماندر|2005-; Wagoneer / Grand Wagoneer|واجونير; Avenger|أفينجر|2022-` },
  { slug: "cadillac", en: "Cadillac", ar: "كاديلاك", country: "us", models: `
DeVille|ديفيل|-2005; DTS|دي تي إس|2005-2011; Fleetwood|فليتوود|-1996; Seville / STS|سيفيل (STS)|-2011; Eldorado|إلدورادو|-2002; CTS|سي تي إس|2002-2019; ATS|إيه تي إس|2012-2019; BLS|بي إل إس|2005-2010; CT4|سي تي 4|2019-; CT5|سي تي 5|2019-; CT6|سي تي 6|2016-; XTS|إكس تي إس|2012-2019; XLR|إكس إل آر|2003-2009; SRX|إس آر إكس|2003-2016; XT4|إكس تي 4|2018-; XT5|إكس تي 5|2016-; XT6|إكس تي 6|2019-; Escalade|إسكاليد|1998-; Lyriq|ليريك|2022-; Optiq|أوبتيك|2024-` },
  { slug: "lincoln", en: "Lincoln", ar: "لينكولن", country: "us", models: `
Town Car|تاون كار|-2011; Continental|كونتيننتال|-2020; Mark Series|مارك|-1998; LS|إل إس|1999-2006; Zephyr / MKZ|إم كي زد (زفير)|2005-; MKS|إم كي إس|2008-2016; MKC|إم كي سي|2014-2019; MKX|إم كي إكس|2006-2018; MKT|إم كي تي|2009-2019; Corsair|كورسير|2019-; Nautilus|نوتيلوس|2018-; Aviator|أفياتور|2002-; Navigator|نافيجيتور|1997-` },
  { slug: "mercury", en: "Mercury", ar: "ميركوري", country: "us", models: `
Grand Marquis|جراند ماركيز|-2011; Marauder|ماروردر|2002-2004; Sable|سيبل|-2009; Milan|ميلان|2005-2011; Montego|مونتيجو|2004-2007; Mountaineer|مونتنير|1996-2010; Mariner|مارينر|2004-2011; Cougar|كوجر|-2002; Mystique|ميستيك|1994-2000` },
  { slug: "buick", en: "Buick", ar: "بيوك", country: "us", models: `
Park Avenue|بارك أفينيو|1990-2012; LeSabre|ليسابر|-2005; Roadmaster|رودماستر|1990-1996; Century|سنتشري; Regal|ريجال; LaCrosse|لاكروس|2004-; Lucerne|لوسيرن|2005-2011; Verano|فيرانو|2010-; Rendezvous|رانديفو|2001-2007; Rainier|رينير|2003-2007; Encore|إنكور|2012-; Envision|إنفيجن|2014-; Enclave|إنكليف|2007-` },
  { slug: "pontiac", en: "Pontiac", ar: "بونتياك", country: "us", models: `
Bonneville|بونفيل|-2005; Grand Prix|جراند بري|-2008; Grand Am|جراند أم|-2005; Firebird / Trans Am|فايربيرد|-2002; GTO|جي تي أو|2003-2006; G6|جي 6|2004-2010; G8|جي 8|2007-2009; Solstice|سولستيس|2005-2010; Sunfire|صن فاير|1994-2005; Vibe|فايب|2002-2010; Aztek|أزتك|2000-2005; Torrent|تورنت|2005-2009` },
  { slug: "hummer", en: "Hummer", ar: "هامر", country: "us", models: `
H1|إتش 1|1992-2006; H2|إتش 2|2002-2010; H3|إتش 3|2005-2010` },
  { slug: "tesla", en: "Tesla", ar: "تسلا", country: "us", models: `
Model S|موديل إس|2012-; Model 3|موديل 3|2017-; Model X|موديل إكس|2015-; Model Y|موديل واي|2020-; Cybertruck|سايبرترك|2023-` },

  // ---------------- Korea ----------------
  { slug: "hyundai", en: "Hyundai", ar: "هيونداي", country: "kr", also: ["هونداي", "هيونداى", "هونداى"], models: `
Accent|أكسنت|1994-; Verna|فيرنا|1999-; Elantra|إلنترا|1990-; Avante|أفانتي|1990-; Sonata|سوناتا; Azera|أزيرا|2005-; Grandeur|جرانديور; Centennial|سنتينيال|1999-2016; Genesis|جينيسيس|2008-2017; Genesis Coupe|جينيسيس كوبيه|2008-2016; Veloster|فيلوستر|2011-2022; Excel|إكسل|-2000; Scoupe / Tiburon|تيبورون (كوبيه)|1990-2009; Atos|أتوس|1997-2014; Getz|جيتز|2002-2011; i10|آي 10|2007-; Grand i10|جراند آي 10|2013-; i20|آي 20|2008-; i30|آي 30|2007-; i40|آي 40|2011-2020; Ioniq|أيونيك|2016-2022; Ioniq 5|أيونيك 5|2021-; Ioniq 6|أيونيك 6|2022-; Ioniq 9|أيونيك 9|2024-;
Venue|فينيو|2019-; Creta|كريتا|2014-; Kona|كونا|2017-; Bayon|بايون|2021-; Tucson|توسان|2004-; Santa Fe|سنتافي|2000-; Santa Cruz|سانتا كروز|2021-; Palisade|باليسيد|2018-; Veracruz|فيراكروز|2006-2015; Terracan|تيراكان|2001-2007; Galloper|جالوبر|1991-2003; Trajet|تراجيت|1999-2008; Matrix|ماتركس|2001-2010; H-1|إتش 1|1997-2021; Staria|ستاريا|2021-; Stargazer|ستارجيزر|2022-; Custin|كاستن|2021-; H-100 Pickup|إتش 100 (بورتر); County|كاونتي|1998-` },
  { slug: "kia", en: "Kia", ar: "كيا", country: "kr", models: `
Picanto|بيكانتو|2004-; Pegas|بيجاس|2017-; Rio|ريو|1999-; Pride|برايد; Sephia|سيفيا|1992-2003; Spectra|سبكترا|1999-2009; Cerato|سيراتو|2003-; Forte|فورتي|2008-; K3|كي 3|2012-; K4|كي 4|2024-; K5|كي 5|2010-; Optima|أوبتيما|2000-2021; Magentis|ماجنتس|2000-2010; Cadenza|كادينزا|2009-2021; K8|كي 8|2021-; K9 / Quoris / K900|كي 900 (كوريس)|2012-; Opirus|أوبيروس|2003-2012; Stinger|ستنجر|2017-2023; Clarus|كلاروس|1995-2001; Shuma|شوما|1997-2004;
Soul|سول|2008-; Sonet|سونيت|2020-; Seltos|سيلتوس|2019-; Stonic|ستونيك|2017-; Niro|نيرو|2016-; Sportage|سبورتاج|1993-; Sorento|سورينتو|2002-; Mohave|موهافي|2007-; Telluride|تيلورايد|2019-; Retona|ريتونا|1997-2003; Carens|كارينز|1999-; Carnival|كرنفال|1998-; Syros|سيروس|2025-; EV3|إي في 3|2024-; EV5|إي في 5|2023-; EV6|إي في 6|2021-; EV9|إي في 9|2023-; Tasman|تاسمان|2025-; K2700 / Bongo|بونجو (K2700); Besta / Pregio|بريجيو|-2006` },
  { slug: "genesis", en: "Genesis", ar: "جينيسيس", country: "kr", models: `
G70|جي 70|2017-; G80|جي 80|2016-; G90|جي 90|2015-; GV60|جي في 60|2021-; GV70|جي في 70|2020-; GV80|جي في 80|2020-` },
  { slug: "daewoo", en: "Daewoo", ar: "دايو", country: "kr", models: `
Lanos|لانوس|1997-2010; Nubira|نوبيرا|1997-2009; Leganza|ليجانزا|1997-2003; Matiz|ماتيز|1998-2011; Espero|إسبيرو|1990-1999; Cielo / Nexia|سيلو (نيكسيا)|1994-2016; Racer / LeMans|ريسر|-1997; Magnus|ماجنوس|2000-2006; Prince|برنس|1991-1999` },
  { slug: "ssangyong", en: "SsangYong (KGM)", ar: "سانج يونج", country: "kr", also: ["ssangyong", "kgm", "سانغ يونغ", "سانجيونج"], models: `
Musso|موسو|1993-; Korando|كوراندو; Rexton|ريكستون|2001-; Kyron|كايرون|2005-2015; Actyon|أكتيون|2005-; Tivoli|تيفولي|2015-; Torres|توريس|2022-; Chairman|تشيرمان|1997-2018; Rodius / Stavic|روديوس|2004-2019; Istana|إستانا|1995-2004` },

  // ---------------- Europe ----------------
  { slug: "mercedes-benz", en: "Mercedes-Benz", ar: "مرسيدس", country: "eu", also: ["مرسيدس بنز", "mercedes", "benz", "بنز"], models: `
A-Class|الفئة A|1997-; B-Class|الفئة B|2005-; C-Class|الفئة C|1993-; 190|190|-1993; E-Class|الفئة E; S-Class|الفئة S; Maybach|مايباخ|2002-; CLA|سي إل إيه|2013-; CLS|سي إل إس|2004-2023; CLK|سي إل كيه|1997-2010; CLE|سي إل إي|2023-; CL|سي إل|1992-2014; SL|إس إل; SLK / SLC|إس إل كيه|1996-2020; SLS AMG|إس إل إس|2010-2015; AMG GT|إيه إم جي جي تي|2014-; SLR McLaren|إس إل آر|2003-2010;
GLA|جي إل إيه|2013-; GLB|جي إل بي|2019-; GLK|جي إل كيه|2008-2015; GLC|جي إل سي|2015-; ML-Class|الفئة ML|1997-2015; GLE|جي إل إي|2015-; GL-Class|الفئة GL|2006-2016; GLS|جي إل إس|2015-; G-Class|الفئة G (جي كلاس); R-Class|الفئة R|2005-2017; X-Class|الفئة X|2017-2020; EQA / EQB|إي كيو إيه وإي كيو بي|2021-; EQC|إي كيو سي|2019-2023; EQE|إي كيو إي|2022-; EQS|إي كيو إس|2021-; V-Class|الفئة V|1996-; Vito / Viano|فيتو (فيانو)|1996-; Sprinter|سبرنتر|1995-` },
  { slug: "bmw", en: "BMW", ar: "بي إم دبليو", country: "eu", also: ["بي ام دبليو", "بي ام", "بمو"], models: `
1 Series|الفئة الأولى|2004-; 2 Series|الفئة الثانية|2014-; 3 Series|الفئة الثالثة; 4 Series|الفئة الرابعة|2013-; 5 Series|الفئة الخامسة; 6 Series|الفئة السادسة; 7 Series|الفئة السابعة; 8 Series|الفئة الثامنة; M2|إم 2|2015-; M3|إم 3; M4|إم 4|2014-; M5|إم 5; M8|إم 8|2019-;
X1|إكس 1|2009-; X2|إكس 2|2017-; X3|إكس 3|2003-; X4|إكس 4|2014-; X5|إكس 5|1999-; X6|إكس 6|2008-; X7|إكس 7|2018-; XM|إكس إم|2022-; Z3|زد 3|1995-2002; Z4|زد 4|2002-; i3|آي 3|2013-; i4|آي 4|2021-; i5|آي 5|2023-; i7|آي 7|2022-; i8|آي 8|2014-2020; iX|آي إكس|2021-; iX1|آي إكس 1|2022-; iX3|آي إكس 3|2020-` },
  { slug: "mini", en: "MINI", ar: "ميني", country: "eu", also: ["ميني كوبر"], models: `
Cooper|كوبر|2001-; Clubman|كلوبمان|2007-2024; Countryman|كونتري مان|2010-; Paceman|بيسمان|2012-2016; Aceman|إيسمان|2024-` },
  { slug: "audi", en: "Audi", ar: "أودي", country: "eu", also: ["اودي"], models: `
80 / 90|80 و90|-1996; 100|100|-1994; A1|إيه 1|2010-; A3|إيه 3|1996-; A4|إيه 4|1994-; A5|إيه 5|2007-; A6|إيه 6|1994-; A7|إيه 7|2010-; A8|إيه 8|1994-; Q2|كيو 2|2016-; Q3|كيو 3|2011-; Q4 e-tron|كيو 4 إي ترون|2021-; Q5|كيو 5|2008-; Q6 e-tron|كيو 6 إي ترون|2024-; Q7|كيو 7|2005-; Q8|كيو 8|2018-; e-tron|إي ترون|2018-; e-tron GT|إي ترون جي تي|2021-; TT|تي تي|1998-2023; R8|آر 8|2006-2024` },
  { slug: "volkswagen", en: "Volkswagen", ar: "فولكس واجن", country: "eu", also: ["فولكس", "فولكسفاجن", "vw"], models: `
Golf|جولف; Polo|بولو; Jetta|جيتا; Bora|بورا|1998-2010; Passat|باسات; CC / Passat CC|سي سي|2008-2017; Arteon|أرتيون|2017-; Phaeton|فايتون|2002-2016; Beetle|بيتل; Scirocco|شيروكو; Eos|إيوس|2006-2015; Tiguan|تيجوان|2007-; T-Roc|تي روك|2017-; T-Cross|تي كروس|2018-; Teramont / Atlas|تيرامونت|2017-; Tayron|تايرون|2018-; Touareg|طوارق|2002-; Touran|توران|2003-; Sharan|شاران|1995-2022; Amarok|أماروك|2010-; Caddy|كادي; Transporter / Caravelle / Multivan|ترانسبورتر (كارافيل); Crafter|كرافتر|2006-; ID.4|آي دي 4|2020-; ID.6|آي دي 6|2021-` },
  { slug: "porsche", en: "Porsche", ar: "بورش", country: "eu", also: ["بورشه"], models: `
911|911; Boxster|بوكستر|1996-; Cayman|كايمن|2005-; Panamera|باناميرا|2009-; Cayenne|كايين|2002-; Macan|ماكان|2014-; Taycan|تايكان|2019-; 928|928|-1995; 944 / 968|944 و968|-1995; Carrera GT|كاريرا جي تي|2003-2007; 918 Spyder|918 سبايدر|2013-2015` },
  { slug: "land-rover", en: "Land Rover", ar: "لاند روفر", country: "eu", also: ["رنج روفر", "رينج روفر", "range rover", "لاندروفر"], models: `
Range Rover|رنج روفر; Range Rover Sport|رنج روفر سبورت|2005-; Range Rover Velar|رنج روفر فيلار|2017-; Range Rover Evoque|رنج روفر إيفوك|2011-; Discovery|ديسكفري; LR2|إل آر 2|2006-2015; LR3|إل آر 3|2004-2009; LR4|إل آر 4|2009-2017; Discovery Sport|ديسكفري سبورت|2014-; Freelander|فريلاندر|1997-2015; Defender|ديفندر` },
  { slug: "jaguar", en: "Jaguar", ar: "جاكوار", country: "eu", also: ["جاجوار"], models: `
XJ|إكس جي|-2019; XF|إكس إف|2007-; XE|إكس إي|2015-; S-Type|إس تايب|1998-2008; X-Type|إكس تايب|2001-2010; XJS|إكس جي إس|-1996; XK|إكس كيه|1996-2015; F-Type|إف تايب|2013-2024; E-Pace|E-Pace|2017-; F-Pace|إف بيس|2016-; I-Pace|I-Pace|2018-` },
  { slug: "volvo", en: "Volvo", ar: "فولفو", country: "eu", models: `
240 / 740 / 940|240 و740 و940|-1998; 850|850|1991-1997; 960 / S90|إس 90 (960)|1990-; S40|إس 40|1995-2012; S60|إس 60|2000-; S70 / V70|إس 70 وفي 70|1996-2016; S80|إس 80|1998-2016; C30|سي 30|2006-2013; C70|سي 70|1996-2013; V40|في 40|1995-2019; V60|في 60|2010-; V90|في 90|1996-; EX30|إي إكس 30|2023-; EX90|إي إكس 90|2024-; XC40|إكس سي 40|2017-; XC60|إكس سي 60|2008-; XC70|إكس سي 70|1997-2016; XC90|إكس سي 90|2002-` },
  { slug: "peugeot", en: "Peugeot", ar: "بيجو", country: "eu", models: `
205|205|-1998; 206|206|1998-2012; 207|207|2006-2015; 208|208|2012-; 301|301|2012-; 306|306|1993-2002; 307|307|2001-2008; 308|308|2007-; 405|405|-1997; 406|406|1995-2004; 407|407|2004-2011; 408|408|2010-; 504 / 505|504 و505|-2005; 508|508|2010-; 605 / 607|605 و607|-2010; 2008|2008|2013-; 3008|3008|2008-; 4008|4008|2012-; 5008|5008|2009-; RCZ|آر سي زد|2010-2015; Landtrek|لاندتريك|2020-; Partner|بارتنر|1996-; Expert / Traveller|إكسبرت (ترافيلر)|1995-; Boxer|بوكسر|1994-` },
  { slug: "renault", en: "Renault", ar: "رينو", country: "eu", models: `
19|19|-2000; 21|21|-1995; Clio|كليو|1990-; Symbol|سيمبول|1999-; Logan|لوجان|2004-; Sandero|سانديرو|2007-; Megane|ميجان|1995-; Fluence|فلوانس|2009-2017; Laguna|لاجونا|1994-2015; Safrane|سافران|1992-; Talisman|تاليسمان|2015-2022; Latitude|لاتيتيود|2010-2015; Captur|كابتشر|2013-; Duster|داستر|2010-; Kadjar|كادجار|2015-2022; Koleos|كوليوس|2008-; Scenic|سينيك|1996-; Kangoo|كانجو|1997-; Dokker|دوكر|2012-2021; Trafic|ترافيك; Master|ماستر; Express|إكسبرس; Zoe|زوي|2012-2024` },
  { slug: "citroen", en: "Citroën", ar: "ستروين", country: "eu", also: ["citroen", "سيتروين"], models: `
C2|سي 2|2003-2009; C3|سي 3|2002-; C3 Aircross|سي 3 إيركروس|2017-; C4|سي 4|2004-; C4 Cactus|سي 4 كاكتوس|2014-2020; C4 Picasso|سي 4 بيكاسو|2006-2022; C5|سي 5|2000-2017; C5 Aircross|سي 5 إيركروس|2017-; C5 X|سي 5 إكس|2021-; C6|سي 6|2005-; C-Elysee|سي إليزيه|2012-; Xsara|زارا|1997-2010; Xantia|زانتيا|1992-2002; ZX|زد إكس|1991-1998; Saxo|ساكسو|1996-2004; Berlingo|بيرلنجو|1996-; Jumpy|جامبي|1994-; DS3|دي إس 3|2009-2019; DS4|دي إس 4|2010-2018; DS5|دي إس 5|2011-2018` },
  { slug: "opel", en: "Opel", ar: "أوبل", country: "eu", also: ["اوبل"], models: `
Astra|أسترا|1991-; Corsa|كورسا; Vectra|فيكترا|-2008; Omega|أوميجا|-2004; Calibra|كاليبرا|-1997; Insignia|إنسيجنيا|2008-2022; Zafira|زافيرا|1999-; Meriva|ميريفا|2003-2017; Mokka|موكا|2012-; Crossland|كروس لاند|2017-; Grandland|جراند لاند|2017-; Antara|أنتارا|2006-2015; Frontera|فرونتيرا|1991-; Cascada|كاسكادا|2013-2019; Combo|كومبو|1993-` },
  { slug: "fiat", en: "Fiat", ar: "فيات", country: "eu", models: `
500|500|2007-; 500X|500 إكس|2014-; 500L|500 إل|2012-2022; Punto|بونتو|1993-2018; Grande Punto / Linea|لينيا|2005-2018; Tipo|تيبو; Tempra|تيمبرا|1990-1999; Uno|أونو; Palio / Siena|سيينا (باليو)|1996-2018; Albea|ألبيا|2002-2012; Bravo / Brava|برافو|1995-2014; Marea|ماريا|1996-2007; Stilo|ستيلو|2001-2010; Panda|باندا; Doblo|دوبلو|2000-; Fiorino|فيورينو; Ducato|دوكاتو; 124 Spider|124 سبايدر|2016-2020` },
  { slug: "alfa-romeo", en: "Alfa Romeo", ar: "ألفا روميو", country: "eu", models: `
Giulia|جوليا|2015-; Stelvio|ستيلفيو|2016-; Tonale|تونالي|2022-; Giulietta|جوليتا|2010-2020; MiTo|ميتو|2008-2018; 4C|4 سي|2013-2020; 147|147|2000-2010; 156|156|1997-2007; 159|159|2005-2011; 166|166|1998-2007; 155|155|1992-1998; 164|164|-1998; Brera / Spider|بريرا (سبايدر)|1995-2011; GT / GTV|جي تي|1995-2010` },
  { slug: "maserati", en: "Maserati", ar: "مازيراتي", country: "eu", also: ["مازراتي"], models: `
Ghibli|جيبلي; Quattroporte|كواتروبورتي; GranTurismo|جران توريزمو|2007-; GranCabrio|جران كابريو|2010-; Levante|ليفانتي|2016-2024; Grecale|جريكالي|2022-; MC20|إم سي 20|2020-; Coupe / Spyder / 3200 GT|كوبيه (3200 جي تي)|1998-2007` },
  { slug: "ferrari", en: "Ferrari", ar: "فيراري", country: "eu", models: `
348 / F355|348 وإف 355|-1999; 360|360|1999-2005; F430|إف 430|2004-2009; 458|458|2009-2015; 488|488|2015-2020; F8|إف 8|2019-2023; 296|296|2021-; SF90|إس إف 90|2019-; Roma|روما|2020-; Amalfi|أمالفي|2025-; California / Portofino|كاليفورنيا (بورتوفينو)|2008-2023; 456 / 612|456 و612|1992-2011; 550 / 575|550 و575|1996-2006; 599|599|2006-2012; F12 / 812|إف 12 و812|2012-2024; 12Cilindri|12 سيليندري|2024-; FF / GTC4Lusso|إف إف|2011-2020; Purosangue|بوروسانجوي|2022-` },
  { slug: "lamborghini", en: "Lamborghini", ar: "لامبورجيني", country: "eu", also: ["لامبرغيني", "لمبرجيني"], models: `
Diablo|ديابلو|1990-2001; Murcielago|مورسيلاجو|2001-2010; Gallardo|جالاردو|2003-2014; Aventador|أفينتادور|2011-2022; Huracan|هوراكان|2014-2024; Urus|أوروس|2017-; Revuelto|ريفويلتو|2023-; Temerario|تيميراريو|2024-` },
  { slug: "bentley", en: "Bentley", ar: "بنتلي", country: "eu", models: `
Continental GT|كونتيننتال جي تي|2003-; Continental (classic)|كونتيننتال (قديم)|-2003; Flying Spur|فلاينج سبير|2005-; Bentayga|بنتايجا|2015-; Mulsanne|مولسان|-2020; Arnage|أرناج|1998-2009; Azure / Brooklands|أزور|1992-2011; Turbo R|توربو آر|-1999` },
  { slug: "rolls-royce", en: "Rolls-Royce", ar: "رولز رويس", country: "eu", also: ["رولز"], models: `
Phantom|فانتوم; Ghost|جوست|2009-; Wraith|رايث|2013-2023; Dawn|داون|2015-2023; Cullinan|كولينان|2018-; Spectre|سبكتر|2023-; Silver Seraph|سيلفر سيراف|1998-2002; Silver Spirit / Spur|سيلفر سبير|-2000` },
  { slug: "aston-martin", en: "Aston Martin", ar: "أستون مارتن", country: "eu", models: `
Vantage|فانتاج; DB7|دي بي 7|1994-2004; DB9|دي بي 9|2004-2016; DB11|دي بي 11|2016-2023; DB12|دي بي 12|2023-; DBS|دي بي إس|2007-2024; Vanquish|فانكويش|2001-; Rapide|رابيد|2010-2020; DBX|دي بي إكس|2020-; Virage|فيراج|-2012` },
  { slug: "mclaren", en: "McLaren", ar: "ماكلارين", country: "eu", models: `
MP4-12C / 650S|12 سي (650 إس)|2011-2017; 540C / 570S / 600LT|570 إس|2015-2021; 675LT|675 إل تي|2015-2017; 720S / 765LT|720 إس|2017-2023; 750S|750 إس|2023-; GT / GTS|جي تي|2019-; Artura|أرتورا|2021-; P1|بي 1|2013-2015; Senna|سينا|2018-2020` },
  { slug: "skoda", en: "Škoda", ar: "سكودا", country: "eu", also: ["skoda"], models: `
Octavia|أوكتافيا|1996-; Superb|سوبيرب|2001-; Fabia|فابيا|1999-; Rapid|رابيد|2011-; Scala|سكالا|2019-; Felicia|فيليسيا|1994-2001; Favorit|فافوريت|-1995; Kamiq|كاميك|2018-; Karoq|كاروك|2017-; Kodiaq|كودياك|2016-; Kushaq|كوشاك|2021-; Slavia|سلافيا|2021-; Yeti|يتي|2009-2017; Roomster|رومستر|2006-2015; Enyaq|إنياك|2020-` },
  { slug: "seat", en: "SEAT / Cupra", ar: "سيات", country: "eu", also: ["seat", "cupra", "كوبرا"], models: `
Ibiza|إبيزا; Leon|ليون|1999-; Toledo|توليدو|1991-2019; Cordoba|قرطبة|1993-2009; Altea|ألتيا|2004-2015; Exeo|إكسيو|2008-2013; Arona|أرونا|2017-; Ateca|أتيكا|2016-; Tarraco|تاراكو|2018-2024; Alhambra|الحمراء|1996-2020; Formentor|فورمنتور|2020-` },
  { slug: "saab", en: "Saab", ar: "ساب", country: "eu", models: `
900|900|-1998; 9000|9000|-1998; 9-3|9-3|1998-2014; 9-5|9-5|1997-2012; 9-7X|9-7 إكس|2004-2009` },
  { slug: "smart", en: "smart", ar: "سمارت", country: "eu", models: `
Fortwo|فورتو|1998-2024; Forfour|فورفور|2004-2021; Roadster|رودستر|2003-2006; #1|سمارت 1|2022-; #3|سمارت 3|2023-` },
];
