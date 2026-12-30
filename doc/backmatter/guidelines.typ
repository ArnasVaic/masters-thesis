#import "../config/todo.typ": todo

#heading(numbering: none, "Gairės")

Gauti parametrų rinkiniai skirtingoms pradinių sąlygų konstrukcijoms lemia gerą modelio rezultatų atitiktį eksperimento duomenims, tačiau didelis difuzijos konstantų svyravimas rodo, kad papildomi eksperimentiniai duomenys, kurie apriboja difuziją (pavyzdžiui, medžiagų masės dalys keliais laiko momentais), yra reikalingi norint vienareikšmiškai nustatyti visus fizikinius parametrus. Tai yra viena iš krypčių, kuri padėtų dabartinius rezultatus pritaikyti praktikoje.

Turimi eksperimentiniai duomenys apima tik tris skirtingas temperatūras, o #box[$1400 degree$C] ir #box[$1600 degree$C] temperatūrose po 6 valandų gauti rezultatai beveik nesiskiria. Detalesni duomenys apie masės dalių pasiskirstymus skirtingose temperatūrose galėtų padėti patikrinti, ar modelio reakcijos ir difuzijos koeficientų priklausomybei nuo temperatūros galioja Arenijaus dėsnis @mackeviciusCloserLookComputer2012. Šios savybės patikrinimas padėtų pagrįsti modelio rezultatų fizinę interpretaciją.

Yra žinoma, kad tarpiniai produktai bei pats YAG yra kristalinės medžiagos, pro kurias reagentų difuzija vyksta daug lėčiau, tačiau šiame tyrime nagrinėjamas modelis į tai neatsižvelgia. Nėra žinoma, ar šis trūkumas modelio rezultatams yra esminis, ar daro tik vos pastebimą poveikį reakcijos eigai, o tai nustatyti būtų galima turint laiko eilučių duomenis apie reakciją, vykstančią tam tikroje temperatūroje. Tokie duomenys leistų bendrai įvertinti, ar modelis yra pakankamai sudėtingas ir ar atspindi tikrą reakciją ne tik jos pabaigoje, bet ir tarpiniais laiko momentais. Šio klausimo atsakymas padėtų nuspręsti, ar modelį galima naudoti reakcijos trukmei prognozuoti.

// Ateityje šis tyrimas galėtų būti plėtojamas įvairiomis kryptimis, viena iš jų -- tikslesnio matematinio modelio kūrimas. Yra žinoma, kad tarpiniai produktai bei pats YAG yra kristalinės medžiagos, pro kurias reagentų difuzija vyksta daug lėčiau, tačiau šiame tyrime nagrinėjamas modelis į tai neatsižvelgia. 

// Taip pat šiame ir susijusiuose tyrimuose nagrinėjama pradinė sąlyga yra stipriai idealizuota, todėl gali riboti modelio tikslumą. Ruošiant eksperimentą reagentų dalelės gali būti skirtingų dydžių ir būti išsidėsčiusios įvairiais būdais. Kai dalelės yra panašaus dydžio, susidaranti struktūra yra tokia pati kaip optimaliai išdėstytų sferų struktūra (_angl. optimal sphere packing_) @kupp2014particle, todėl patobulintas modelis, galėtų modeliuoti tokias pradines sąlygas. 

// Šiam tyrimui buvo patiekti duomenys apie medžiagų masės dalis tik viename laiko momente. Šis duomenų trūkumas lemia tai, kad tyrime sukonstruotas modelis yra pritaikytas prognozuoti tik galutinius reakcijos rezultatus, o modelio tikslumas tarpiniais laiko momentais tiesiog negali būti nustatytas.

// Tokie patobulinimai galėtų pagerinti modelio tikslumą ir potencialiai pagerinti modelio galimybę atitikti eksperimentinius duomenis. Tyrimas taip pat galėtų būti tęsiamas su didesniu eksperimentinių duomenų kiekiu, o tai leistų vienareikšmiškai nustatyti ar dabartinio modelio sudėtingumas yra pakankamas, norint modeliuoti YAG sintezės procesą.