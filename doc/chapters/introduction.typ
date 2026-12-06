#heading(numbering: none)[Įvadas]

Itrio aliuminio granatas (YAG) yra sintetinis kristalas, kuris pasižymi pageidaujamomis optinėmis savybėmis. Ši medžiaga naudojama įvairiose srityse, pavyzdžiui, aukštos energijos šviesolaidžiuose @pang2024recent ir aukštos energijos lazeriuose @fujioka2021aln. Konkrečiai sričiai pritaikyti YAG kristalai būna legiruoti su retųjų žemių metalų jonais, kurie suteikia kristalui papildomų savybių. Minėtuose šviesolaidžiuose naudojamas YAG būna legiruotas su erbio arba iterbio jonais, o lazerių aktyviosioms terpėms gaminti dažniausiai naudojamas YAG kristalas legiruotas su neodimiu arba ceriu.

YAG kristalai turi daugybę taikymų, todėl šios medžiagos sintezės būdai yra plačiai tiriami. Keletas iš žinomų sintezės būdų yra nusodinimas (_angl. #box[co-precipitation]_) @wang2000synthesis, beslėgis sukepinimas (_angl. pressureless sintering_) @ikesue2022synthesis, zolio-gelio metodas (_angl. #box[sol-gel]_) @singlard2018sol, tačiau šiame tyrime bus nagrinėjama kietafazė (_angl. #box[solid-state]_) sintezės reakcija, kuri išsiskiria paprastu praktiniu įgyvendinimu -- itrio ir aliuminio oksidų mišinys yra kaitinamas aukštoje temperatūroje, kurioje pradeda formuotis YAG kristalai.

Atlikti šią reakciją laboratorijoje reikia daug laiko ir energijos, tačiau kompiuterinis šios reakcijos modelis gali padėti greitai ir pigiai nustatyti optimalų reakcijos vykdymo laiką, temperatūrą ir pamatyti mikroskopinius procesus, kurių tiesiogiai matyti negalime dėl fizinių sąlygų, reikalingų reakcijai vykdyti.

Šios reakcijos modelį sudaro fizikiniai parametrai, nusakantys medžiagų difuzijos bei reagavimo greičius. Šių parametrų pasirinkimas lemia modelio rezultatų atitikimą su eksperimento rezultatais. Šiam tikslui pasiekti bus naudojami eksperimentiniu būdu gauti reakcijos duomenys, kuriuos paruošė Vilniaus universiteto Chemijos fakulteto mokslininkai.

Šio *darbo tikslas* -- sudaryti dviejų dimensijų kompiuterinį kietafazės YAG sintezės reakcijos modelį ir nustatyti jo fizinius parametrus naudojantis eksperimentiniais duomenimis.

Šiam tikslui pasiekti buvo iškelti šie uždaviniai:

- Sukonstruoti matematinį ir skaitinį modelius remiantis pilnomis YAG sintezės cheminėmis reakcijomis

- Įgyvendinti skaitinį YAG sintezės modelį naudojant C++ kalbą (kompiuterinis modelis)

- Sukurti kompiuterinio modelio sąsajas (_angl. bindings_) Python kalbai

- Užtikrinti, kad įgyvendintas skaitinis YAG sintezės modelis tenkina masės tvermės dėsnį

- Pasiūlyti padidintų pradinių sąlygų konstrukcijas

- Naudojantis VU MIF HPC infrastruktūra ir sukurta programine įranga, identifikuoti modelio parametrų rinkinius skirtingoms pradinėms sąlygoms, užtikrinantį gerą modelio rezultatų atitiktį eksperimentiniams duomenims praktiniam taikymui priimtinos paklaidos ribose.

Numatyta darbo struktūra: literatūros apžvalga susijusi su YAG sintezės modeliavimu, išplėsto matematinio YAG sintezės modelo konstravimas, kompiuterinio modelio dizainas ir architektūra, paprastų sprendiklio rezultatų verifikavimas ir analizė, didesnių pradinių sąlygų konstravimo metodai ir susijusių rezultatų analizė ir galiausiai parametrų paieška naudojant MIF HPC ir gautų rezultatų analizė.