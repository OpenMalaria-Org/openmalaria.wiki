# Pathogenesis #

The pathogenesis models determine whether an individual becomes sick, and whether the sickness is uncomplicated or severe, whether a sick individual survives.  This includes models for both direct and indirect mortality.  

### Acute episodes ###
 
Different model variants are implemented including:

  * **Base pathogenesis model** This is a stochastic model that relates the probability of a clinical attack of malaria to the peripheral parasite densities via a pyrogenic threshold that itself responds dynamically to the parasite load. [Smith et al, 2006](http://www.ncbi.nlm.nih.gov/pubmed/16931816) (this is implemented in the `PyrogenPathogenesis` class): The parameters of the model have been estimated by fitting it to the relationship between incidence of clinical episodes and the entomologic inoculation rate, using age-specific incidence data from two villages in Senegal and one village in Tanzania.
  * **Predetermined bouts pathogenesis model** This is a variant of the base pathogenesis model in which bouts occur deterministically when the parasite density exceeds the pyrogenic threshold (`PredetPathogenesis` class).
  * **Mueller pathogenesis model** This is a stochastic model that uses a log-linear function of parasite densities to determine the probability of a clinical bout, based on equations fitted by [Mueller et al, 2009](http://www.ncbi.nlm.nih.gov/pubmed/19602275) to data from Papua New Guinea.  There is no explicit pyrogenic threshold in this model. (This is implemented in the `MuellerPathogenesis` class).

These model variants are specified within the [`<model>` XML element](ModelWithinHost#models-of-natural-history-of-malaria-in-humans). The clinical models encapsulate clinical fever, diagnosis and treatment (excluding drug action) of fevers, and clinical outcomes. 


### Severe episodes ###

Severe episodes are a subset of the acute episodes. Two sub-categories of severe malaria are considered [Ross et al 2006](http://www.ajtmh.org/cgi/content/abstract/75/2_suppl/63): 

 * **Acute episodes with extremely high parasite densities**: These are modelled using a constant parasite density threshold.
 * **Acute episodes accompanied by a co-morbidity or other risk factor enhancing susceptibility**: Co-morbidity is modelled with an age-dependent function. 

### Direct and indirect mortality ###

 * **Direct mortality** results from a severe malaria episode. The probability of death is age-dependent and also depends on whether the individual presents for treatment at a hospital or not. The model, described in [Ross et al 2006](http://www.ajtmh.org/cgi/content/abstract/75/2_suppl/63), was parameterized using hospital data and malaria-specific mortality rates. 
 * **Indirect mortality**
* **Indirect mortality** Indirect deaths are considered as those that would not have occurred in the absence of malaria, but would not have been classified as malaria by a competent physician. The earlier malaria illness serves to weaken the host. An age-dependent function is used to provide the probability of indirect mortality conditional on an acute 
episode having occurred. The model, described in [Ross et al 2006](http://www.ajtmh.org/cgi/content/abstract/75/2_suppl/63), was fitted to all-cause mortality rates iin settings with varying malaria transmission intensities.
* **Neonatal mortality** The model determines if a neonate dies due to <i>P. falciparum</i> malaria infection of their mother while pregnant. These are counted as indirect deaths. Individual pregnancies are not simulated, instead the stochastic model relates the probability of indirect deaths in the neonatal period to the prevalence in individuals of childbearing age. The model is presented in [Ross&Smith 2006](http://www.ajtmh.org/cgi/content/abstract/75/2_suppl/74) and has two stages (i) the prevalence of <i>P. falciparum</i> in the general population to the prevalence in primigravidae and (ii) the prevalence in primigravidae to indirect malaria neonatal mortality. (This is implemented in the `NeonatalMortality` class).




### Non-malarial fever incidence and severity ###

For some applications (e.g. costing of diagnostic testing), non-malarial fever must be simulated.
Age-based incidence of non-malarial fever, is modeled using age-specific incidence data as follows:

| **Age-group**| **All fever pppy**| **Estimated non-malarial fevers pppy**|
|:-------------|:------------------|:--------------------------------------|
| 0-11 mo.| 9.1| 6.08|
| 12-59 mos|9.8| 6.08|
| 5-9 vrs.| 6.06| 3.81|
| 10-14 yrs.| 4.16| 2.62|
| 15-59 yrs.| 6.43| 4.05|
| 60 yrs +| 8.6| 5.41|

_Table: Estimated incidence of non-malarial fevers. Source: Incidence of non-malarial fever in various age-groups and epidemiological settings, Allan Schapira, 8/12/2009._

In order to transform this into a continuous function for frequency given age, we interpolate linearly on the data-points generated as follows:
1.	For each age group, add a data point centred on the age axis with frequency as given in the age group.
2.	Add data points at ages 0 and infinity, taking frequency from that of the youngest and oldest age groups.
We model the incidence of non-malarial fever as an interpolated linear function. Non-malarial fevers can only start at a given time point if it has been determined that a malarial fever is not starting at that time point. If both a non-malarial fever and a malarial fever occur within the health system memory, only the malaria episode is reported.

Each non-malarial fever has a certain age-based probability of needing antibiotic treatment, which we assume to be independent of parasitological status.





