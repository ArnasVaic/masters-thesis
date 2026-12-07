#import "../config/todo.typ": todo, todo-inline

= Modelio parametrų paieška <parameter-search>

== Eksperimentiniai duomenys

#let it-ox = $"Y"_2"O"_3$
#let al-ox = $"Al"_2"O"_3$
#let yap = $"YAlO"_3$
#let yam = $"Y"_4"Al"_2"O"_9$
#let yag = $"Y"_3"Al"_5"O"_12$

#figure(
  table(
    columns: 4,
    [Temperatūra], [1300 $degree$C], [1400 $degree$C], [1600 $degree$C],
    [Praėjęs laikas], [24 val.], [6 val.], [19 val.],
    [#al-ox masės dalis (%), $p_1$], [29.26], [29.48], [29.21],
    [#it-ox masės dalis (%), $p_2$], [18.27], [19.32], [19.37],
    [(YAM) masės  dalis (%), $p_3$], [15.10], [14.84], [15.08],
    [(YAP), masės dalis (%), $p_4$], [30.76], [24.30], [24.06],
    [(YAG) masės dalis (%), $p_5$], [6.61], [12.05], [12.27],
  ),
  caption: [
    Eksperimentiniai duomenys, kuriuos paruošė Vilniaus Universiteto Chemijos ir Geomokslų fakulteto mokslininkai atlikdami YAG sintezės reakciją laboratorijoje. Lentelėje pateiktos skirtingų medžiagų procentinės masės dalys $p_i$ praėjus tam tikram laikui nuo reakcijos pradžios, kai reakcija vykdoma prie įvairių temperatūrų.
  ],
) <experimental-data>

@experimental-data vaizduoja eksperimentinius duomenis, kuriais vadovaudamiesi bandysime rasti optimalius modelio parametrus, t. y. bandysime rasti tokius modelio parametrus, kurie minimizuoja vidutinės kvadratinės paklaidos (_angl. mean squared error_) kainos funkciją:

$
  cal(L)(bold(p), hat(bold(p))) = sum_(i=1)^5 (p_i-hat(p)_i)^2
$ <cost-function>

Čia $hat(bold(p))$ yra modelio prognozuojamos medžiagų masės dalys. Šiam tikslui pasiekti pasinaudosime VU MIF HPC infrastruktūra, kurios pagalba galėsime leisti daugelį skaičiavimo eksperimentų paraleliai, tokiu būdu sutrumpinant laiką, kurio reikia norint optimizuoti modelio parametrus. Modelių optimizavimui naudosime Optuna @akiba2019optuna -- tai atviro kodo hiperparametrų optimizavimo karkasas skirtas Python kalbai.

#let Dunit = $mu m^2 dot h^(-1)$
#let Kunit = $mu "m"^3 \/ ("mol h")$

// #figure(
//   table(
//     columns: 2,
//     [*Parameteras*], [*Reikšmė*],
//     [$D_1 (#al-ox)$], [ $1.0850 times 10^(-7) #Dunit$ ],
//     [$D_2$ (#it-ox)], [ $3.9213 times 10^(-7) #Dunit$ ],
//     [$D_3$ (YAM)], [ $2.9699 times 10^(-6) #Dunit$ ],
//     [$D_4$ (YAP)], [ $4.1412 times 10^(-8) #Dunit$],
//     [$D_5$ (YAG)], [ $3.1037 times 10^(-7) #Dunit$ ],
//     [$k_1$], [ $1.4166 times 10^13 #Kunit$ ],
//     [$k_2$], [ $6.2080 times 10^13 #Kunit$],
//     [$k_3$], [ $9.2367 times 10^12 #Kunit$],
//   ),
//   caption: [ Modelio parametrų optimizavimo rezultatai. Parametrų paieška vykdyta VU MIF HPC. Paieškai buvo naudota 16 paraleliai veikiančių darbininkų (_angl. worker_), kiekvienas kurių atliko $100$ bandymų. Parametrų paieška užtruko 13 min 35s. ],
// ) <optim-results>

// @optim-results vaizduoja rastą parametrų rinkinį, su kuriais kainos funkcija pasiekė mažiausią reikšmę -- 1.9634. Galime palyginti medžiagų masės dalis tarpusavyje:

// #figure(
//   table(
//     columns: 6,
//     [],
//     [#al-ox masės dalis (%), $p_1$],
//     [#it-ox masės dalis (%), $p_2$],
//     [(YAM) masės  dalis (%), $p_3$],
//     [(YAP), masės dalis (%), $p_4$],
//     [(YAG) masės dalis (%), $p_5$],

//     [Modelis], [26.59], [20.26], [14.78], [24.02], [14.35],
//     [Eksperimentas], [29.21], [19.37], [15.08], [24.06], [12.27],
//     [*Skirtumas*], [-3.38%], [+0.89%], [-0.3%], [-0.04%], [+2.08%],
//   ),
//   caption: [Eksperimento ir modelio rezultatų palyginimas. Medžiagų masės dalys, kai reakcija vyksta 1400 $degree$C temperatūroje 6 val. Paskutinėje eilutėje žymi skirtumą tarp modelio ir eksperimento masės dalių.],
// ) <percentage-compare>

// @percentage-compare matome, kad tarp tikrųjų ir modelio prognozuojamų masės dalių nėra dideli, tačiau praktiniam panaudojimui išlieka reikšmingi, ypač produkto YAG ir #al-ox masės dalies procentai. Tai galėtų lemti keletas priežasčių -- modelis yra per paprastas ir neapima reikšmingų cheminių arba fizinių procesų, vykstančių reakcijos metu, taip pat ieškant parametrų galėjo būti atliekama daugiau bandymų.

== Pradinių sąlygų pasirinkimas

Turime tris skirtingas pradinės sąlygos konstrukcijos metodus ir kainos funkcija, kuri nusako kaip tiksliai duotas parametrų rinkinys atitinka realius duomenis. Sekantis žingsnis būtų atlikti daugybe bandymu su kiekviena konstrukcija ir rasti pakankamai gerą parametrų rinkinį, tačiau susiduriame su problema -- ideali pradinė sąlyga yra deterministišką, todėl jai toks algoritmas tiktų, tačiau kiti du apibrėžti konstrukcijos būdai šios savybės neturi. Tai reiškia, kad atlikdami bandymus, kiekvieną kartą naudotųme skirtingą parametrų rinkinį ir skirtingą pradinę sąlygą -- tai apsunkintų parametrų paiešką, nes tas pats parametrų rinkinys beveik visad gražintų skirtingą reakcijos trukmę. Kad tai kompensuoti, su šiomis pradinėmis sąlygomis reikėtų atlikti daug daugiau bandymų.

Šią problema spręsime paprastu būdu, (???) bei (???) atlikome didelį kiekį eksperimentų, kurių metu radome pradinių sąlygų reakcijos trukmės medianas. Kiekvienai pradinei sąlygai pasirinksime 3 konkrečius egzempliorius. Pirmą egzempliorių pasrinksime tokį, kurio reakcijos trukmė yra arčiausiai medianos. Antras ir trečias egzemplioriai bus atitinkamai pasirenkami vietoje medianos taikantis į pirmąją ir trečiąją kvartiles. Visiem šiem egzemplioriams parametrų paiešką vykdysime atskirai. Pasirinktus egzempliorius matome @end-time-quartile-examples

// #todo[
//   Key details for the text about @end-time-quartile-examples:
//   - Goal: pick representative initial conditions for the parameter search, i.e. ones whose reaction end time is typical for their distribution.
//   - Largest size $n = 16$ ($16 times 16 mu m$), 1000 trials per IC type, same data as @random-squares-end-time-distribution and @perlin-end-time-distribution (same model parameters, $20n times 20n$ mesh, same time step, end at 10% of reagent mass).
//   - For each IC type, the trial whose end time is closest to $Q_1$, the median and $Q_3$ is chosen.
//   - Random squares: $Q_1$ trial 814 ($123.4$ s), median trial 287 ($161.2$ s), $Q_3$ trial 383 ($218.0$ s).
//   - Perlin ($n = 16$ lattice, $t = 0.5$): $Q_1$ trial 2 ($21.6$ s), median trial 12 ($22.6$ s), $Q_3$ trial 18 ($23.6$ s).
//   - Perlin end times only take values $0.2$ s apart (the step has reached $Delta t_"max"$), so many trials tie; the lowest trial number among them is taken.
//   - Visible in the figure: Perlin regions are smaller than a $1 mu m$ particle, random squares join into clusters several particles wide.
//   - Script: `py/results/reaction_end_time_based_on_size/quartile_examples.py`.
// ]

#figure(
  image("../assets/diagrams/end-time-quartile-examples.png", width: 85%),
  caption: [
    Pasirinkti reprezentatyvūs pradinių sąlygų egzemplioriai parametrų paieškai. Pirma eilutė -- atsitiktinai išdėstytos idealios dalelės, antra eilutė -- perlino triukšmu grįsta pradinė sąlyga. Plotų atspalvis žymi skirtingas medžiagas. Dalelių skaičius per ašį $n=16$, o $t$ žymi kiekvieno egzempliorio reakcijos trukmę.
  ],
) <end-time-quartile-examples>

