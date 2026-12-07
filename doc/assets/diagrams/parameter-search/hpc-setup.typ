#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge
#import "../../../config/todo.typ": todo-inline

#import "../../../config/diagram.typ": diagram_style
#show: diagram_style

// Parameter search on VU MIF HPC (script/fit_ic_params_hpc.sh, py/results/ic_param_search/):
// a SLURM job array of 7 tasks, one per initial condition. Each task is one process with
// 32 threads sharing one Optuna study and its own journal, 1500 trials per study.

#let fill = rgb("#e9e9e9")
#let small(body) = text(size: 0.85em, body)
#let dashed = (dash: "dashed", thickness: 0.6pt)

// Several instances drawn as a stack of cards
#let stack(n: 3, offset: 2.5pt) = (node, extrude) => {
  let (w, h) = node.size
  for i in range(n - 1, -1, step: -1) {
    let d = i * offset
    fletcher.cetz.draw.rect(
      (-w / 2 - extrude + d, -h / 2 - extrude - d),
      (w / 2 + extrude + d, h / 2 + extrude - d),
      radius: node.corner-radius,
      fill: node.fill,
      stroke: node.stroke,
    )
  }
}

#let other-jobs(title) = [
  *#title* \
  #small[32 CPU \ 1500 bandymų \ atskiras žurnalas]
]

#figure(
  {
    set text(size: 9pt)
    diagram(
      node-stroke: 0.8pt,
      node-fill: fill,
      node-corner-radius: 3pt,
      node-inset: 8pt,
      spacing: (22pt, 20pt),
      mark-scale: 70%,

      // Containers first, so they are drawn below what they enclose
      node(
        enclose: (<hpc-title>, <job1>, <jobs-random>, <jobs-perlin>),
        name: <hpc>,
        fill: none,
        inset: 12pt,
        corner-radius: 6pt,
      ),
      node(enclose: (<job1-title>, <study>, <journal>, <workers>), name: <job1>, inset: 10pt),
      node(enclose: (<theta>, <loss>), name: <trial>, stroke: dashed, fill: none, inset: 8pt),

      // Initial conditions
      node((0.5, 0), [*Ideali P. S.* \ #small[(nekintanti)]], name: <ic-ideal>),
      node((2, 0), [*Atsitiktinė P. S.* \ #small[Q1, mediana, Q3]], name: <ic-random>, shape: stack()),
      node((3, 0), [*Perlino P. S.* \ #small[Q1, mediana, Q3]], name: <ic-perlin>, shape: stack()),

      // Between the arrows into tasks 2-7
      node((2.5, 1.2), [*VU MIF HPC* \ #small[SLURM užduočių masyvas]], name: <hpc-title>, stroke: none, fill: none),

      // Task 1 in detail
      node((0.5, 2), [*Užduotis 1* \ #small[32 CPU, 32 gijos]], name: <job1-title>, stroke: none, fill: none, inset: 0pt),
      node((0, 2.75), [*Optuna studija* \ #small[TPE, 1500 bandymų]], name: <study>, fill: white),
      node((1, 2.75), [*Optuna žurnalas*], name: <journal>, fill: white),
      node((0, 3.95), [$w_1, ..., w_32$], name: <workers>, fill: white, shape: stack()),
      edge(<study>, <journal>, "->"),
      edge(<study>, <workers>, "->", label: small[$bold(theta)$], bend: -35deg, label-side: right),
      edge(<workers>, <study>, "->", label: small[$cal(L)$], bend: -35deg, label-side: right),

      // The other tasks, same setup
      node((2, 3.1), other-jobs[Užduotys 2--4], name: <jobs-random>, shape: stack(), inset: 10pt),
      node((3, 3.1), other-jobs[Užduotys 5--7], name: <jobs-perlin>, shape: stack(), inset: 10pt),

      // Straight down, cropped at the job's outline
      edge(<ic-ideal>, <job1-title>, "->", snap-to: (<ic-ideal>, <job1>)),
      edge(<ic-random>, <jobs-random>, "->"),
      edge(<ic-perlin>, <jobs-perlin>, "->"),

      // One trial, as run by every worker
      node((0, 6.2), [$bold(theta) = (D_i, k_j)$], name: <theta>, fill: white),
      node((1, 6.2), [*Sprendimas*], name: <solve>, fill: white),
      node((2, 6.2), [$cal(L)(bold(p), hat(bold(p)))$], name: <loss>, fill: white),
      edge(<theta>, <solve>, "->"),
      edge(<solve>, <loss>, "->", label: small[$hat(bold(p))$]),
      edge(<workers>, <theta>, "--", snap-to: (<workers>, <trial>), label: small[vienas bandymas], label-side: left, label-pos: 0.7),

      // Results
      node((3, 6.2), [*Geriausi parametrai* \ #small[kiekvienai P. S.]], name: <best>),
      edge(<jobs-perlin>, <best>, "->", snap-to: (<hpc>, <best>), label: small[7 #sym.times], label-side: left),
    )
  },
  caption: [
    Parametrų paieškos planas naudojant VU MIF HPC infrastruktūrą, P. S. -- pradinė sąlyga, $w_i$ -- žymi darbininkų gijas (_angl. worker threads_). 
  //   #todo-inline[
  //   Caption: parameter search setup on VU MIF HPC. Key details: SLURM job array of 7 tasks (`script/fit_ic_params_hpc.sh`, `--array=0-6`), one per initial condition (ideal + random squares Q1/median/Q3 + Perlin Q1/median/Q3); each task gets one node, 32 CPUs, 4 h; one Python process with 32 threads ($w_1, ..., w_32$) sharing one Optuna study (TPE sampler, constant liar) and its own journal; 1500 finished trials per study; one trial = 8 parameters $bold(theta)$ → solve for 6 h of simulated time (temperature is not a model input, it only enters through the experiment the loss compares against) → mass fractions $hat(bold(p))$ → loss against the experiment; best parameters of each study written to `best_params.csv`.
  // ]
  ],
) <hpc-setup>
