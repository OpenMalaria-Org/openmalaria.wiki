From Schema 38 onward, it is possible to simulate differential fecundity of mosquitoes depending on the blood-host. For example, some laboratory studies have shown that some mosquito species lay fewer or more fertile eggs after a meal of blood from certain animals as compared to after a meal of human blood.
This can be specified for each non-human host with the element 'hostFecundityFactor', which is a multiplicative factor for the number of fertile eggs laid by a mosquito after biting this type of host, relative to an unprotected human.
Schema documentation:
https://github.com/SwissTPH/openmalaria/wiki/schema-38#elt-hostFecundityFactor
→ scenario → entomology → vector → anopheles → nonHumanHosts → hostFecundityFactor
<hostFecundityFactor
    value=double
  />


Also from Schema 38 onward, it is possible to simulate fecundity-reducing effects of insecticides (e.g. pyriproxyfen) applied on bed nets (module: ITN) and as used in IRS (module: Generalized Vector Intervention). 
For ITNs, this can be done both via the classic specification, and via the logit specification.


Schema documentation:
https://github.com/SwissTPH/openmalaria/wiki/schema-38-intervs#elt-fecundityReduction
→ scenario → interventions → human → component → ITN → anophelesParams → fecundityReduction

logit specification
The element fecundityReductionLogit models the effect of an (insecticide treated) net on fertility of mosquitoes who survive feeding on a protected human, relative to an unprotected human, via a logit model.
Fertility (number of eggs laid) is multiplied by (1-K) / (1-K0), similar to killing effects. This is not allowed to be greater than 1.

The element fecundityReductionLogit has attributes baseFactor, insecticideFactor, holeFactor and interactionFactor.
baseFactor: Logit of the probability (e.g. of death, of entry, of attacking) without intervention.
insecticideFactor: Coefficient of log(insecticide content+1) in a generalized linear model with logit link function.
holeFactor: Coefficient of log(total holed surface area (in cm2) +1) in a generalized linear model with logit link function.
interactionFactor: Coefficient of the interaction term of log(total holed surface area (in cm2) +1) with log(insecticide content+1) in a generalized linear model with logit link function.

Schema documentation:
https://github.com/SwissTPH/openmalaria/wiki/schema-38-intervs#elt-fecundityReductionLogit
→ scenario → interventions → human → component → ITN → anophelesParams → fecundityReductionLogit


Specifying the fecundity affecting elements above only has effects on model simulations if the model deploys mosquito density dependence (e.g. simple MPD). ## Simple Mosquito Population Dynamics Model ##