== Darbas su VU MIF HPC

#include "../assets/diagrams/parameter-search/hpc-setup.typ"

// #todo[
//   Key details for the text about the HPC setup (@hpc-setup):
//   - One SLURM job array of 7 tasks (`script/fit_ic_params_hpc.sh`, `--array=0-6`), one task per initial condition: the ideal one and the Q1, median and Q3 instances of random squares and Perlin noise.
//   - Each task: 1 node, 32 CPUs, 4 h limit. One Python process runs one Optuna study with 32 threads; the solver is single threaded and releases Python's GIL, so the 32 solves run in parallel.
//   - Each thread runs trials one after another, about 47 each, until the study holds 1500 finished trials (completed + failed).
//   - Sampler: TPE (multivariate) with constant liar, so parallel threads do not propose the same point. The first trial is the earlier fit on the 1 #sym.times 1 $mu$m checkerboard.
//   - Every study has its own journal (`optuna-journal.log`); threads instead of processes so only one process writes it (file locks are slow on Lustre). A timed out task resumes from the journal when resubmitted.
//   - One trial: 8 parameters (log-uniform $D_1, ..., D_5$, $k_1, k_2, k_3$) #sym.arrow solve for 6 h of simulated time ($Delta t = 1$ s) on 16 #sym.times 16 particles (20 cells per particle) #sym.arrow mass fractions $hat(bold(p))$ #sym.arrow loss against @experimental-data. Trials with blow-ups or negative concentrations fail.
//   - Temperature is not a model input: the fitted $D_i, k_j$ are the values at 1400 #sym.degree\C only because they are fitted to the 1400 #sym.degree\C experiment.
//   - Cost: about 45 s per solve, about 40 min per case.
// ]

