#import "../config/todo.typ": todo

#heading(numbering: none, "Išvados ir rezultatai")

#heading(numbering: none, "Rezultatai", level: 2)

// #todo[
//   *Rewrite the results*: what was done and found, not what was programmed. They need not match the tasks one to one. Material for about 5 items:
//   - Model: 2D reaction--diffusion model of the full three-reaction scheme with YAM and YAP, which the earlier models leave out.
//   - Numerical solution (ADI) checked: total mass stays constant over $10^5$ steps, the simplified model reproduces the known behaviour. The C++ solver, the architecture and the Python bindings (items 3--5) fit in one clause here.
//   - Three ways to build larger initial conditions (ideal, random particles, Perlin noise); reaction duration studied with $10^3$ runs per size for the two random ones.
//   - Parameter search: 7 initial conditions, 1500 trials each, about 727 CPU hours; one parameter set for each.
//   - Agreement with the experiment: within 2.6 p.p. (2.5 in the last item below is from the old search); the error floor of the 5:3 mixture explains most of it.
// ]

Šiame darbe buvo įgyvendinti šie uždaviniai:

+ Sukonstruotas matematinis YAG sintezės modelis, į kurį įeina ir YAP bei YAM tarpinių produktų modeliavimas.

+ Remiantis matematiniu modeliu, sudarytas skaitinis modelis pagal ADI schemą.

+ Sudaryta modulinė kompiuterinio modelio architektūra, leidžianti pasirinkti laiko žingsnio, sprendinio saugojimo, reakcijos stabdymo ir kitus komponentus.

+ Naudojant C++ kalbą įgyvendintas kompiuterinis YAG sintezės modelis.

+ Sukurtos kompiuterinio modelio sąsajos Python kalbai.

+ Verifikuoti skaitinio modelio rezultatai. Vienas svarbiausių verifikavimo rezultatų -- YAG sintezės modelis tenkina masės tvermės dėsnį. Taip pat, naudojantis architektūroje numatyta galimybe keisti naudojamą stoichiometrinę matricą, atkartoti paprastesnio cheminio modelio rezultatai.

+ Sudarytos padidintų pradinių sąlygų konstrukcijos: ideali, atsitiktinai išsidėsčiusių idealių dalelių ir Perlino triukšmu grįsta pradinė sąlyga. Ištirtas šių konstrukcijų elgesys modeliuojant įvairaus dydžio erdves.

+ Naudojant VU MIF HPC infrastruktūrą buvo rasti modelio parametrų rinkiniai skirtingiems padidintų pradinių sąlygų konstrukcijų egzemplioriams, su kuriais modelio apskaičiuotos masės dalys atitinka eksperimentinius duomenis (skiriasi iki 2.5 procentinio punkto).

#heading(numbering: none, "Išvados", level: 2)

// + Kai modeliuojame atsitiktinai išdėstytų idealių dalelių konstrukciją, mažos modeliuojamos erdvės pasirinkimas lemia nedidelį skirtingų (pagal reakcijos trukmę) pradinių sąlygų skaičių, dėl kurio reakcijos trukmės pasiskirstymas įgauna kelias viršūnes. Ši problema dingsta didinant modeliuojamos erdvės dydį. Taip pat 

+ Atsitiktinai išsidėsčiusių idealių dalelių pradinės sąlygos gali būti ypač nepalankios -- reakcijos trukmė gali būti stipriai padidėjusi. Šie atvejai yra reti, tačiau gali iškreipti vidurkį, todėl atliekant analizę verta žiūrėti į medianą.

+ Didinant modeliuojamos erdvės dydį reakcijos trukmės mediana nusistovi -- tai galioja visoms pradinių sąlygų konstrukcijoms. Tai rodo, kad galima modeliuoti mažas fizines erdves norint gauti gero tikslumo rezultatus, susijusius su reakcijos trukme. Bandymų, kuriuos reikėtų atlikti su kiekviena iš nagrinėtų pradinių sąlygų, skaičius išlieka skirtingas.

// - Perlino triukšmu grįstos pradinės sąlygos modeliavimas atskleidė keletą naudingų savybių -- ši pradinė sąlyga yra paranki modeliuojant didesnes erdves, kai viena iš dažniausiai kylančių praktinių problemų yra sprendimo greitis.

