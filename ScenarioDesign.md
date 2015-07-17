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

