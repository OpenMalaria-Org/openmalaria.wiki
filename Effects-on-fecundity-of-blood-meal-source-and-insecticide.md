From Schema 38 onward, it is possible to simulate differential fecundity of mosquitoes depending on the blood-host. For example, some laboratory studies have shown that some mosquito species lay fewer or more fertile eggs after a meal of blood from certain animals as compared to after a meal of human blood.
This can be specified for each non-human host with the element 'hostFecundityFactor', which is a multiplicative factor for the number of fertile eggs laid by a mosquito after biting this type of host, relative to an unprotected human.
Schema documentation:
https://github.com/SwissTPH/openmalaria/wiki/schema-38#elt-hostFecundityFactor
→ scenario → entomology → vector → anopheles → nonHumanHosts → hostFecundityFactor
<hostFecundityFactor
    value=double
  />


Also from Schema 38 onward, it is possible to simulate fecundity-reducing effects of insecticides (e.g. pyriproxyfen) applied on bed nets (module: ITN) and as used in IRS (module: Generalized Vector Intervention and module: IRS). 
For ITNs, this can be done both via the classic specification, and via the logit specification.

ITN, classic specification

The element fecundityReduction models the effect of an (insecticide treated) net on fertility of mosquitoes who survive feeding on a protected human, relative to an unprotected human, via the classic ITN model. Fertility (number of eggs laid) is multiplied by (1-K) / (1-B), similar to killing effects. This is not allowed to be greater than 1.
The element fecundityReduction has the following attributes: 
baseFactor: Probability of mosquito death without intervention
insecticideFactor: Value expected to be at least 0. Negative values are not necessarily invalid, but allow nets to increase transmission.
insecticideScalingFactor: 
holeFactor: Value expected to be at least 0. Negative values are not necessarily invalid, but allow nets to increase transmission.
holeScalingFactor:
interactionFactor: holeFactor + insecticideFactor + interactionFactor must not be greater than 1, and is expected to be at least 0. A negative value is not necessarily invalid, but allows nets to increase transmission.

Schema documentation:
https://github.com/SwissTPH/openmalaria/wiki/schema-38-intervs#elt-fecundityReduction
→ scenario → interventions → human → component → ITN → anophelesParams → fecundityReduction

ITN, logit specification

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


IRS
The IRS element fecundityReduction models the effect of IRS on fertility mosquitoes after successfully feeding on a human host, relative to an unproteced human. Parameterisations should take into account that mosquitoes do not always bite indoors.

First, we calculate K = B + P×p where B is the base (without protection) probability of death, and P is the insecticide factor, p=1−exp(-insecticideContent×insecticideScalingFactor).

Fecundity is multiplied by (1−K) / (1−B). It is not allowed to be greater than 1. To keep this in the range [0,1], we require that B+P ≤ 1 and P ≥ 0.

Attributes
baseFactor: Probability of mosquito death without intervention
insecticideFactor: Value expected to be at least 0. Negative values are not necessarily invalid, but allow IRS to increase transmission.
insecticideScalingFactor:

Schema documentation:
https://github.com/SwissTPH/openmalaria/wiki/schema-38-intervs#-fecundity-reduction-1
→ scenario → interventions → human → component → IRS → anophelesParams → fecundityReduction

GVI
fecundityReduction
Effect of intervention on fertility mosquitoes after successfully feeding on a human host, relative to an unproteced human. Parameterisations should take into account that mosquitoes do not always bite indoors.
Fertility is multiplied by 1 - (fecundityReduction * decay).

Schema documentation:
https://github.com/SwissTPH/openmalaria/wiki/schema-38-intervs#-fecundity-reduction-effect
→ scenario → interventions → human → component → GVI → anophelesParams → fecundityReduction


Specifying the fecundity affecting elements above only has effects on model simulations if the model deploys mosquito density dependence (e.g. ## Simple Mosquito Population Dynamics Model ##)