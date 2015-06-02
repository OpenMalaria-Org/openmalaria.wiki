# Human to mosquito transmission#

**OpenMalaria** simulates inter-human transmission of malaria, taking modeled values of human infectiousness to mosquitoes as input and translating this into subsequent human exposure to infectious mosquitoes (as inoculations per person per year, denoted EIR: Entomological Infection Rate).  Humans vary in the extent to which they are bitten by mosquitoes and the consequent relative availability to mosquitoes is taken into account in both cases.  The simulator is designed to simulate seasonally forced transmission,_i.e._, we assume that in the absence of interventions the EIR recurs annually with the same seasonal pattern.

**OpenMalaria** currently supports two distinct sets of algorithms for transmission models:  vector transmission and non-vector transmission.

## Vector transmission ##

_An explicit population model of vectors, including sub-populations infected by and infectious with malaria parasites. Allows modelling of vector interventions._

The vector transmission model used by **OpenMalaria** is required for modeling interventions that have effects on mosquitoes, and hence change the vectorial capacity.

Simulations that include non-periodic changes in the vectorial capacity use a seasonally forced version of the difference equation model for vector dynamics of [Chitnis et al (2008)Journal of Biological Dynamics Vol. 2, No. 3, July 2008, 259–285](http://dx.doi.org/10.1080/17513750701769857), further described in [Chitnis et al (2010) American Journal of Tropical Medicine and Hygiene Vol. 83, No. 2, 230--240](http://www.ajtmh.org/cgi/content/full/83/2/230).

XML parameters for specifying this sub-model are described [here](XmlEntoVector).

### Mosquito Population Dynamics ###

Extensions to the vector model, described [here](ModelMosqPopDynamics).

## Non-vector transmission ##

_A simple "non vector" model: this assumes a fixed seasonal vectorial capacity, and either forces infection rates (EIR) or makes EIR dependent on human infectiousness to vectors while forcing vectorial capacity. Does not allow interventions that modify vectorial capacity._

When the non-vector model is used, there is no explicit modeling of the mosquito population. Initial exposure of humans to infectious mosquito bits is input and any intervention effects on transmission to the mosquito translate into proportionate effects on transmission back to the human.   The 'Non-vector transmission' sub-model can be used only when there are no interventions affecting the vectorial capacity and is described in:
[Smith et al, 2006.](http://www.ajtmh.org/cgi/content/abstract/75/2_suppl/11)

This model assumes that the mosquito population acts to distribute infections at random to the human population (with human exposure proportionate to availability).  There is a fixed time lag between infection of the mosquito and transmission to humans, corresponding to the duration of the sporogonic cycle in the mosquito.  The effect on transmission of interventions on the human population is simulated by changing the infectiousness to mosquitoes.

The average human infectiousness to mosquitoes, denoted `kappa`, is measured by the function `updateKappa`, according to the formula
```
kappa = sum_{i in pop}( alpha_i * kappa_i ) / sum_i( alpha_i )
```
where `pop` is the human population, `alpha_i` is the availability of human `i` relative to the population's mean availability, and `kappa_i` is the infectiousness of human `i` (units?).

The Entomological Infection Rate [EIR](EIR) can be calculated in three modes: `equilibriumMode`, where the daily EIR from the scenario file is used directly, `transientEIRknown`, where, similarly, EIR data from a `changeEIR` intervention in scenario file is used directly, and `dynamicEIR`. The `equilibriumMode` is always used for the initialisation phase, during which `kappa` data per day of year is collected and stored in `initialKappa`. When commencing the intervention phase of the simulation, the mode is usually switched to `dynamicEIR`, which uses the same EIR data as in `equilibriumMode` but scales this by `kappa_d / initialKappa_d` where `d` is the day-of-year.

#### Notes ####

Simulated EIR is delayed relative to changes in `kappa_d / initialKappa_d` by the entomological innoculation duration, usually parameterised in our simulations with the non-vector model as 10 days. However, a bug introduced in schema version 26 reduced this lag to 1 time-step (5-days for the 5-day time-step model). This bug should be fixed in version 30.

## host-weight and availability to mosquitoes ##

From the perspective of the mosquito, human hosts can be thought of as a resource, different amounts of which are offered by different humans.
The simulations allow the availability of individual humans to mosquitoes to depend on the host-age, with the intention of capturing observations that larger humans are bitten more by mosquitoes.
Before schema 24, this function was hard coded; since then, the data for them have been included in the scenario file. Standard values (based on a dataset describing ponderal growth in rural Tanzania) are as follows:
```xml
<human>
  <availabilityToMosquitoes>
    <group lowerbound="0.0" value="0.225940909648"/>
    <group lowerbound="1.0" value="0.286173633441"/>
    <group lowerbound="2.0" value="0.336898395722"/>
    <group lowerbound="3.0" value="0.370989854675"/>
    <group lowerbound="4.0" value="0.403114915112"/>
    <group lowerbound="5.0" value="0.442585112522"/>
    <group lowerbound="6.0" value="0.473839351511"/>
    <group lowerbound="7.0" value="0.512630464378"/>
    <group lowerbound="8.0" value="0.54487872702"/>
    <group lowerbound="9.0" value="0.581527755812"/>
    <group lowerbound="10.0" value="0.630257580698"/>
    <group lowerbound="11.0" value="0.663063362714"/>
    <group lowerbound="12.0" value="0.702417432755"/>
    <group lowerbound="13.0" value="0.734605377277"/>
    <group lowerbound="14.0" value="0.788908765653"/>
    <group lowerbound="15.0" value="0.839587932303"/>
    <group lowerbound="20.0" value="1.0"/>
    <group lowerbound="20.0" value="1.0"/>
  </availabilityToMosquitoes>
  <weight multStdDev="0.14">
    <group lowerbound="0.0" value="13.9856718"/>
    <group lowerbound="1.0" value="18.30372108"/>
    <group lowerbound="2.0" value="21.745749"/>
    <group lowerbound="3.0" value="24.25753512"/>
    <group lowerbound="4.0" value="26.06595444"/>
    <group lowerbound="5.0" value="28.48868784"/>
    <group lowerbound="6.0" value="30.84202788"/>
    <group lowerbound="7.0" value="33.48638244"/>
    <group lowerbound="8.0" value="35.20335432"/>
    <group lowerbound="9.0" value="37.19394024"/>
    <group lowerbound="10.0" value="40.1368962"/>
    <group lowerbound="11.0" value="42.00539916"/>
    <group lowerbound="12.0" value="44.53731348"/>
    <group lowerbound="13.0" value="46.77769728"/>
    <group lowerbound="14.0" value="49.48396092"/>
    <group lowerbound="15.0" value="54.36"/>
    <group lowerbound="20.0" value="60.0"/>
    <group lowerbound="20.0" value="60.0"/>
  </weight>
</human>
```
The `weight` data is only required for 1-day timestep models (it is used by the drug model); the `availabilityToMosquitoes` data is needed for all models. Graphs of the availability and weight data with interpolations (linear interpolations, shown by the blue lines, are enabled by default):

<a href='Hidden comment: 
Graphs generated with the trunk/unittest/AgeGroupInterpolationSuite.py script.
'></a>
![img/graphs/human_avail_and_mass_age.png](img/graphs/human_avail_and_mass_age.png)

