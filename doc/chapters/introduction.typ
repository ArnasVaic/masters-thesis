#heading(numbering: none)[Įvadas]

Itrio aliuminio granatas (YAG) yra sintetinis kristalas, kuris pasižymi pageidaujamomis optinėmis savybėmis. Ši medžiaga naudojama įvairiose srityse, pavyzdžiui, didelės galios šviesolaidžiuose @pang2024recent ir didelės galios lazeriuose @fujioka2021aln. Konkrečiai sričiai pritaikyti YAG kristalai būna legiruoti retųjų žemių metalų jonais, kurie suteikia kristalui papildomų savybių. Minėtuose šviesolaidžiuose naudojamas YAG būna legiruotas erbio arba iterbio jonais, o lazerių aktyviosioms terpėms gaminti dažniausiai naudojamas YAG kristalas, legiruotas neodimiu arba ceriu.

YAG kristalai turi daugybę taikymų, todėl šios medžiagos sintezės būdai yra plačiai tiriami. Keletas iš žinomų sintezės būdų yra nusodinimas (angl. _#box[co-precipitation]_) @wang2000synthesis, beslėgis sukepinimas (angl. _pressureless sintering_) @ikesue2022synthesis, zolių-gelių metodas (angl. _#box[sol-gel]_) @singlard2018sol, tačiau šiame tyrime bus nagrinėjama kietafazė (angl. _#box[solid-state]_) sintezės reakcija, kuri išsiskiria paprastu praktiniu įgyvendinimu -- itrio ir aliuminio oksidų mišinys yra kaitinamas aukštoje temperatūroje, kurioje pradeda formuotis YAG kristalai.

Šiai reakcijai laboratorijoje atlikti reikia daug laiko ir energijos, tačiau kompiuterinis šios reakcijos modelis gali padėti greitai ir pigiai nustatyti optimalų reakcijos vykdymo laiką, temperatūrą ir pamatyti mikroskopinius procesus, kurių tiesiogiai matyti negalime dėl fizinių sąlygų, reikalingų reakcijai vykdyti.

Šios reakcijos modelį sudaro fizikiniai parametrai, nusakantys medžiagų difuzijos bei reagavimo greičius. Šių parametrų pasirinkimas lemia modelio rezultatų atitiktį eksperimento rezultatams. Šiam tikslui pasiekti bus naudojami eksperimentiniu būdu gauti reakcijos duomenys, kuriuos paruošė Vilniaus universiteto Chemijos ir geomokslų fakulteto mokslininkai.

Šio *darbo tikslas* -- sudaryti dviejų dimensijų kompiuterinį kietafazės YAG sintezės reakcijos modelį ir nustatyti jo fizikinius parametrus naudojantis eksperimentiniais duomenimis.

Šiam tikslui pasiekti buvo iškelti šie uždaviniai:

- Sukonstruoti matematinį YAG sintezės modelį remiantis pilnomis YAG sintezės cheminėmis reakcijomis

- Remiantis matematiniu modeliu, sudaryti skaitinį modelį

- Sudaryti modulinę kompiuterinio modelio architektūrą, kuri leistų efektyviai spręsti modeliavimo uždavinį įvairiose situacijose

- Įgyvendinti sudarytą kompiuterinį modelį naudojant C++ kalbą

- Sukurti kompiuterinio modelio sąsajas (angl. _bindings_) Python kalbai

- Verifikuoti skaitinio modelio rezultatus

- Pasiūlyti padidintų pradinių sąlygų konstrukcijas ir ištirti jų savybes

- Naudojantis VU MIF HPC infrastruktūra ir sukurta programine įranga, identifikuoti modelio parametrų rinkinius skirtingoms pradinėms sąlygoms, užtikrinančius gerą modelio rezultatų atitiktį eksperimentiniams duomenims

@literature[skyriuje] -- atlikta literatūros apžvalga, susijusi su YAG sintezės modeliavimu. @mathematical-model[skyriuje] -- nagrinėjamos YAG sintezės metu vykstančios cheminės reakcijos ir sukonstruojamas matematinis modelis. @numerical-solve[skyriuje] -- suformuluojamas skaitinis algoritmas, kuriuo bus sprendžiama ankstesniame skyriuje aprašyta dalinių diferencialinių lygčių sistema. @solver-architecture[skyriuje] -- apžvelgiamas sprendiklio dizainas ir architektūra. @verification-analysis[skyriuje] -- atliekamas nesudėtingų sprendiklio rezultatų verifikavimas ir analizė. @larger-spaces[skyriuje] -- sudaromi didesnių pradinių sąlygų konstravimo metodai ir atliekama susijusių rezultatų analizė. @parameter-search[skyriuje] -- aptariama parametrų paieška naudojant VU MIF HPC ir atliekama gautų rezultatų analizė.