+ Didėjant modeliuojamai erdvei, Perlino triukšmu grįstos pradinės sąlygos reakcijos trukmės tarpkvartilinis intervalas greitai traukiasi (kai $n=16$, Perlino sąlygos -- 2 s, o atsitiktinai išdėstytų idealių dalelių -- #box[$approx 95$ s]), todėl statistiškai patikimiems rezultatams gauti pakanka mažiau bandymų nei su pradinėmis sąlygomis, kurios šia savybe nepasižymi. Verta paminėti, kad atsitiktinai išdėstytų dalelių atveju intervalas irgi traukiasi, tačiau daug lėčiau.

+ Didėjant modeliuojamai erdvei, Perlino triukšmu grįstos pradinės sąlygos reakcijos trukmės mediana, artėdama prie ribinės reikšmės, nežymiai sumažėja. Tai padeda sumažinti greitį, kuriuo auga skaičiavimų trukmė modeliuojant vis didesnes erdves.

// Modeliuojant pradines sąlygas, kurių reakcijos trukmės mediana auga (pavyzdžiui, atsitiktinis idealių dalelių išdėstymas) sprendimo trukmė ilgėja.

+ Sukurtas modelis ir rasti parametrų rinkiniai atkartoja eksperimento ($1400 degree$C temperatūroje) metu pastebimą medžiagų masės dalių pasiskirstymą, tačiau skirtumai išlieka pastebimi: kainos funkcijos reikšmės svyruoja nuo 1.48 iki 2.00, o modelio apskaičiuotos medžiagų masės dalys nuo tikrųjų reikšmių gali skirtis iki 2.6 procentinio punkto (absoliuti paklaida).

+ Nepriklausomai nuo pradinės sąlygos, rasti parametrų rinkiniai atkartoja eksperimentinius rezultatus panašiu tikslumu ($cal(L)$ reikšmės svyruoja nuo $1.48$ iki $2.00$). Tai rodo, kad pradinės sąlygos konstrukcija ir jos struktūra neturi didelio poveikio gebėjimui pasiekti panašų masės dalių skirtumą, todėl gali būti pasirinkta remiantis kitais kriterijais.

// + Nepriklausomai nuo pradinės sąlygos, rasti reakcijos greičio koeficientai turi panašias reikšmes, kurios ir tarp skirtingų to paties tipo pradinės sąlygos egzempliorių beveik visais atvejais skiriasi nežymiai. Tai rodo, kad eksperimentiniai duomenys, nors ir mažos apimties, suteikia pakankamai informacijos reakcijos greičiui nustatyti.

+ Turimų eksperimentinių duomenų neužtenka tikrajam parametrų rinkiniui vienareikšmiškai nustatyti -- duomenys nesuteikia daug informacijos apie difuzijos apribojimus, todėl parametrų rinkiniai turi laisvės laipsnių. Reakcijos bei difuzijos koeficientai gali būti balansuojami norint pasiekti masės dalių pasiskirstymą, panašų į tą, kurį gauname su kitais parametrų rinkiniais. Tai demonstruoja parametrų rinkinys, rastas atsitiktinai išsidėsčiusių idealių dalelių $Q_1$ egzemplioriui. Prie šios išvados prisideda ir faktas, kad difuzijos konstantos labai stipriai svyruoja (nuo $-8$ iki $0$ eilės), o tai byloja apie suvaržymų trūkumą. Visa tai rodo, kad parametrų rinkiniams vienareikšmiškai nustatyti reikia papildomų, kitokio tipo duomenų.

// Save just in case but I don't love how it reads when it's included, requires a pretty big leap of thinking when it's not written about in detail in some earlier chapter.
// (5 duomenų taškai, tačiau tik 3 laisvės laipsniai dėl sumos bei pradinių medžiagų koncentracijos sąntykio reikalavimų ir 8 ieškomi nepriklausomi parametrai)

// + To negalima pasakyti apie difuzijos koeficientus: nustatytos tos pačios medžiagos difuzijos konstantos gali skirtis keliomis eilėmis, todėl tikslesniam jų nustatymui reikia kitokio pobūdžio duomenų.

// #todo[
//   *Conclusions are now in the order of the thesis* (chapter @larger-spaces[], then @parameter-search[]), wording unchanged. *Fewer conclusions*, 8 #sym.arrow 5:
//   // - 1: shorten to "use the median, not the mean" or move the multi-peak detail to the chapter; it is an observation about $n = 4$.
//   - 2 + 3: the median duration settles as the space grows, so small spaces are enough (Perlin: it even falls slightly).
//   - 4: Perlin needs fewer runs (interquartile range 2 s against about 95 s at $n = 16$).
//   - 5 + 6: every initial condition fits within 2.6 p.p. (was 2.5), $cal(L)$ 1.48--2.00 (was 1.22--2.44), so the construction hardly matters. Can add: the rest is mostly the 5:3 mixture, the limit is $cal(L) = 1.41$.
//   - 7 + 8: the reaction coefficients agree in 6 of 7 instances ($k_1$ within 1.1, $k_2$ 1.3, $k_3$ 1.4 times). In random squares $Q_1$ $k_1$ is about 90 times larger with an equally good fit, so conclusion 7 needs that exception. *Say plainly that the diffusion coefficients could not be determined from this data*: they differ by up to 7 orders of magnitude at the same accuracy. Needed: several time points or spatial measurements.
//   - The numbers in conclusions 5 and 6 and in both summaries are still from the old search.
// ]
