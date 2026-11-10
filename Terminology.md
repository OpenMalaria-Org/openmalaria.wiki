Some of the terminology used by **OpenMalaria** project is quite specific. A quick browse through the glossary below is recommended.

# Glossary / Index #

| [A-B](Terminology#a-b) | [C](Terminology#c) | [D-F](Terminology#d-f) | [G-J](Terminology#g-j) | [K-M](Terminology#k-m) | [N-R](Terminology#n-r) | [S](Terminology#s) | [T-Z](Terminology#t-z) |

### <a name="a-b"/> [A-B](Terminology#a-b) ([back to top](Terminology#glossary--index))

##### Applying OpenMalaria to field sites

[See this article](Application-to-specific-geographic-settings).

##### Arm

Each sweep must have one or (usually) more values for each of its factors. An **arm** is one value for one sweep (one value for one parameter)

##### Bout

A "bout of sickness" describes a fever, malarial or otherwise, or period of severe illness, usually lasting no more than five days.

##### Building OpenMalaria

[The process of converting source code to binary code that a CPU can run](BuildingOpenMalaria) (also known as compiling).

### <a name="c"/> [C](Terminology#c) ([back to top](Terminology#glossary--index))

##### Case fatality rate

Death rates among severe malaria patients. [More details](ScenarioHealthSystem#case-fatality-rates-and-sequelae-rates).

##### Case management

Model of patient treatment and treatment outcomes (recovery, death, sequelae). [More details](ScenarioHealthSystem#case-management).

There are two models for this, with three total variants:

*   [Five day model](ScenarioHealthSystem#five-day-timestep-decision-tree). [`ImmediateOutcomes` implementation](ScenarioHealthSystem#immediateoutcomes-case-management-model), [`DecisionTree5Day` implementation](ScenarioHealthSystem#decisiontree5day-programmable-model)
*   [One day model](ScenarioHealthSystem#one-day-timestep-decision-tree). [`EventScheduler` implementation](ScenarioHealthSystem#1-day-timestep-eventscheduler)

##### Change health system

An intervention to change health system parameters. See [here](ScenarioHealthSystem#change-health-system).

##### Change-log

[A list of the primary changes between OpenMalaria versions can be found here](Changelog).

##### Clinical

Encompasses anything related to [case management](Terminology#case-management), [pathogenesis](Terminology#pathogenesis) and [case outcomes](). [See this page](ModelClinical).

##### Code

See [this page for information about the OpenMalaria code](https://github.com/OpenMalaria-Org/openmalaria).

##### Cohort

A **cohort** is a sub-population which can be monitored separately and can used to target intervention deployment. [See sub-populations](ModelDemography#subpopulations).

##### Component

The simulator is divided up into several **components**: e.g. within-host, transmission, health-system. From a computing perspective these may be called *interfaces*.

##### Costing

Determination of (financial) costs associated with deploying an intervention. This is calculated outside OpenMalaria. [Some information](ScenarioHealthSystem)

### <a name="d-f"/> [D-F](Terminology#d-f) ([back to top](Terminology#glossary--index))

##### Decay functions

This is a module of code used to parameterise the decay of many intervention effects. [Documentation](ModelDecayFunctions).

##### Demography

A description of the ages and gender ratio of the simulated human population from which simulated individuals will be drawn. [More ...](ModelDemography)

##### Diagnostic

A test used to determine whether a person is infected [with a *Plasmodium* parasite]. Can be used in case-management, screen-and-treat interventions and monitoring. [More on this page](ScenarioHealthSystem#diagnostics).

##### EIR

**Entomological Inoculation Rate** — measured as the number of infectious mosquito bytes received by a typical unprotected adult human in one year. See [specifying transmission](ScenarioTransmission#specifying-transmission-in-the-vector-model).

##### Entomology

The study of insects. Within OpenMalaria, this means mosquitoes. Sometimes *entomology* is used as a pseudonym for [transmission](Terminology#transmission). Also see [Mosquito Population Dynamics](ModelMosqPopDynamics).

##### Episode

The health-system's reporting unit; only one malaria **episode** is possible in a 30-day period. Therefore, each bout is either considered the start of a new episode, or, if it occurs within 30 days of a previous bout, part of the same episode. Thus, at least in low transmission settings, an episode should roughly correspond to one malaria infection (which can cause multiple bouts). An episode's severity (non-malarial, malarial or severe) is considered to be that of its worst bout.

##### Event

In clinical models, an occurrence without measurable duration. This can be a bout in the five-day time step model since the whole bout occurs on a single time step, but in the one-day time step model an event is strictly a state-change.

##### Experiment

Largely synonymous with a study, an **experiment** has a base scenario with one or more factors which vary (the factors being sweeps). A complete experiment description includes all sweeps and all arms of each sweep, together with the scenarios generated by selecting combinations of arms, and the results produced. Each scenario is generated by choosing one arm for each sweep in the experiment.

[Article on experiment design](ExperimentDesign).

##### Full factorial design

A **full factorial** experiment is one where all possible scenarios are generated: all combinations of one arm per sweep are used.

### <a name="g-j"/> [G-J](Terminology#g-j) ([back to top](Terminology#glossary--index))

##### Generated (schema) documentation

[Wiki pages generated from the internal documentation](https://openmalaria-org.github.io/openmalaria/schema-latest.html) in the [schema](Terminology#schema).

##### Health system memory

The pre-determined, fixed period of time, currently set at 30 days, during which all bouts of illness are considered to be related to the same infection. The **health system memory** has implications for reporting and for treatment practices.

##### Implementation

Each *component* needs at least one **implementation**, describing how the relevent processes are simulated. Logically, these can also be called *models*.

##### Installation

[Help on installing the OpenMalaria simulator](UserGuide).

##### Intervention period

The final [phase](ModelTimeUpdates#simulation-phases) of the simulation during which interventions may be deployed and monitoring happens. [See here](ModelTimeUpdates#intervention-period).

##### Intervention

During the a simulation of a *scenario*, some type of **intervention** may be used, usually with the aim of reducing malaria transmission, prevalence, clinical manifestations or costs. These *interventions* may be deployed at a point in time (**timed** mode), whenever humans reach a certain age (**continuous** mode), or as part of *treatment*. See:

*   [Preventive interventions](ModelInterventions#preventive-interventions) (IRS, screen-and-treat, larviciding, etc.)
*   [Pseudo interventions](ModelIntervMisc#pseudo-interventions) (import infections, change EIR, etc.)

Case management and treatment is also an intervention in the sense that it intervenes on the natural state of the system, but also not an intervention in that it may already be present in the initial state of the modelled system (however, *changing* CM/treatment is still an intervention). Much of the model code is written with the latter convention.

### <a name="k-m"/> [K-M](Terminology#k-m) ([back to top](Terminology#glossary--index))

##### LiveGraph

LiveGraph is a tool which can be used to visualise live outputs of running simulations via [continuous monitoring](Monitoring#continuous).

##### Model

The **OpenMalaria** simulator platform supports several **models**: each is a selection of options (including a choice of *implementations*) defining how *scenarios* are simulated. 

In the past, both *components* and *implementations* have been referred to as **models**.

##### Monitoring

The component of OpenMalaria responsible for [surveys](Terminology#survey) and tracking events such as treatment seeking and intervention deployment. [See here](Monitoring) or, [for configuration options, here](MonitoringOptions)

### <a name="n-r"/> [N-R](Terminology#n-r) ([back to top](Terminology#glossary--index))

##### Non-malarial fever

A febrile illness, accompanied or not by parasites in the blood, which is not caused by malaria parasites.

##### OpenMalaria

**OpenMalaria** is the name of the C++ project and is the implementation of our simulator; i.e. the source code on this website.

##### Output

See [here for documentation of output file format](MonitoringOutput).

##### Pathogenesis

A model in OpenMalaria determining, at each time point when a human is otherwise healthy, whether the individual becomes sick and whether this sickness is classified as "uncomplicated" or "severe". [See this page](ModelClinical#pathogenesis).

##### Parameterization

Each *model* has several parameters. A choice of values for each of these parameters leads to a **parameterization** of a *model*. We usually use a fitting process involving several *scenarios* modelling field trials in order to find an optimal parameterizations.

##### Pharmacology

In OpenMalaria, [**pharmacology**](ScenarioPharmacology) concerns [models of drug absorption and action](ScenarioPharmacology#antimalarial-drug-modelling) within the body ([parameterising](ScenarioPharmacology#explicit-pharmacokinetic-and-pharmacodynamic-pkpd-models)), [drug resistance and parasite genotypes](DrugResistanceGenotypes) and [treatment doses and schedules](ScenarioPharmacology#treatment-schedules).

##### Phase

The simulation is divided into several **phases**: warm-up, transmission stabilisation and intervention deployment. [More ...](ModelTimeUpdates#simulation-phases)

##### `plotResult.py`

A script which allows some simple visualisations of one or a few scenario output files to be rapidly produced (useful for quickly checking a couple of outputs but not for full analysis). [See here](UtilsRunScripts#plotresultpy).

##### Publications

[This page lists publications made regarding OpenMalaria models or their applications](References).

##### Running simulations

See [this page for help on running simulations](UserGuide) and [this page for more instructions](UtilsRunScripts).

##### `run.py`

A script used to run OpenMalaria's test scenarios (and potentially other simulations). See [this page](UtilsRunScripts#runpy).

### <a name="s"/> [S](Terminology#s) ([back to top](Terminology#glossary--index))

##### Scenario

A scenario is a single simulation run by the model.  Encoded in XML, the [**scenario** file](ScenarioDesign) includes a description of what exactly **OpenMalaria** should simulate: the *model* and  its *parameterization*, the *demographic_setting*, *interventions* applied, and information about the healthsystem, if relevant to the *study*.

##### Schema

OpenMalaria simulations are described in an [XML](Terminology#xml) document. XML supports a schema format, **XSD**, describing what content is allowed in XML files. Schema files for released versions are named after the version, e.g. `scenario_35.xsd`. These "release versions" are generated from several smaller schema files, starting with [`schema/scenario.xsd`](https://github.com/OpenMalaria-org/openmalaria/blob/master/schema/scenario.xsd).

The schema serves several purposes:

*   Allows generation of C++ code to read XML files via [Code Synthesis's XSD](http://www.codesynthesis.com/products/xsd/)
*   Documents what is allowed in XML scenario files without requiring reading the C++ code (however, there are a few additional restrictions enforced by the C++ code which cannot be enforced in the XSD schema)
*   Houses user-facing documentation (see [generated documentation](Terminology#generated-schema-documentation))

##### Schema translator

A tool previously used to [update XML files to a more recent OpenMalaria version](SchemaUpdateGuide).

##### Seed

In stochastic modeling, we have a bit of conundrum, we need to be able to generate a random sequence but we also need to be able to reproduce our results in order to test them.  In order to achieve both goals simultaneously, we must declare the starting point for the (pseudo-) random number generator when it is called. This starting point, or **seed** is generally a positive integer. If no seed is given, the simulator will take the initial value from the computer's cpu clock - the simulation would run, but we would not be able to repeat it. Additionally, when we say that an experiment was run with 5 **seeds**, we mean that each scenario was run 5 times, each time with a different random seed.

##### Severe malaria

Clinical malaria illness that is life-threatening if left untreated.

##### Snippet library

There has been some effort put into collecting "template" *snippets* of XML to ease writing new XML files. See [this page](https://github.com/SwissTPH/openmalaria.snippets).

##### Study

A simulation **study** comprises a set of scenarios used to make a specific set of comparisons between settings or interventions.  A field **study** is conducted on location with real patients. Results from field studies are used to parameterize models.

##### Survey

A monitoring "event" which reports on the state of the simulation (e.g. number of infected humans) and statistics accumulated since the last reporting "event" (e.g. number of fevers). See [here for a description](Monitoring#surveys) or [here for a list of measures available](MonitoringOptions#survey-measures).

##### Sweep

A **sweep** is one factor (parameter) which varies in an experiment.

### <a name="t-z"/> [T-Z](Terminology#t-z) ([back to top](Terminology#glossary--index))

##### Time step

Sometimes referred to as **timestep** or **time-step**, this refers to the discrete time intervals used in the simulation. Existing models use a time step 1, 2 or 5 days long. Many parts of the XML support a unit suffix — e.g. `10d` (days) or `2t` (steps). See [more on time steps](ModelTimeUpdates), [especially here](ModelTimeUpdates#time-steps).

##### Transmission

Transfer of a parasite from one host (usually a human in our context) to another. [Documentation of our models](ScenarioTransmission).

##### Treatment

Certain parts of the code require a precise definition of what is considered *treatment* (this affects reporting and what is considered a second-line case). We define treatment as occurring during case management when:

Severe cases: when the patient visits hospital (irrespective of outcome).

Uncomplicated cases, using the `DecisionTree5Day` code: when any of the following happens

*   "treatment failure" is selected as the case management outcome
*   "simple treatment" is used to clear blood-stage parasites (but not otherwise, if the only action is to liver stages)
*   PK/PD treatment is administered (even if the treatment schedule happens to be empty)
*   any intervention (or pseudo-intervention) is deployed to the patient (irrespective of what kind of intervention this is)

Uncomplicated cases, using the `ImmediateOutcomes` code: when all of:

*   the patient seeks treatment
*   and the patient access any provider (including self treatment if the case is first-line)
*   and, if diagnostics are used for UC treatment seeking, the diagnostic returns positive for infection

(1-day / `EventScheduler` should be similar to `DecisionTree5Day`, but the code needs checking.)

##### Treatment action

The action of treatment: usually administration of a drug, but may include other interventions such as distribution of bed-nets. [More details](ScenarioHealthSystem#treatment-actions).

##### Within-Host models

These are models of parasite replication (and thus density) within humans. [See this page](ModelWithinHost).

##### XML

A data storage format defined by the World Wide Web Consortium (W3C), which is used to describe OpenMalaria scenarios. [XML basics](https://www.w3.org/TR/REC-xml/).

##### XSD

See [schema](Terminology#schema).