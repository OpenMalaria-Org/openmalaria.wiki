## Diagnostics ##

The same (or different) diagnostics can be specified for use in case management, monitoring of survey outputs and test-and-treat interventions. The description of diagnostic tests (in the `<diagnostics>` element of the XML) entails specifying parameters that determine both the specificity and sensitivity.  If a diagnostic is specified for use in case management, it will be applied to those simulated fevers for which treatment is sought. The [model option](ModelWithinHost#specification-of-model-variants) for [non-malaria fevers](ModelClinical#non-malarial-fevers) needs to be activated to ensure correct simulation of treatment of incidental parasitaemia, and tracking of numbers of diagnostic tests.    

The `<diagnostics>` element comprises a list of all the different diagnostic tests used in the simulation, including those used in case management, in the monitoring of survey outputs and in test-and-treat interventions. It has the syntax: 

```xml
<diagnostics>
IN THIS ORDER:
| ( <diagnostic ... /> )*
</diagnostics>
```
The different diagnostic tests in the list (each corresponding to a different `<diagnostic ... />` sub-element) may represent rapid diagnostic tests (RDTs), polymerase chain reaction (PCR) tests, microscopy, or any other real or hypothetical test.  The Syntax 

The syntax for these sub-elements is: 

```xml
<diagnostic
    name=string
  [ units=("Other" or "Garki" or "Malariatherapy") ]
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <deterministic ... /> 
| |   <stochastic ... /> 
</diagnostic>
```

where the name of the diagnostic is a string that is used to refer to it elsewhere in the XML (i.e. in the clinical decision tree, the specification of monitoring options, and/or in test-and-treat interventions). 

The parasite density units refers to the methodology used to determine densities (for comparison with the nominal cut-off density of the diagnostic).  This may take values: "Other","Garki", or "Malariatherapy". Parasite densities, as estimated according to standard microscopy methods (counting against 200 leucocytes),  the Garki method(counting the proportion of microscopy fields positive for parasites), and as derived from Malariatherapy data(counting the number of parasites seen in a large number of microscopy fields) are not equivalent. Internally, a "bias" factor is used to convert values estimated by one methods to values comparable with another (see AJTMHv75 supplement 2 pp20-21). If the is option not specified, "Other" is assumed, unless the GARKI_DENSITY_BIAS model option is used, in which case "Garki" must be specified.

Each diagnostic must be specified as either deterministic or stochastic.  A deterministic test is associated with a minimum density: if the simulated density (with bias correction as appropriate) is at least this density then the test counts as positive:

```xml
<deterministic
    minDensity=double
  />
```
The units are parasites/microlitre.  If a value of 0 is specified then the test outcome is always positive.

Tests with stochastic outcomes are specified as follows:

```xml
<stochastic
    dens_50=double
    specificity=double
  />
```
`dens_50` is again in parasites/microlitre, while the specificity is a proportion.

This formulation allows specification of both false positive and false negative rates. The probability of a positive outcome is modelled as 1 + s×(x/(x+d) - 1) where x is the parasite density, d is the density at which the test outcome has a 50% chance of being positive, and s is the probability of a positive outcome given no parasites (the specificity).

### Parameterisation of diagnostic tests ###

In general, the performance of diagnostic tests depends on the parasite density of the individual being tested(http://www.wpro.who.int/sites/rdt/whatis/action.htm, [Kilian et al, 2000](http://www.ncbi.nlm.nih.gov/pubmed/10672199)). To model this, we looked for a function to relate parasite densities to the probability of a positive outcome.

**Source data**  We used the data in Table 4 in [Murray et al, 2008](http://www.ncbi.nlm.nih.gov/pubmed/18202438) to model the outcome of RDTs for <i>Plasmodium falciparum</i>. This table shows the percent sensitivity (and the 95% confidence interval) found for the RDT BinaxNOW Malaria in a rigorous field trial, at different levels of parasitaemia. This assay is based on detection of the antigens HRP-2 for <i>P. falciparum</i> and aldolase for generic <i>Plasmodium</i>.  We associate the sensitivities listed for <i>P. falciparum</i> with the mid-points of the parasite density ranges listed, and one minus the specificity for a density of 0 parasites.

A proposal for the operating characteristics of microscopy is shown in Table 1. This is sourced from expert opinion (personal communication, A. Schapira), backed by the observation that microscopy diagnostic errors are noted more commonly for low-density parasitemias of 10 to 100 parasites/µL([Kilian et al, 2000](http://www.ncbi.nlm.nih.gov/pubmed/10672199)).

Table 1:

| **parasites / µL**| **sensitivity (**<i>P. falciparum</i>)|
|:-------------------|:--------------------------------------|
| >100|90%|
| 0-100|75%|
| Specificity|75%|

**Model** A sigmoidal function is a good match for this data. Note that since the probability of obtaining a positive outcome when testing a sample with no parasites is non-zero, we need to scale the sigmoidal. With a parasite density of Y, probability of a positive outcome with zero parasites α, and parameter β, this gives us the probability of a positive test outcome as a function of parasite density:

![img/eqns/P_of_positive_test.png](img/eqns/P_of_positive_test.png)

and thus the diagnostic test’s output can be modeled as Bernoulli (f(Y)).

**Parameters** We use the parameters in the following table to model RDT and microscopy diagnostics.

| **Parameter**| **Description**| **RDT**| **Microscopy**|
|:-------------|:---------------|:-------|:--------------|

| α|specificity|0.942| 0.75|
|:--|:----------|:----|:----|
| β|density at which sensitivity is half given α=1| 50|

**Evaluation** For the <i>Plasmodium falciparum data</i>, plotting our predictions for the probability of a positive outcome by RDT against the source data shows that our model predictions are in good agreement with the source on which they are based.

![img/graphs/RDT_model_correlation.png](img/graphs/RDT_model_correlation.png)


Documentation of available branching nodes in these trees can be found in the generated schema documentation under `→ scenario → healthSystem → DecisionTree5Day → treeUCOfficial` ([link for version 34](https://github.com/SwissTPH/openmalaria/wiki/schema-34#elt-treeUCOfficial).

## Case fatality rates and sequelae rates ##

The case fatality rate for severe disease and the probability of sequelae developing for severe malaria in inpatients must be input. (Projections for outpatients are made by specifying the relative risks for untreated severe disease.) A template health-system element, including standard data is:

```xml
<healthSystem>
  ...
  <CFR>
    <group lowerbound="0" value="0.09189"/>
    <group lowerbound="0.25" value="0.0810811"/>
    <group lowerbound="0.75" value="0.0648649"/>
    <group lowerbound="1.5" value="0.0689189"/>
    <group lowerbound="2.5" value="0.0675676"/>
    <group lowerbound="3.5" value="0.0297297"/>
    <group lowerbound="4.5" value="0.0459459"/>
    <group lowerbound="7.5" value="0.0945946"/>
    <group lowerbound="12.5" value="0.1243243"/>
    <group lowerbound="15" value="0.1378378"/>
  </CFR>
  <pSequelaeInpatient interpolation="none">
    <group lowerbound="0.0" value="0.0132"/>
    <group lowerbound="5.0" value="0.005"/>
  </pSequelaeInpatient>
</healthSystem>
```
The `...` should be replaced with either an `<ImmediateOutcomes>` or an `<EventScheduler>` element. (This is for schema version 24 onwards. For compatibility with older versions, remove the `interpolation="none"` attribute.)

The data here describes the case-fatality rates of hospitalised cases receiving successful treatment per age-group (or more precisely, a CFR-per-age function is constructed using step-wise linear interpolation of the (lowerbound, cfr) pairs).

Since collecting fatality-rate data for cases outside of hospital, the "community death rate" (used for cases not receiving hospital care, or, in the `<ImmediateOutcomes>` model, ineffective treatment) is constructed from the hospital CFR data by multiplying the odds by a parameter (exp of the LOG\_ODDS\_RATIO\_CF\_COMMUNITY parameter).

In practice, we always use the same data-set here. Some graphs, showing non-interpolated data in green and a linear interpolation in blue:

[[img/graphs/CFR_age.png|img/graphs/CFR_age.png]]
[[img/graphs/prob_sequelae_age.png|img/graphs/prob_sequelae_age.png]]

## Five-day timestep decision tree ##

[Tediosi et al, 2006](http://www.ncbi.nlm.nih.gov/pubmed/16931820) (implemented by the ClinicalImmediateOutcomes class) presented a clinical model for the case management of malaria. In this model there are three entry points to the decision trees: uncomplicated clinical malaria with no recent history of treatment, uncomplicated clinical malaria with recent history of treatment, and severe malaria. “Recent history” is defined as within the last 30 days. Parameterisation of this model is described [below](ScenarioHealthSystem#parameterisation-of-the-five-day-timestep-decision-tree). 

When the simulation uses a granularity of 5-day timesteps, fevers can be considered to occur entirely within a single timestep, and thus it is reasonable to decide parasitological, clinical and cost outcomes within a single timestep — hence this model was named the immediate outcome clinical model. Bouts of sickness are assumed to have concluded within this time period (either the individual recovers or dies). Following recovery, the individual can experience another bout at the next time step, but bouts of illness occurring within the health system memory of a previous bout are considered to be a recurrence of the same episode. The severity assigned to the episode (for reporting purposes) is that of the most severe bout within the health system memory (default 30-day) period.

Predictions are made across a range of different transmission intensities, by varying the entomological inoculation rate, and across case management scenarios with different coverage rates, by varying the decision tree probabilities.

There are two models of case management here:

1.  The original model, `ImmediateOutcomes`, assumes a fixed model of case-management and treatment, with additions made over time to support new use-cases.
2.  The `DecisionTree5Day` model uses programmable decision trees, thus allowing simulation of new treatment strategies without adapting the OpenMalaria simulator.

For both models, severe malaria cases can either be treated as an inpatient, or not be treated at all, each with a corresponding age-specific case fatality rate. Parasites are cleared in all hospitalized cases who survive. The epidemiologic effect depends stochastically on the values of the joint probabilities of the clinical and parasitologic outcomes, conditional on the clinical event.

#### ImmediateOutcomes model

An initial bout of uncomplicated clinical malaria may either be treated at home or in peripheral health facilities, or go untreated, with the probability of a parasitological cure dependent on drug efficacy and patient compliance. In this model, treatment either completely clears parasites or has no effect. An uncomplicated malaria case that was treated during the health system memory is assumed to either seek care or not. If care is sought, it is assumed to take place in the formal health system, with treatment being based on the second-line drug.

#### DecisionTree5Day programmable model

An initial bout of uncomplicated clinical malaria may either be treated at home or in peripheral health facilities, or go untreated. For each of the cases that a bout is treated at home or that it is treated in a health facility, a decision tree can be specified to describe treatment. These decision trees describe a tree of possible end-points and may choose branches based on a variety of options: chance, the result of a diagnostic test, whether the case is a relapse, and the age of the patient. End-points may describe any of the following outcomes: treatment via a simple immediate-outcomes model, treatment via PK/PD simulation (one-day time-step within-host models only), treatment failure, no treatment, and optionally deployment of any human-specific intervention supported by OpenMalaria to this individual (e.g. a bed net or a vaccine).

### Parameterisation of the five-day timestep decision tree

Where case management is not the primary interest of the simulation, a [simple parameterisation](https://github.com/SwissTPH/openmalaria.snippets/blob/master/v33/healthSystem/healthSystem%20standardSimplified.xml) can be used, in which only the effective coverage of treatment:
1. for uncomplicated disease by setting `pSeekOfficialCareUncomplicated1`, and `pSeekOfficialCareUncomplicated2` to the coverage for uncomplicated disease (see below);
1. for severe disease by setting `pSeekOfficialCareSevere`, 
need to be specified. The other parameters of the case management model can be assigned default values.

Values for the effective coverage are often obtained from survey data using 14 day recalls.  These are used via [a mapping of these values onto corresponding 5-day time steps](   
http://static-content.springer.com/esm/art%3A10.1186%2Fs12936-015-0864-3/MediaObjects/12936_2015_864_MOESM1_ESM.pdf)

More generally, key parameters that should be considered are:

1. The `healthSystemMemory` parameter is the maximum age (units: time-steps) at which a previous bout of fever/sickness is considered part of the current episode: 0 means the memory covers a single timestep (the reporting one), 1 means the memory extends back to events from the previous timestep (i.e. memory is 2×length-of-timestep), and negative values mean truely no memory. (This controls whether second-line treatment is used and whether a new episode is reported.)
1. Coverage of case management for uncomplicated disease which should be adjusted to allow for the time step used in the decision tree (most often data are available on access to care, using 14 day recall data from Demographic and Health Surveys). Details of this mapping are available from Penny et al (2015) Suppl info Table S5. Factors converting data on access to care to effective coverage, for 43 African countries are available from [Galactionova et al, (2015)](http://journals.plos.org/plosone/article?id=10.1371/journal.pone.0127818)

More complicated 5-day timestep case management decision trees and parameterisations can be used for simulating variations in access, adherence, compliance etc.

An example XML element using the `DecisionTree5Day` model:

```xml
<DecisionTree5Day name="example name">
  <pSeekOfficialCareUncomplicated1 value="0.04"/>
  <pSelfTreatUncomplicated value="0.0"/>
  <pSeekOfficialCareUncomplicated2 value="0.04"/>
  <pSeekOfficialCareSevere value="0.48"/>
  <treeUCOfficial>
    <treatSimple durationLiver="0" durationBlood="1t"/>
  </treeUCOfficial>
  <treeUCSelfTreat>
    <noTreatment/>
  </treeUCSelfTreat>
  <cureRateSevere value="1.0"/>
  <treatmentSevere>
    <clearInfections stage="blood" timesteps="1t"/>
  </treatmentSevere>
</DecisionTree5Day>