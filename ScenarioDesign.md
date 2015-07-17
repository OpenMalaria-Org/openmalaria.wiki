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
## Scenario files ##

Each **OpenMalaria** simulation is described by a file in Extended Markup Language (XML) specifying the parameters and models to be used. These files have a modular structure with the following main subsections:
[human demography](ModelDemography), [transmission models and entomology](ScenarioTransmission), [parasite dynamics within humans](ModelWithinHost), [clinical (illness) models](ModelClinical), [interventions](ModelInterventions), and [monitoring systems](Monitoring).

Constructing scenario files from scratch can be challenging: pre-existing [test scenarios](UtilsRunning#test-scenarios) and [XML snippets](snippets) should be used as templates for any specific application. 

### Test scenarios ###

OpenMalaria comes with several [test scenarios](https://github.com/SwissTPH/openmalaria/tree/master/test) which can be used both as template scenarios and to check that OpenMalaria is working as usual.  If you have downloaded the binary from the [binary archive](https://github.com/SwissTPH/openmalaria/releases/tag/binary-archive) then you have also downloaded a folder of these tests. **Note that the test scenarios include many non-default options which will mostly need to be removed if the XML is used a template for simulating malaria in the real world**. The [centre scenario](http://www.malariajournal.com/content/supplementary/1475-2875-11-20-s1.xml) from [Briët et al., 2012](http://www.malariajournal.com/content/11/1/20) is a good starting point. The construction of a complete scenario file then entails checking that the correct XML code is included for each module of the program as listed [above](UtilsRunning#scenario-files). 

If you have built OpenMalaria from source, all of its test scenarios can be run via the `RUN_TESTS` build target (IDEs), by running `make test`, with `ctest`, or with custom settings via the `test/run.py` script. These tools are mostly aimed at testing the OpenMalaria executable and are [documented on the BuildSystem page](BuildSystem#running-the-tests).

### Editing Scenario XML files and scripts ###

Scripts and XML Format configuration files can be edited by a text editor.  We recommend the following approaches:

  * [Windows](UtilsWindows) — a convenient text editor, and archive tool
  * For MacOSX — handles archives fine but not necessarily XML files; dashcode (presumably part of [xcode](http://developer.apple.com/tools/xcode/)) can edit XML files but struggles with scripts. There are a number of other MacOSX editors [search for one](http://www.google.com/search?q=macosx+text+editor)
  * [run.py script](UtilsRunScripts#runpy) — sometimes useful for running test scenarios
  * [plotResult.py script](UtilsRunScripts#plotresultpy) — provides a quick way to plot outputs from one or a small number of scenarios

### Command line options of **OpenMalaria** ###

In addition to the normal usage of **OpenMalaria** (i.e. the --scenario Option), other options are available.  The current set of such options can be viewed by running the --help option.  The following lists the options available with version 33.

```
./openMalaria -h
OpenMalaria simulator of malaria epidemiology and control, schema version 33
(oldest compatible: 32). For more information, see
http://code.google.com/p/openmalaria/

OpenMalaria is copyright © 2005-2010 Swiss Tropical Institute and Liverpool
School Of Tropical Medicine.
OpenMalaria comes with ABSOLUTELY NO WARRANTY. This is free software, and you
are welcome to redistribute it under certain conditions. See the file COPYING
or http://www.gnu.org/licenses/gpl-2.0.html for details of warranty or terms of
redistribution.

Usage: ./openMalaria [options]

Options:
 -p --resource-path     Path to look up input resources with relative URLs (defaults to
                        working directory). Not used for output files.
 -s --scenario file.xml Uses file.xml as the scenario. If not given, scenario.xml is used.
                        If path is relative (doesn't start '/'), --resource-path is used.
 -o --output file.txt   Uses file.txt as output file name. If not given, output.txt is used.
    --ctsout file.txt   Uses file.txt as ctsout file name. If not given, ctsout.txt is used.
 -n --name NAME         Equivalent to --scenario scenarioNAME.xml --output outputNAME.txt \
                        --ctsout ctsoutNAME.txt
    --validate-only     Initialise and validate scenario, but don't run simulation.
    --deprecation-warnings
                        Warn about the use of features deemed error-prone and where
                        more flexible alternatives are available.

Debugging options:
 -m --print-model       Print all model options with a non-default value and exit.
    --print-EIR         Print the annual EIR (of each species in vector mode) and exit.
    --print-interventions                      
                        Print intervention deployment details and exit.
    --sample-interpolations
                        Output samples of all used age-group data according to active
                        interpolation method and exit.
    --checkpoint=t      Forces a checkpoint a simulation time t (time steps). May
                        be specified more than once. Overrides --checkpoint option.
 -c --checkpoint        Forces a checkpoint during each simulation
                        period, exiting after completing each
                        checkpoint. Doesn't require BOINC to do the checkpointing.
 -d --checkpoint-duplicates
                        Write a checkpoint immediately after reading, which should be
                        identical to that read.
    --compress-checkpoints=boolean
                        Set checkpoint compression on or off. Default is on.
    --debug-vector-fitting
                        Show details of vector-parameter fitting. The fitting methods used
                        aren't guaranteed to work. If they don't, this output should help
                        work out why.
 -v --version           Display the current schema version of OpenMalaria.
 -h --help              Print this message.

Printed help; exiting...
```

