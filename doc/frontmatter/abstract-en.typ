#import "../config/todo.typ": todo-inline

#heading(numbering: none, "Summary")

#align(center)[*Determination of reaction parameters for solid-phase YAG synthesis using computer models*]

This thesis addresses the computational modelling of the solid-state synthesis of yttrium aluminum garnet (YAG). Unlike earlier models, the developed two-dimensional reaction-diffusion model also includes the formation of the intermediate compounds YAM and YAP. The model is solved with an alternating direction implicit (ADI) scheme implemented in C++ with Python bindings, and the numerical solution is shown to conserve total mass. Three constructions of larger initial conditions are proposed. Simulations show that as the modelled domain grows, the median reaction time approaches a steady value, so domains of realistic size do not need to be modelled. Model parameters were searched for on the VU MIF HPC infrastructure using experimental data from the Vilnius University Faculty of Chemistry and Geosciences. #todo-inline[outcome of the parameter search, 1 sentence] Further development of the model should account for slower diffusion through the crystalline product layers.