Prieš atlikdami parametrų paiešką naudojamt HPC, pasiruošiame 7 pradines sąlygas -- vieną idealios pradinės sąlygos egzempliorių (užtenka vieno todėl, kad jis visad toks pat) ir du rinkinius nedeterministiškoms pradinėms sąlygoms. @hpc-setup "Atsitiktinė" įvardina pradinę sąlygą, kurioje atsitiktinai išdėstytos idealios dalelės, o "Perlino" įvardina Perlino triukšmu grįstą pradinę sąlygą. Abu šiuos rinkinius sudaro pradinių sąlygų egzemplioriai, kurie yra arčiausiai pirmosios, trečiosios kvartilių arba medianos pagal reakcijos trukmę, kaip pavaizduota @end-time-quartile-examples

Kiekvienai pradinės sąlygos egzemplioriui yra skiriamas vienas SLURM darbas (_angl. SLURM job_), tai yra superkompiuterio abstrakcija skirta paleisti nepriklausomus skaičiavimus, šiuo atveju visų 7 pradinių sąlygų egzempliorių bandymai vyksta nepriklausomai.

Kiekvienai pradinei sąlygai įgyvendinama 1500 bandymų, kurių metu yra sprendžiama YAG sintezės reakcijos lygčių sistema su skirtingais fizinių parametrų rinkiniais -- difuzijos $D_i$ ir reakcijos $k_i$ konstantomis bendrai diagramoje įvardintomis kaip $bold(theta)$. Iš kiekvieno bandymo rezultatų galime suskaičiuoti masės dalis $hat(bold(p))$, kurias lyginant su tikrosiomis gauname kainos funkcijos $cal(L)$ reikšmes. Bandymai buvo atliekami paraleliai naudojant 32 loginius procesorius.

Rezultatu saugojimui, bandymų organizavimui ir parametrų parinkčiai naudojame Optuna @akiba2019optuna karasą, kuris atlieka Beizo stiliaus paiešką (_angl. Bayesian style search_) su duota kainos funkcija. Šiuo atveju naudosime funkciją apibrėžtą @cost-function[lygtyje]. Optuna visų bandymų kainos reikšmes ir papildomus meta-duomenis išsaugo artefakte, kuris dar vadiniamas žurnalu. Pagrindinis procesas, kuris orkestruoja visą šį darba yra vadinimas Optuna tyrimu.