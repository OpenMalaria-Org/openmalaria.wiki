# Scenarios #

Each **OpenMalaria** simulation corresponds to a single scenario defined by defined by one input file [written in XML](ScenarioXML). Using models to make predictions usually involves running many distinct simulations to compare the effects of changes in model structure or parameters.  This section considers only how to set up a single simulation (_scenario_).  If you want to design an experiment evaluating the impact of one of more factors, and hence running many _scenarios_, you may want in addition to read about [designing experiments](ExperimentDesign).

#### XML overview ####

The Scenario files are written in [Extensible Markup Language (XML)](http://en.wikipedia.org/wiki/XML).
If you are not familiar with XML, consult the [XML basics](ScenarioXML) page.) Copy one of the `scenario.xml` documents from the snippet library linked above (e.g. [v32](https://github.com/SwissTPH/openmalaria.snippets/blob/master/v32/scenario.xml)). It should have this layout:

```xml
<?xml version="1.0" encoding="UTF-8" standalone="no"?>
<om:scenario name="example" ...>
  <demography .../>
  <monitoring .../>
  <interventions .../>
  <healthSystem .../>
  <entomology .../>
  <parasiteGenetics .../> <!-- only in v33+ when modeling drug resistance -->
  <diagnostics .../> <!-- only in v33+ and not required -->
  <pharmacology .../> <!-- only needed when modeling drugs with 1-day time-step models -->
  <model>
    <ModelOptions .../>
    <clinical .../>
    <human .../>
    <parameters interval="5" iseed="0" latentp="3">
      ...
    </parameters>
  </model>
</om:scenario>
```

Most of the details are not shown here. It should be noted that `model/parameters/interval` is the time step (in days) to be used; only 1 and 5 are supported and each implies further restrictions on which models can be used. Further, `model/parameters/iseed` is the seed used to initialise the psuedo-random number generator; usually this should be different for each scenario in an experiment and a prime number.

The XML input file describes:

  * Fixed model parameters, usually derived from some study or a model fitting run. To some extent parameters may be adapted to local situations but many parameters are fairly broad in applicability (e.g. to _P. falciparum_ or _Anopheles Gambiae_)
  * Local transmission data
  * Local health system data
  * Local interventions — e.g. changes to the health system, net deployment campaigns, larviciding interventions
  * Monitoring configuration — what data is returned, how it is categorised and when surveys are collected

The [automatically generated schema documentation](GeneratedSchemaDocIndex) for each version of **OpenMalaria** provides a full description of the syntax for the scenario files.  The key to the syntax of this document is: 

Key:
```
    abc             one and only one instance of this element/attribute is required
  [ def ]           optional (zero or one element/attribut may be present)
  ( ghi )*          any number (zero, one or more elements/attribute(s)) may be present
  ( jkl )+          at least one element/attribute must be present
  ( mno ){2,inf}    two or more occurrences are required
```
where the letters abcdefghijklmno represent the name of the XML element or attribute. 

### Time line ###

OpenMalaria can simulate a steady-state of malaria transmission (with or without health system coverage), followed by one or more interventions and monitoring over a follow-up period. It is less good at simulating low levels of transmission and when historical transmission does not follow some consistent seasonal pattern.

Simulations have essentially two phases: a **warm-up phase** which is used to initialise human-immunity models (by simulating a whole lifespan of transmission) as well as transmission models, and an **intervention phase** during which interventions may be deployed and the results monitored. OpenMalaria automatically handles the warm-up phase, while events in the intervention phase are determined by configuration of interventions and monitoring surveys. [More details on time...](ModelTimeUpdates)

#### Snippets ####

A [library of XML snippets](snippets) contains templates and parameters useful in creating scenarios.

The following pages describe the models used and the way to configure them via the XML:

  * [Demography model](ModelDemography): configuration of population size and age distribution
  * [Monitoring](Monitoring): configuration of the output.
  * [Interventions](ModelInterventions): Enact some change in the simulation (e.g. administering vaccines, deploying bed nets or changing the health system). Also some "pseudo interventions" such recruit cohort members or uninfecting vectors.
  * [Health system](ScenarioHealthSystem): configures treatment seeking behaviour, diagnosis and delivery, as well as some health outcomes. 
  * [Transmission model](ModelTransmission): configures the model of the vector(s) carrying infections.
  * [Pharmacology data](ScenarioPharmacology): library of drug model parameters for use in simulation of antimalarial drugs.
  * [Model](ScenarioDesign#within-host-models)

### Within-host models ###

## Model of Natural History ##

The `model` element of he scenario file defines the model of the natural history of an individual malaria infection. A critical element here is the `parameters` element which has an `interval="5"` attribute; this specifies the length (in days) of the fundamental time-step of the simulator. Some models of natural history work on a 5-day time-step, and some on a 1-day time-step (which has extra capabilities but results in a more complex and slower model). Note that several other parts of the configuration are entered using units of the length of a time-step.

The main choices to make with regards to the model to use is the [within-host / infection model](ModelWithinHost#asexual-infection-models):
  * "Descriptive" model: 5-day time-step; several parameterizations have been fit for this model
  * "Empirical" model: 1-day time-step; currently has not been parameterized
  * Molineaux model: 1-day time-step; parameter fitting is currently in progress

This will also determine which [clinical / health system model](ModelClinical) may be used:
  * 5-day timestep model with simple cure/fail response to treatment and immediately determined clinical outcome
  * 1-day timestep model: treatments use full PKPD modelling with a daily effect on parasite densities; clinical outcome determined by both the parasite density and clinical decisions

After selecting the within-host model to use, an appropriate `<model>...</model>` element should be copied. Note that while the sub-elements of `model` (in particular `ModelOptions`) _can_ be changed, in theory they have an effect on the optimal paramerization(s), so changing them would result in an invalid model.

The `model` element also includes data for some [small human-related models](ModelHumanMisc).

Our standard set of 14 parameterisations for the 5-day timestep can be downloaded from the link below (models-VER-5-day.7z where VER is the [schema version](Changelog)). There are some example experiments listed alongside. You will need a [7-zip archive program](http://7-zip.org/).

https://github.com/SwissTPH/openmalaria.svn-archive/tree/master/download/experiments

The `pharmacology` element is only required when a 1-day time-step is used, and is essentially a library of parameters for the drug model. It should therefore not need to be edited (just copied from a source).

# Overview #

## Simulation time and phases ##

The OpenMalaria simulator uses discrete time step updates of one and/or five days, resulting in 365 or 73 steps per year.

Prior to simulating the outcomes of an intervention or steady-state scenario in what we term the **intervention phase**, the code runs through a **warm-up phase**.

[More on time...](ModelTimeUpdates)

## Model diagrams ##

The diagram below gives a high-level view of the processes abstracted into a model. All model-specific behaviour is abstracted into one block, or model component. More detailed graphs restricted to
the components of interest are available on some of the sub-model pages.

Color key: green arrows increase a quantity, red arrows decrease a quantity. Shape key: oval
nodes are processes affecting something, boxes surround models, and hexagonal nodes are
quantities without a process in view of the diagram.

### Population-oriented views ###

Some perspectives for looking at model processes are those of [human population](ModelDemography) processes or of [mosquito population](ModelTransmission#vector-transmission) processes.

### Infection cycle ###

A common perspective is that of the malarial infection cycle. The following graph shows the cycle assumed by the model. Blood-stage parasite densities are
one of the most important aspects here. The effects of interventions are not shown.

![img/graphs/infection-cycle.png](img/graphs/infection-cycle.png)


# Introduction #

The main input to the simulator is an [XML](http://www.w3schools.com/xml/default.asp) file generally called `scenario.xml` (though it may be named something different if the `--scenario FILE` command-line option is passed to OpenMalaria). The XML file has several sections corresponding to specific model blocks.   If you are new to XML, there is a nice tutorial of the XSD schema  [here](http://www.w3schools.com/schema/default.asp). You can view our base scenario [here](https://github.com/SwissTPH/openmalaria/commits/master/schema/scenario.xsd).


## Scope of documentation ##

This documentation is intended to aid individuals modifying existing scenario files, either by hand or with the scenario editor currently under development.

## Contents ##



# Scenario element: `scenario` #

The primary element in the file is called "scenario" (this encapsulates everything else in the file, except the XML header line).

It has the following attributes:

| attribute         | data type | purpose                                         |
|:------------------|:----------|:------------------------------------------------|
| schemaVersion     | int       | Version of XSD schema to use; should correspond to one of the `scenario_VER.xsd` files in [test](https://github.com/SwissTPH/openmalaria/tree/master/test) |
| analysisNo        | int       |                                                 |
| name              | string    | user-friendly name for the scenario             |
| wuID              | int       | BOINC workunit number (automatically set when needed) |
| assimMode         | 0 or 1    | removes 3 columns from output.txt for BOINC usage (use 0 for local scenarios) |

## Demography element: `demography` ##

Describes the population size and age structure. Most of our scenarios use the same age-structure data from Ifakara, Tanzania. Adjusting the population size is useful, since it has a major impact on run-time and stochasticity of results (1000-100000 individuals are often used in experiments; testing scenarios often use less).

## Monitoring element: `monitoring` ##

The `monitoring` element is used to describe two types of output: continuous (or at least regular) reporting of single values, and survey data, which may be irregular and is usually sub-divided by age-group or another differentiator.

### Measures: `continuous`, `SurveyOptions` ###

The `continuous` and `SurveyOptions` elements describe which outputs to enable for the two outputs, using a list of sub-elements of the form `<option name="NAME" value="true"/>`; lists of valid options are below.

[Tables of continuous and survey measures.](XmlMonitoring)

### Continuous reporting: `continuous` ###

Continuous reporting, when enabled (a `continuous` element is described and `period` is positive), outputs data every `period` days (`period` is an attribute of the `continuous` element).

This output normally starts from the beginning of the intervention period, but for diagnostic purposes it can be enabled from the beginning of initialization by including a `duringInit="true"` attribute. This has two additional side effects: an extra column, `simulation time`, is output as the first column, and where `period` is greater than the length of a timestep, reporting (during intervention period) may happen on different timesteps.

### Surveys: `surveys`, `ageGroup` ###

The `surveys` element has a list of `surveyTime` sub-elements, each with the timestep of a survey, starting from 0, the start of the intervention period (numbers match timesteps at which interventions can be deployed). A survey at time `x` takes place at the beginning of that timestep, so, for example, if the first survey has time 73 with a 5-day timestep, it covers exactly the first year of the intervention period.

Timestep 0 will always correspond to the first of January (up to 5th Jan with a 5-day timestep), except that, prior to schema 22, when the `maximumAgeYrs` attribute of `demography` was not a whole number of years timestep values may well have been offset. Years are always modelled as 365 days long, hence `(n * 365 / days_per_timestep)` is always the beginning of the n-th year of the intervention period (excepting above offset).

Note: The largest `surveyTime` sub-element value determines the length of the intervention period (and thus the number of post-warmup time steps that the simulation will run; see [Model Time Updates.](ModelTimeUpdates)).

The `ageGroup` element contains a list of `group` sub-elements, each of which has an `upperbound` attribute. These (and the `lowerbound` attribute of `ageGroup`) define the age-groups which reports are divided into. The age-group specified in output data is the index within these groups, ordered by age (youngest to oldest), with the first age-group having index `1`.

## Deployment of interventions: `interventions` ##

The `interventions` element is organized informally into three sections, first descriptions of interventions (without associating times), second continuous interventions, and third timed interventions.

### Descriptions ###

Intervention descriptions are, at this time, all direct sub-elements of `interventions` and not some other element.

The `MDADescription` element is only required when using _Mass Drug Administration_ interventions on a one-day timestep. It can then take a `schedule` sub-element describing a treatment dose or schedule taken by individuals covered by the administration campaign. There are currently no adherence/dose size/quality effects varying this; i.e. individuals either are not covered by the campaign and receive nothing or are and receive the full schedule.

The `vaccineDescription` element describes vaccines.

The `iptiDescription` describes _Intermittent Preventive Treatment for Infants_ . One important point: including this element also enables the IPT drug/within-host model, which adds a protective effect to every treatment. (This behaviour could be changed in the future to use a separate model-option switch.)

The `anopheles` element, if used, should be listed for each mosquito species (using the `mosquito` attribute to associate with one of the mosquito species specified in entomological data). Each may contain descriptions for _Insecticide Treated Net_ (`ITNDescription`), _Indoor Residual Spraying_ (`IRSDescription`) and a mosquito repellant (`VADescription` — _Vector Availability_) intervention. Theses have sub-elements describing a parameter as a Weibull decay curve. All three have a `deterrency` parameter; additionally `ITNDescription` has `preprandialKillingEffect` and `postprandialKillingEffect` (chance of killing a mosquito before or after feeding) and `IRSDescription` has `killingEffect` (chance of killing mosquito while resting) parameters.

### Continuous: `continuous` ###

Interventions with continuous deployment are described by a `continuous` element. This accepts sub-elements `vaccine`, `ITN` and `ipti` (see descriptions above); these may occur more than once. (They must be listed in order of type; that is all `vaccine` elements before any `ITN` elements, etc.) Each has the same type with the following attributes:

| `targetAgeYrs` | Intervention has a chance of being given to the human at this exact point of age. |
|:---------------|:----------------------------------------------------------------------------------|
| `coverage` | Chance of human recieving intervention at given point of age. |
| `begin` | First timestep at which this item becomes active (defaults to 0, the start of the intervention period). |
| `end` | First timestep at which this item becomes deactive (defaults to the maximum value for an int, 2<sup>31</sup>-1). |

Multiple elements may be used for each intervention, e.g. to administer at several time points or make the intervention active for multiple independant time periods (if end-time = begin-time for two items, they meet with no overlap).

### Timed: `timed` ###

Timed interventions correspond to mass deployment at a specific time point. The `timed` element accepts a list of `intervention` sub-elements, each of which describes interventions occuring at a time specified by its `time` attribute. The following interventions may occur (and should be listed in this order within each `intervention`):

| `changeHS` | Replaces the current health-system description with a new one. Must be a complete description of the health system (contain an `ImmediateOutcomes` or `EventScheduler` element, and a `CFR` element, as with the usual `healthSystem` element) |
|:-----------|:-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| `changeEIR` | Replaces EIR data with new, daily, data described here. Data must be sufficient to last until the end of the simulation. |
| `importedInfectionsPerThousandHosts` | Not an intervention, but deployed the same way: a floating-point number describing the chance each individual recieves an infection (hence number introduced is unlikely to be exactly the number specified) |
| `MDA` | Mass drug administration (clears infections directly for models with a 5-day timestep and administers drugs for models with a 1-day timestep) |
| `vaccinate` | Mass vaccination campaign |
| `ITN` | Mass ITN-deployment |
| `IRS` | IRS spray round |
| `VectorAvailability` (VectorDeterrent) | Mass mosquito-repellent deployment (e.g. house spraying) |
| `ipti` | Mass IPTi campaign |
| `larviciding` | Mosquito emergence-rate reduction intervention. Has an `anopheles` sub-element for each mosquito sub-species, containing the attributes: `mosquito` (name of sub-species), `effectiveness` (proportional reduction in mosquito emergence), `duration` (number of days the intervention is effective for). |

The `MDA` through to `ipti` interventions above are all mass deployment. Each has its deployment described by the following attributes: `maxAge` and `minAge` describe the age-range applicable in years (optional; they default to 100 and 0 respectively), and `coverage` specifies the chance that each individual receives the intervention.

## Drug parameters: `drug` ##

This describes PK and PD parameters of drugs. In the future initial levels of resistance need to be described (in fact, these are to some extent now, but the schema for entering this data may change). For now, just copy this section from another scenario which describes the desired drugs.

## Model parameters: `model` ##

Finally, `scenario` contains a `model` element, grouping some of the data describing the "model" together.

### `ModelOptions` ###

The `ModelOptions` sub-element is a list of binary options, in the same format as `SurveyOptions` (except here, bug-fix options default to true if not specified, while the rest still default to false). The available options are:



&lt;placeholder&gt;



(For now, see [ModelOptions.hpp](https://github.com/SwissTPH/openmalaria/blob/master/model/util/ModelOptions.h).)

### `clinical` ###

The `clinical` element currently simply has a `healthSystemMemory` attribute: if, when a sickness bout occurs, the previous episode was less than or equal to this many time-steps ago, the new bout is considered a second case (second-line treatment may be used and the two bouts will likely be reported as a single episode). The `healthSystemMemory` is defined in time steps. In the 5 day model, a value of 6 corresponds to 35 days (_not the 30 days previously claimed_).

(The main health-system description is [above](XmlScenario#health-system).)

### `parameters` ###

The `parameters` element describes a list of parameters which are fitted. Usually, one can just copy this section from an _appropriate_ scenario. Varying the length of the timestep or changing several of the model's options will affect the ideal values of these parameters. Ideally we should make a list of all fit parameter sets, together with the conditions under which they are valid, publically available somewhere.

A list of which parameters may be specified can be found here: [Parameters.h](https://github.com/SwissTPH/openmalaria/blob/master/model/Parameters.h) (the numbers, rather than names, are used to specify each parameter in scenario files).

This element also contains some attributes (placed _here_ for historical reasons):

  * `interval` — number of days in a time-step
  * `iseed` — number to seed random-number-generator with
  * `delta` — unused and removed in schema version 19
  * `latentp` — number of timesteps by which blood-stage infection is delayed from biting
