# Pathogenesis #

The pathogenesis models determine whether an individual becomes sick, and whether the sickness is uncomplicated or severe, whether a sick individual survives.  This includes models for both direct and indirect mortality.  

### Acute episodes ###
 
Different model variants are implemented including:

  * **Base pathogenesis model** This is a stochastic model that relates the probability of a clinical attack of malaria to the peripheral parasite densities via a pyrogenic threshold that itself responds dynamically to the parasite load. [Smith et al, 2006](http://www.ncbi.nlm.nih.gov/pubmed/16931816) (this is implemented in the `PyrogenPathogenesis` class): The parameters of the model have been estimated by fitting it to the relationship between incidence of clinical episodes and the entomologic inoculation rate, using age-specific incidence data from two villages in Senegal and one village in Tanzania.
  * **Predetermined bouts pathogenesis model** This is a variant of the base pathogenesis model in which bouts occur deterministically when the parasite density exceeds the pyrogenic threshold (`PredetPathogenesis` class).
  * **Mueller pathogenesis model** This is a stochastic model that uses a log-linear function of parasite densities to determine the probability of a clinical bout, based on equations fitted by [Mueller et al, 2009](http://www.ncbi.nlm.nih.gov/pubmed/19602275) to data from Papua New Guinea.  There is no explicit pyrogenic threshold in this model. (This is implemented in the `MuellerPathogenesis` class).

These model variants are specified within the [`<model>` XML element](ModelWithinHost#models-of-natural-history-of-malaria-in-humans). The clinical models encapsulate clinical fever, diagnosis and treatment (excluding drug action) of fevers, and clinical outcomes. 


### Severe episodes ###

Severe episodes are a subset of the acute episodes. Two sub-categories of severe malaria are considered: episodes with extremely high parasite densities or acute episodes accompanied by a co-morbidity or other risk factor enhancing susceptibility. Episodes with extremely high parasite densities are modelled using a constant threshold. Co-morbidity is modelled with an age-dependent function. The model is presented in [Ross et al; 2006](http://www.ajtmh.org/cgi/content/abstract/75/2_suppl/63)

### Direct and indirect mortality ###

 * **Direct mortality** results from a severe malaria episode. The probability of death is age-dependent and also depends on whether the individual presents for treatment at a hospital or not. 
 * **Indirect mortality**
* **Indirect mortality** ..
* **Neonatal mortality** The model determines if a neonate dies due to <i>P. falciparum</i> malaria infection of their mother while pregnant. These are counted as indirect deaths. Individual pregnancies are not simulated, instead the stochastic model relates the probability of indirect deaths in the neonatal period to the prevalence in individuals of childbearing age. The model is presented in: [Ross, Smith; 2006](http://www.ajtmh.org/cgi/content/abstract/75/2_suppl/74) and has two stages (i) the prevalence of <i>P. falciparum</i> in the general population to the prevalence in primigravidae and (ii) the prevalence in primigravidae to indirect malaria neonatal mortality. 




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





