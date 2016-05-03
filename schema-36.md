Generated schema 36 documentation
=================================
This page is automatically generated from the following schema file: `scenario_36.xsd`.
I recommend against editing it because edits will likely be lost later.

Key:
```
    abc             required (one)
  [ def ]           optional (zero or one)
  ( ghi )*          any number (zero or more)
  ( jkl )+          at least one
  ( mno ){2,inf}    two or more occurrences
```


<a name="elt-scenario"></a> Scenario
====================================
→ [scenario](#elt-scenario)

```xml
<scenario
    schemaVersion=int
  [ analysisNo=int ]
    name=string
  [ wuID=int ]
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xmlns:om="http://openmalaria.org/schema/scenario_36"
    xsi:schemaLocation="http://openmalaria.org/schema/scenario_36 scenario_36.xsd"
  >
IN ANY ORDER:
|   <demography ... /> 
|   <monitoring ... /> 
|   <interventions ... /> 
|   <healthSystem ... /> 
|   <entomology ... /> 
| [ <parasiteGenetics ... /> ]
| [ <pharmacology ... /> ]
| [ <diagnostics ... /> ]
|   <model ... /> 
</scenario>
```
*   [demography](#elt-demography)
*   [monitoring](#elt-monitoring)
*   [interventions](#elt-interventions)
*   [healthSystem](#elt-healthSystem)
*   [entomology](#elt-entomology)
*   [parasiteGenetics](#elt-parasiteGenetics)
*   [pharmacology](#elt-pharmacology)
*   [diagnostics](#elt-diagnostics)
*   [model](#elt-model)

#### Documentation (element)
Description of scenario

### Attributes

#### Version of the xml schema
```xml
schemaVersion=int
```


Version of xml schema. If not equal to the current version
an error is thrown. Use SchemaTranslator to update xml files.


#### Reference number of the analysis
```xml
analysisNo=int
```
**Units:** Number
**Min:** 1
**Max:** 100000000


Unique identifier of scenario


#### Name of intervention
```xml
name=string
```


Name of intervention


#### Work unit identifier
```xml
wuID=int
```
**Units:** Number


Work unit ID. Obselete and no longer required.



<a name="elt-demography"></a> Human age distribution
====================================================
→ [scenario](#elt-scenario) → [demography](#elt-demography)

```xml
<demography
    name=string
    popSize=int
    maximumAgeYrs=double
  [ growthRate=double ]
  >
IN THIS ORDER:
|   <ageGroup ... /> 
</demography>
```
*   [ageGroup](#elt-ageGroup)

#### Documentation (element)

Description of demography


### Attributes

#### Name of demography data
```xml
name=string
```


Name of demography data


#### Population size
```xml
popSize=int
```
**Units:** Count
**Min:** 1
**Max:** 100000

Population size

#### Maximum age of simulated humans
```xml
maximumAgeYrs=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Maximum age of simulated humans in years


#### Growth rate of human population
```xml
growthRate=double
```
**Units:** Number
**Min:** 0
**Max:** 0


Growth rate of human population.
(we should be able to implement this with non-zero values)



<a name="elt-ageGroup"></a> Age groups
======================================
→ [scenario](#elt-scenario) → [demography](#elt-demography) → [ageGroup](#elt-ageGroup)

```xml
<ageGroup
    lowerbound=double
  >
IN THIS ORDER:
| ( <group ... /> )+
</ageGroup>
```
*   [group](#elt-group)

#### Documentation (element)

list of age groups included in demography


#### Documentation (type)

list of age groups included in demography or surveys


### Attributes

#### Lower bound of age group
```xml
lowerbound=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Lower bound of age group



<a name="elt-group"></a> group
==============================
→ [scenario](#elt-scenario) → [demography](#elt-demography) → [ageGroup](#elt-ageGroup) → [group](#elt-group)

```xml
<group
    poppercent=double
    upperbound=double
  />
```

### Attributes

#### Percentage in age group
```xml
poppercent=double
```
**Units:** Percentage
**Min:** 0
**Max:** 100


Percentage of human population in age group


#### Upper bound of age group
```xml
upperbound=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Upper bound of age group



<a name="elt-monitoring"></a> Measures to be reported
=====================================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring)

```xml
<monitoring
    name=string
  [ startDate=string ]
  >
IN THIS ORDER:
| [ <continuous ... /> ]
|   <SurveyOptions ... /> 
|   <surveys ... /> 
|   <ageGroup ... /> 
| [ <cohorts ... /> ]
</monitoring>
```
*   [continuous](#elt-continuous)
*   [SurveyOptions](#elt-SurveyOptions)
*   [surveys](#elt-surveys)
*   [ageGroup](#elt-ageGroup-2)
*   [cohorts](#elt-cohorts)

#### Documentation (element)

Description of surveys


### Attributes

#### Name of monitoring settings
```xml
name=string
```


Name of monitoring settings


#### Start of monitoring
```xml
startDate=string
```


An optional date for the start of monitoring. If given, dates may be
used to specify when other events (surveys, intervention deployments)
occur; alternately times relative to the start of the intervention
period may be used to specify event times.

Setting this to 1st January of some year might simplify usage of
dates, and putting the start a couple of years before the start of
intervention deployment (along with some extra surveys) may be useful
to check transmission stabilises to the expected pre-intervention
levels.

As an example, if this date is set to 2000-01-01, then the following
event times are equivalent (assuming 1t=5d):
15t, 75d, 0.2y, 2000-03-16.

Must be in the form YYYY-MM-DD, e.g. 2003-01-01.



<a name="elt-continuous"></a> continuous
========================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [continuous](#elt-continuous)

```xml
<continuous
    period=string
  [ duringInit=boolean ]
  >
IN THIS ORDER:
| ( <option ... /> )*
</continuous>
```
*   [option](#elt-option)

### Attributes

#### Delay between reports
```xml
period=string
```
**Units:** User defined (default: steps)


Delay between reports; typically one time step but can be
greater.

Can be specified in steps (e.g. 1t) or days (e.g. 5d).


#### During initialization
```xml
duringInit=boolean
```
**Units:** Days
**Min:** 1
**Max:** unbounded


Also output during initialization. By default this is
disabled (only intervention-period data is output). This
should not be used for predictions, but can be useful for
model validation.

In this mode, 'simulation time' is output as the first
column (in addition to 'timestep'), since 'timestep' is dis-
continuous across the start of the intervention period.



<a name="elt-option"></a> option
================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [continuous](#elt-continuous) → [option](#elt-option)

```xml
<option
    name=string
  [ value=boolean ] DEFAULT VALUE true
  />
```

### Attributes

#### Option name
```xml
name=string
```


Name of an option (monitoring measure or model option).


#### Indicator of whether option is required
```xml
value=boolean
```
**Default value:** true


Option on/off switch (true/false). Specifying value="true" is
the same as not specifying a value; specifying value="false"
explicitly turns the option off. If an option is not mentioned
at all, it is left at its default value (normally off, but
in a few cases, such as some bug-fix options, on).



<a name="elt-SurveyOptions"></a> Name of quantity
=================================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [SurveyOptions](#elt-SurveyOptions)

```xml
<SurveyOptions
  [ onlyNewEpisode=boolean ] DEFAULT VALUE false
  >
IN THIS ORDER:
| ( <option ... /> )*
</SurveyOptions>
```
*   [option](#elt-option-2)

#### Documentation (element)

List of all active survey options. See model/mon/OutputMeasures.h for a list of
supported outputs. Should also be on the wiki.


### Attributes

#### Report only for new cases
```xml
onlyNewEpisode=boolean
```
**Default value:** false


If set, some statistics exclude humans who have been treated in the
recent past (precisely, when the time of last treatment was before
the current step and no more than health-system-memory days/steps
ago).

This is a rough replacement for the REPORT_ONLY_AT_RISK option,
with one difference: the maximum age of treatment for
REPORT_ONLY_AT_RISK was fixed at 20 days.

Affected measures include (as of version 35):
nHost (0),
nInfect(1),
nExpectd (2),
nPatent (3),
sumLogPyrogenThres (4),
sumlogDens (5),
totalInfs (6),
totalPatentInf (8),
sumPyrogenThresh (10),
nSubPopRemovalFirstEvent (62),
sumAge (68),
nInfectByGenotype (69),
nPatentByGenotype (70),
logDensByGenotype (71),
nHostDrugConcNonZero (72),
sumLogDrugConcNonZero (73).



<a name="elt-option-2"></a> option
==================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [SurveyOptions](#elt-SurveyOptions) → [option](#elt-option-2)

```xml
<option
  [ outputNumber=int ]
  [ byAge=boolean ]
  [ byCohort=boolean ]
  [ bySpecies=boolean ]
  [ byGenotype=boolean ]
  [ byDrugType=boolean ]
  />
```

### Attributes

#### Number identifying measure in output
```xml
outputNumber=int
```


Number identifying this monitoring measure in the output
file (3rd column). Normally this is determined from the
measure, but it can be set manually, e.g. for when the same
measure is recorded twice (to accumulate across different
categories).


#### Report by age category
```xml
byAge=boolean
```


If true, the measure is reported for each age category. If
false, values are summed across all age categories and only
the sum reported. If not specified, separate categories
will be reported if the measure supports this.


#### Report by cohort
```xml
byCohort=boolean
```


If true, the measure is reported for each cohort separately.
If false, values are summed across all cohorts and only
the sum reported. If not specified, separate categories
will be reported if the measure supports this.


#### Report by mosquito species
```xml
bySpecies=boolean
```


If true, the measure is reported for each mosquito species
separately. If false, values are summed across all species
and only the sum reported. If not specified, separate
categories will be reported if the measure supports this.


#### Report by parasite genotype
```xml
byGenotype=boolean
```


If true, the measure is reported for each parasite genotype
separately. If false, values are summed across all genotypes
and only the sum reported. If not specified, separate
categories will be reported if the measure supports this.


#### Report by drug type
```xml
byDrugType=boolean
```


If true, the measure is reported for each drug type
separately. If false, values are summed across all drug types
and only the sum reported. If not specified, separate
categories will be reported if the measure supports this.



<a name="elt-surveys"></a> Survey times (time steps)
====================================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys)

```xml
<surveys
  [ detectionLimit=double ]
  [ diagnostic=string ]
  >
IN THIS ORDER:
| ( <surveyTime ... /> )+
</surveys>
```
*   [surveyTime](#elt-surveyTime)

#### Documentation (element)

List of survey times


### Attributes

#### Detection limit for parasitaemia
```xml
detectionLimit=double
```
**Units:** parasites/microlitre
**Min:** 0


Deprecated: limit above which a human's infection is reported
as patent.

Alternative: do not specify this; instead specify "diagnostic".


#### Name of monitoring diagnostic
```xml
diagnostic=string
```


Name of a parameterised diagnostic to use in surveys (see
scenario/diagnostics).



<a name="elt-surveyTime"></a> Survey time
=========================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys) → [surveyTime](#elt-surveyTime)

```xml
<surveyTime
  [ repeatStep=string ]
  [ repeatEnd=string ]
  [ reported=boolean ] DEFAULT VALUE true
  >
    string
</surveyTime>
```

#### Documentation (element)

Time of a survey. A report will be made for those measures
enabled under SurveyOptions. Reported data is either from the
moment the survey is done (immediate data) or is collected 
over the time since the previous survey, or in some cases
over a fixed time span (usually one year).

Times can be specified in time steps, starting from 0, or as
a date (see monitoring/startDate), or in days (e.g. 15d) or
years (e.g. 1y). Relative times mean the time since the start
of the intervention period, and must be non-negative (zero is
valid, but some measures, e.g. nUncomp, will be zero).

The simulation ends immediately after the last survey is taken.


### Attributes

#### Step of repetition
```xml
repeatStep=string
```
**Units:** User defined

See repeatEnd's documentation.

#### End of repetition (exclusive)
```xml
repeatEnd=string
```
**Units:** User defined


Either both repeatStep and repeatEnd should be present
or neither. If present, the survey is repeated every
repeatStep timesteps (i.e. if t0 is the initial time
and x is repeatStep, surveys are done at times t0,
t0+x, t0+2*x, ...), ending before repeatEnd
(final repetition is the one before repeatEnd).

Note that repeatEnd may be specified as a date but
repeatStep must be a duration (days, steps or years).


#### reported
```xml
reported=boolean
```
**Default value:** true

For normal surveys, reporting=true. If set false,
quantities are measured but not reported. The reason for doing this is
to update conditions set on reportable measures.

Multiple surveys may be given here for the same date, e.g. if using
"repeatStep" for both reporting and non-reporting surveys. These are
combined such that a maximum of one survey is carried out per time-step,
and the survey is reported if any of the listed surveys for this date is
configured as "reporting".

Note that adding non-reporting surveys will not affect value output by
reported surveys, with the exception that generated psuedo-random numbers
may be altered (specifically, when any stochastic diagnostics are used in
surveys).



<a name="elt-ageGroup-2"></a> Age groups
========================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [ageGroup](#elt-ageGroup-2)

```xml
<ageGroup
    lowerbound=double
  >
IN THIS ORDER:
| ( <group ... /> )+
</ageGroup>
```
*   [group](#elt-group-2)

#### Documentation (element)

List of age groups included in demography or surveys


### Attributes

#### lower bound of age group
```xml
lowerbound=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Lower bound of age group



<a name="elt-group-2"></a> group
================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [ageGroup](#elt-ageGroup-2) → [group](#elt-group-2)

```xml
<group
    upperbound=double
  />
```

### Attributes

#### upper bound of age group
```xml
upperbound=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Upper bound of age group



<a name="elt-cohorts"></a> Cohorts
==================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [cohorts](#elt-cohorts)

```xml
<cohorts>
IN THIS ORDER:
| ( <subPop ... /> )+
</cohorts>
```
*   [subPop](#elt-subPop)

#### Documentation (element)

Allows the configuration of multiple cohorts (output segregated
according to membership within specific sub-populations).

If this element is omitted, monitoring surveys cover the entire
simulated human population.

It does not affect the "continuous" outputs (these never take
cohorts into account).



<a name="elt-subPop"></a> Sub-population
========================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [cohorts](#elt-cohorts) → [subPop](#elt-subPop)

```xml
<subPop
    id=string
    number=integer
  />
```

#### Documentation (element)

Consider a certain sup-population a cohort, and segregate outputs
according to membership. Where multiple sub-populations are listed,
segregate output according to all combinations of membership: e.g.
if sub-populations A and B are listed, there will be outputs for
"member of A and B", "member of A but not B", "B but not A" and
"not a member of A or B". Listing n sub-populations implies 2^n
sets of outputs (each is further segregated by age groups, survey
times and enabled output measures, which could lead to excessive
program memory usage and output file size).

To identify outputs, each sub-population has a power of two number
as identifier (see "number" attribute). Each of the 2^n output sets
is identified by a number: the output set is the output from humans
who are members in some set of sub-populations (S1, S2, ...) and
not members in some others (T1, T2, ...); the number identifying
the set is the sum of the numbers identifying the sets S1, S2, etc.

In the output file, the output set is identified by multiplying
this number by 1000 then adding it to the age group column.


### Attributes

#### Sub-population identifier
```xml
id=string
```


Textual identifier for the sub-population (i.e. for an intervention
component, since sub-populations are defined as the hosts an
intervention component is deployed to).


#### Sub-population number
```xml
number=integer
```
**Units:** dimensionless
**Min:** 1
**Max:** 2097152


Number identifying a sub-population; used to define identifiers of
output sets. This number must be a power of 2 (i.e. 1, 2, 4, 8, ...).
See documentation of subPop element.



<a name="elt-interventions"></a> Preventative interventions
===========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions)

```xml
<interventions
    name=string
  >
IN ANY ORDER:
| [ <changeHS ... /> ]
| [ <changeEIR ... /> ]
| [ <importedInfections ... /> ]
| [ <insertR_0Case ... /> ]
| [ <uninfectVectors ... /> ]
| [ <vectorPop ... /> ]
| [ <vectorTrap ... /> ]
| [ <human ... /> ]
</interventions>
```
*   [changeHS](#elt-changeHS)
*   [changeEIR](#elt-changeEIR)
*   [importedInfections](#elt-importedInfections)
*   [insertR_0Case](#elt-insertR_0Case)
*   [uninfectVectors](#elt-uninfectVectors)
*   [vectorPop](#elt-vectorPop)
*   [vectorTrap](#elt-vectorTrap)
*   [human](#elt-human)

#### Documentation (element)

List of interventions. Generally these are either point-time
distributions of something to some subset of the population, or
continuous-time distribution targetting individuals when they
reach a certain age.


### Attributes

#### Name of intervention set
```xml
name=string
```

Name of set of interventions


<a name="elt-changeHS"></a> Change health system
================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [changeHS](#elt-changeHS)

```xml
<changeHS
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</changeHS>
```
*   [timedDeployment](#elt-timedDeployment)

#### Documentation (element)

Changes to the health system


### Attributes

#### Name of intervention
```xml
name=string
```


Name of intervention



<a name="elt-timedDeployment"></a> timedDeployment
==================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [changeHS](#elt-changeHS) → [timedDeployment](#elt-timedDeployment)

```xml
<timedDeployment
    time=string
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <EventScheduler ... /> 
| |   <ImmediateOutcomes ... /> 
| |   <DecisionTree5Day ... /> 
|   <CFR ... /> 
|   <pSequelaeInpatient ... /> 
</timedDeployment>
```
*   [EventScheduler](#elt-EventScheduler)
*   [ImmediateOutcomes](#elt-ImmediateOutcomes)
*   [DecisionTree5Day](#elt-DecisionTree5Day)
*   [CFR](#elt-CFR-2)
*   [pSequelaeInpatient](#elt-pSequelaeInpatient)

#### Documentation (type)

A complete replacement health system. Replaces all previous properties.
(Health system can be replaced multiple times if necessary.)


#### Documentation (base type)

Description of case management system, used to specify the initial model
or a replacement (an intervention). Encompasses case management
data and some other data required to derive case outcomes.

Contains a sub-element describing the particular health-system in use.
Health system data is here defined as data used to decide on a treatment
strategy, given a case requiring treatment.


### Attributes

#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this replacement occurs. See doc on
intervention period and on monitoring/startDate for
details of how times work.

Can be specified in steps, days, years, or as a date
(examples: 15t, 75d, 0.2y, 2000-03-16).



<a name="elt-EventScheduler"></a> EventScheduler
================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler)

```xml
<EventScheduler>
IN THIS ORDER:
|   <uncomplicated ... /> 
|   <complicated ... /> 
|   <ClinicalOutcomes ... /> 
| [ <NonMalariaFevers ... /> ]
</EventScheduler>
```
*   [uncomplicated](#elt-uncomplicated)
*   [complicated](#elt-complicated)
*   [ClinicalOutcomes](#elt-ClinicalOutcomes)
*   [NonMalariaFevers](#elt-NonMalariaFevers)


<a name="elt-uncomplicated"></a> uncomplicated
==============================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [uncomplicated](#elt-uncomplicated)

```xml
<uncomplicated
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</uncomplicated>
```
*   [multiple](#elt-multiple)
*   [caseType](#elt-caseType-2)
*   [diagnostic](#elt-diagnostic)
*   [random](#elt-random)
*   [age](#elt-age)
*   [noTreatment](#elt-noTreatment)
*   [treatFailure](#elt-treatFailure)
*   [treatPKPD](#elt-treatPKPD)
*   [treatSimple](#elt-treatSimple)
*   [deploy](#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-multiple"></a> multiple
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple)

```xml
<multiple
  [ name=string ]
  >
IN THIS ORDER:
| ( <caseType ... /> )*
| ( <diagnostic ... /> )*
| ( <random ... /> )*
| ( <age ... /> )*
| ( <treatPKPD ... /> )*
| [ <treatSimple ... /> ]
| ( <deploy ... /> )*
</multiple>
```
*   [caseType](#elt-caseType)
*   [diagnostic](#elt-diagnostic-2)
*   [random](#elt-random-2)
*   [age](#elt-age-3)
*   [treatPKPD](#elt-treatPKPD-2)
*   [treatSimple](#elt-treatSimple-2)
*   [deploy](#elt-deploy-2)

#### Documentation (type)

A special node allowing multiple sub-trees to be evaluated.

This is different from an ordinary decision tree node in that:

a) multiple types of child can occur simultaneously (e.g. multiple
types of treatment or treatment plus a 'random' sub-tree)

b) the 'noTreatment' and 'treatFailure' nodes are not allowed


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-caseType"></a> caseType
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [caseType](#elt-caseType)

```xml
<caseType
  [ name=string ]
  >
IN ANY ORDER:
|   <firstLine ... /> 
|   <secondLine ... /> 
</caseType>
```
*   [firstLine](#elt-firstLine)
*   [secondLine](#elt-secondLine)

#### Documentation (type)

A switch which choses a branch deterministically, based on whether the
patient was treated recently (second line) or not (first line).

For uncomplicated cases only.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-firstLine"></a> firstLine
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [caseType](#elt-caseType) → [firstLine](#elt-firstLine)

```xml
<firstLine
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</firstLine>
```
*   [multiple](#elt-multiple)
*   [caseType](#elt-caseType-2)
*   [diagnostic](#elt-diagnostic)
*   [random](#elt-random)
*   [age](#elt-age)
*   [noTreatment](#elt-noTreatment)
*   [treatFailure](#elt-treatFailure)
*   [treatPKPD](#elt-treatPKPD)
*   [treatSimple](#elt-treatSimple)
*   [deploy](#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-caseType-2"></a> caseType
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [caseType](#elt-caseType-2)

```xml
<caseType
  [ name=string ]
  >
IN ANY ORDER:
|   <firstLine ... /> 
|   <secondLine ... /> 
</caseType>
```
*   [firstLine](#elt-firstLine)
*   [secondLine](#elt-secondLine)

#### Documentation (type)

A switch which choses a branch deterministically, based on whether the
patient was treated recently (second line) or not (first line).

For uncomplicated cases only.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-secondLine"></a> secondLine
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [caseType](#elt-caseType) → [secondLine](#elt-secondLine)

```xml
<secondLine
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</secondLine>
```
*   [multiple](#elt-multiple)
*   [caseType](#elt-caseType-2)
*   [diagnostic](#elt-diagnostic)
*   [random](#elt-random)
*   [age](#elt-age)
*   [noTreatment](#elt-noTreatment)
*   [treatFailure](#elt-treatFailure)
*   [treatPKPD](#elt-treatPKPD)
*   [treatSimple](#elt-treatSimple)
*   [deploy](#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-diagnostic"></a> diagnostic
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [diagnostic](#elt-diagnostic)

```xml
<diagnostic
    diagnostic=string
  [ name=string ]
  >
IN ANY ORDER:
|   <positive ... /> 
|   <negative ... /> 
</diagnostic>
```
*   [positive](#elt-positive)
*   [negative](#elt-negative)

#### Documentation (type)

A switch which choses a branch deterministically, based on the outcome
of some type of diagnostic.


### Attributes

#### Name of diagnostic
```xml
diagnostic=string
```


Should match the name of some parameterised diagnostic (see
scenario/diagnostics).


#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-positive"></a> positive
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [diagnostic](#elt-diagnostic-2) → [positive](#elt-positive)

```xml
<positive
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</positive>
```
*   [multiple](#elt-multiple)
*   [caseType](#elt-caseType-2)
*   [diagnostic](#elt-diagnostic)
*   [random](#elt-random)
*   [age](#elt-age)
*   [noTreatment](#elt-noTreatment)
*   [treatFailure](#elt-treatFailure)
*   [treatPKPD](#elt-treatPKPD)
*   [treatSimple](#elt-treatSimple)
*   [deploy](#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-random"></a> random
================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [random](#elt-random)

```xml
<random
  [ name=string ]
  >
IN THIS ORDER:
| ( <outcome ... /> )+
</random>
```
*   [outcome](#elt-outcome)

#### Documentation (type)

A switch which choses a branch randomly.

Each branch must be listed with a probability; the sum of all these
probabilities must equal 1.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-outcome"></a> outcome
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [random](#elt-random-2) → [outcome](#elt-outcome)

```xml
<outcome
    p=double
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</outcome>
```
*   [multiple](#elt-multiple)
*   [caseType](#elt-caseType-2)
*   [diagnostic](#elt-diagnostic)
*   [random](#elt-random)
*   [age](#elt-age)
*   [noTreatment](#elt-noTreatment)
*   [treatFailure](#elt-treatFailure)
*   [treatPKPD](#elt-treatPKPD)
*   [treatSimple](#elt-treatSimple)
*   [deploy](#elt-deploy)

#### Documentation (base type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.


### Attributes

#### Probability
```xml
p=double
```
**Units:** None
**Min:** 0
**Max:** 1


Probability of selecting this outcome. The sum of
probabilities across all outcomes must be 1.



<a name="elt-age"></a> age
==========================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [age](#elt-age)

```xml
<age
  [ name=string ]
  >
IN THIS ORDER:
| ( <age ... /> )+
</age>
```
*   [age](#elt-age-2)

#### Documentation (type)

A switch which choses a branch deterministically, based on the
patient's age (in years).

Categories must uniquely cover all ages from birth, with no upper
bound. Categories must be listed in order of age, increasing; the first
must have lower bound 0. Upper bounds are equal to the lower bound of
the next category, (but are exclusive where lower bounds are
inclusive); the last category has no upper bound.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-age-2"></a> Age range
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [age](#elt-age-3) → [age](#elt-age-2)

```xml
<age
    lb=double
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</age>
```
*   [multiple](#elt-multiple)
*   [caseType](#elt-caseType-2)
*   [diagnostic](#elt-diagnostic)
*   [random](#elt-random)
*   [age](#elt-age)
*   [noTreatment](#elt-noTreatment)
*   [treatFailure](#elt-treatFailure)
*   [treatPKPD](#elt-treatPKPD)
*   [treatSimple](#elt-treatSimple)
*   [deploy](#elt-deploy)

#### Documentation (element)

Describes a branch, selected for patients of a certain age.


#### Documentation (base type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.


### Attributes

#### Lower bound (inclusive)
```xml
lb=double
```
**Min:** 0


<a name="elt-noTreatment"></a> noTreatment
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [noTreatment](#elt-noTreatment)

```xml
<noTreatment
  [ name=string ]
  />
```

#### Documentation (type)

An end node doing nothing. This exists to explicitly state that no
treatment happens and to prevent trees from accidentally being left
incomplete.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-treatFailure"></a> treatFailure
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [treatFailure](#elt-treatFailure)

```xml
<treatFailure
  [ name=string ]
  />
```

#### Documentation (type)

An end node which reports treatment but does not change parasitalogical
status. This allows correct labelling of second-line cases.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-treatPKPD"></a> treatPKPD
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [treatPKPD](#elt-treatPKPD)

```xml
<treatPKPD
    schedule=string
    dosage=string
  [ delay_h=double ] DEFAULT VALUE 0
  />
```

#### Documentation (type)

A command to administer drugs according to a given schedule and
dosage table, optionally with a delay.


### Attributes

#### Name of treatment schedule
```xml
schedule=string
```


The name of a schedule to use for treatment.


#### Name of dosage table
```xml
dosage=string
```


The name of a dosage table to use for treatment.


#### Delay (hours)
```xml
delay_h=double
```
**Default value:** 0


Optionally, this can be given to delay the start of treatment by a
given number of hours. If not specified, treatment is not delayed. If
a delay is given, all medications within the treatment schedule used
are delayed by this number of hours.



<a name="elt-treatSimple"></a> treatSimple
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [treatSimple](#elt-treatSimple)

```xml
<treatSimple
    durationLiver=string
    durationBlood=string
  />
```

#### Documentation (type)

Simple treatment model, targetting liver- and/or blood-stage
infections. This is all-or-nothing treatment which, when deploymed,
completely clears all infections of the targetted stages. This makes it
unsuitable for modeling resistance, but suitable for use with simple
infection models.

Infections are considered liver-stage when less than five days old and
blood-stage after that. Effects are described independently for the two
stages.


### Attributes

#### Length of liver-stage effect
```xml
durationLiver=string
```
**Units:** User defined


Controls action on liver-stage infections. 0 means no action, -1 step
is a compatibility option to act like treatment before schema version
32 (which removed infections retrospectively), 1 step or any duration
which equals some whole number of steps n>0 means to clear all
liver-stage infections found on the next 1 or n steps.

Note on -1 compatibility option: the main difference to 1 step
(clearing on the next timestep) is that parasite densities will be
reduced immediately, and thus from the point of view of surveys and
mass screen and treat interventions a peak in density which is
immediately treated through case management will not be seen.

Can be specified in steps (e.g. 1t, -1t) or days (e.g. 5d).


#### Length of blood-stage effect
```xml
durationBlood=string
```
**Units:** User defined


Controls action on blood-stage infections. 0 means no action, -1 step
is a compatibility option to act like treatment before schema version
32 (which removed infections retrospectively), 1 step or any duration
which equals some whole number of steps n>0 means to clear all
blood-stage infections found on the next 1 or n steps.

Note on -1 compatibility option: the main difference to 1 step
(clearing on the next timestep) is that parasite densities will be
reduced immediately, and thus from the point of view of surveys and
mass screen and treat interventions a peak in density which is
immediately treated through case management will not be seen.

Can be specified in steps (e.g. 1t, -1t) or days (e.g. 5d).



<a name="elt-deploy"></a> deploy
================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [deploy](#elt-deploy)

```xml
<deploy
    component=string
  />
```

#### Documentation (type)

Deploy one or more intervention components.


### Attributes

#### Component identifier
```xml
component=string
```


The identifier (short name) of a component.



<a name="elt-negative"></a> negative
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [diagnostic](#elt-diagnostic-2) → [negative](#elt-negative)

```xml
<negative
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</negative>
```
*   [multiple](#elt-multiple)
*   [caseType](#elt-caseType-2)
*   [diagnostic](#elt-diagnostic)
*   [random](#elt-random)
*   [age](#elt-age)
*   [noTreatment](#elt-noTreatment)
*   [treatFailure](#elt-treatFailure)
*   [treatPKPD](#elt-treatPKPD)
*   [treatSimple](#elt-treatSimple)
*   [deploy](#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-diagnostic-2"></a> diagnostic
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [diagnostic](#elt-diagnostic-2)

```xml
<diagnostic
    diagnostic=string
  [ name=string ]
  >
IN ANY ORDER:
|   <positive ... /> 
|   <negative ... /> 
</diagnostic>
```
*   [positive](#elt-positive)
*   [negative](#elt-negative)

#### Documentation (type)

A switch which choses a branch deterministically, based on the outcome
of some type of diagnostic.


### Attributes

#### Name of diagnostic
```xml
diagnostic=string
```


Should match the name of some parameterised diagnostic (see
scenario/diagnostics).


#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-random-2"></a> random
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [random](#elt-random-2)

```xml
<random
  [ name=string ]
  >
IN THIS ORDER:
| ( <outcome ... /> )+
</random>
```
*   [outcome](#elt-outcome)

#### Documentation (type)

A switch which choses a branch randomly.

Each branch must be listed with a probability; the sum of all these
probabilities must equal 1.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-age-3"></a> age
============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [age](#elt-age-3)

```xml
<age
  [ name=string ]
  >
IN THIS ORDER:
| ( <age ... /> )+
</age>
```
*   [age](#elt-age-2)

#### Documentation (type)

A switch which choses a branch deterministically, based on the
patient's age (in years).

Categories must uniquely cover all ages from birth, with no upper
bound. Categories must be listed in order of age, increasing; the first
must have lower bound 0. Upper bounds are equal to the lower bound of
the next category, (but are exclusive where lower bounds are
inclusive); the last category has no upper bound.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-treatPKPD-2"></a> treatPKPD
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [treatPKPD](#elt-treatPKPD-2)

```xml
<treatPKPD
    schedule=string
    dosage=string
  [ delay_h=double ] DEFAULT VALUE 0
  />
```

#### Documentation (type)

A command to administer drugs according to a given schedule and
dosage table, optionally with a delay.


### Attributes

#### Name of treatment schedule
```xml
schedule=string
```


The name of a schedule to use for treatment.


#### Name of dosage table
```xml
dosage=string
```


The name of a dosage table to use for treatment.


#### Delay (hours)
```xml
delay_h=double
```
**Default value:** 0


Optionally, this can be given to delay the start of treatment by a
given number of hours. If not specified, treatment is not delayed. If
a delay is given, all medications within the treatment schedule used
are delayed by this number of hours.



<a name="elt-treatSimple-2"></a> treatSimple
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [treatSimple](#elt-treatSimple-2)

```xml
<treatSimple
    durationLiver=string
    durationBlood=string
  />
```

#### Documentation (type)

Simple treatment model, targetting liver- and/or blood-stage
infections. This is all-or-nothing treatment which, when deploymed,
completely clears all infections of the targetted stages. This makes it
unsuitable for modeling resistance, but suitable for use with simple
infection models.

Infections are considered liver-stage when less than five days old and
blood-stage after that. Effects are described independently for the two
stages.


### Attributes

#### Length of liver-stage effect
```xml
durationLiver=string
```
**Units:** User defined


Controls action on liver-stage infections. 0 means no action, -1 step
is a compatibility option to act like treatment before schema version
32 (which removed infections retrospectively), 1 step or any duration
which equals some whole number of steps n>0 means to clear all
liver-stage infections found on the next 1 or n steps.

Note on -1 compatibility option: the main difference to 1 step
(clearing on the next timestep) is that parasite densities will be
reduced immediately, and thus from the point of view of surveys and
mass screen and treat interventions a peak in density which is
immediately treated through case management will not be seen.

Can be specified in steps (e.g. 1t, -1t) or days (e.g. 5d).


#### Length of blood-stage effect
```xml
durationBlood=string
```
**Units:** User defined


Controls action on blood-stage infections. 0 means no action, -1 step
is a compatibility option to act like treatment before schema version
32 (which removed infections retrospectively), 1 step or any duration
which equals some whole number of steps n>0 means to clear all
blood-stage infections found on the next 1 or n steps.

Note on -1 compatibility option: the main difference to 1 step
(clearing on the next timestep) is that parasite densities will be
reduced immediately, and thus from the point of view of surveys and
mass screen and treat interventions a peak in density which is
immediately treated through case management will not be seen.

Can be specified in steps (e.g. 1t, -1t) or days (e.g. 5d).



<a name="elt-deploy-2"></a> deploy
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple) → [deploy](#elt-deploy-2)

```xml
<deploy
    component=string
  />
```

#### Documentation (type)

Deploy one or more intervention components.


### Attributes

#### Component identifier
```xml
component=string
```


The identifier (short name) of a component.



<a name="elt-complicated"></a> complicated
==========================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [complicated](#elt-complicated)

```xml
<complicated
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</complicated>
```
*   [multiple](#elt-multiple)
*   [caseType](#elt-caseType-2)
*   [diagnostic](#elt-diagnostic)
*   [random](#elt-random)
*   [age](#elt-age)
*   [noTreatment](#elt-noTreatment)
*   [treatFailure](#elt-treatFailure)
*   [treatPKPD](#elt-treatPKPD)
*   [treatSimple](#elt-treatSimple)
*   [deploy](#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-ClinicalOutcomes"></a> ClinicalOutcomes
====================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes)

```xml
<ClinicalOutcomes>
IN THIS ORDER:
|   <maxUCSeekingMemory ... /> 
|   <uncomplicatedCaseDuration ... /> 
|   <complicatedCaseDuration ... /> 
|   <complicatedRiskDuration ... /> 
| ( <dailyPrImmUCTS ... /> )+
</ClinicalOutcomes>
```
*   [maxUCSeekingMemory](#elt-maxUCSeekingMemory)
*   [uncomplicatedCaseDuration](#elt-uncomplicatedCaseDuration)
*   [complicatedCaseDuration](#elt-complicatedCaseDuration)
*   [complicatedRiskDuration](#elt-complicatedRiskDuration)
*   [dailyPrImmUCTS](#elt-dailyPrImmUCTS)

#### Documentation (type)

Description of base parameters of the clinical model.



<a name="elt-maxUCSeekingMemory"></a> Max UC treatment-seeking memory
=====================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [maxUCSeekingMemory](#elt-maxUCSeekingMemory)

```xml
<maxUCSeekingMemory>
    int
</maxUCSeekingMemory>
```

#### Documentation (element)

Maximum number of timesteps (including first day of case) that an individual with an uncomplicated case of
malaria will remember he/she was sick before resetting. 



<a name="elt-uncomplicatedCaseDuration"></a> Uncomplicated case duration
========================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [uncomplicatedCaseDuration](#elt-uncomplicatedCaseDuration)

```xml
<uncomplicatedCaseDuration>
    int
</uncomplicatedCaseDuration>
```

#### Documentation (element)

Fixed length of an uncomplicated case of malarial or non-malarial
sickness (from treatment seeking until return to life-as-usual).
Usually 3.



<a name="elt-complicatedCaseDuration"></a> Complicated case duration
====================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [complicatedCaseDuration](#elt-complicatedCaseDuration)

```xml
<complicatedCaseDuration>
    int
</complicatedCaseDuration>
```

#### Documentation (element)

Fixed length of a complicated or severe case of malaria
(from treatment seeking until return to life-as-usual).



<a name="elt-complicatedRiskDuration"></a> Complicated risk duration
====================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [complicatedRiskDuration](#elt-complicatedRiskDuration)

```xml
<complicatedRiskDuration>
    int
</complicatedRiskDuration>
```

#### Documentation (element)

Number of days for which humans are at risk of death during a severe
or complicated case of malaria. Cannot be greater than the duration
of a complicated case or less than 1 day.



<a name="elt-dailyPrImmUCTS"></a> Daily probability of immediate treatment seeking for uncomplicated cases
==========================================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [dailyPrImmUCTS](#elt-dailyPrImmUCTS)

```xml
<dailyPrImmUCTS>
    double
</dailyPrImmUCTS>
```

#### Documentation (element)

It is sometimes desirable to model delays to treatment-seeking in
uncomplicated cases. While treatment of drugs can be delayed within
case management trees to provide a similar effect, this doesn't
delay any of the decisions, including diagnostics using the current
parasite density.

Instead a list of dailyPrImmUCTS elements can be used, describing
successive daily probabilities of treatment (sum must be 1). For
example, with a list of two elements with values 0.8 and 0.2, for
80% of UC cases the decision tree is evaluated immediately, and for
20% of cases evaluation is delayed by one day.

For no delay, use one element with a value of 1.



<a name="elt-NonMalariaFevers"></a> NonMalariaFevers
====================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers)

```xml
<NonMalariaFevers>
IN THIS ORDER:
|   <prTreatment ... /> 
|   <effectNegativeTest ... /> 
|   <effectPositiveTest ... /> 
|   <effectNeed ... /> 
|   <effectInformal ... /> 
|   <CFR ... /> 
|   <TreatmentEfficacy ... /> 
</NonMalariaFevers>
```
*   [prTreatment](#elt-prTreatment)
*   [effectNegativeTest](#elt-effectNegativeTest)
*   [effectPositiveTest](#elt-effectPositiveTest)
*   [effectNeed](#elt-effectNeed)
*   [effectInformal](#elt-effectInformal)
*   [CFR](#elt-CFR)
*   [TreatmentEfficacy](#elt-TreatmentEfficacy)

#### Documentation (type)

Description of non-malaria fever health-system modelling (treatment,
outcomes and costing). Incidence is described by the 
model->clinical->NonMalariaFevers element. Non-malaria fevers are only
modelled if the NON_MALARIA_FEVERS option is used.

As further explanation of the parameters below, we first take:
β₀ = logit(P₀) - β₃·P(need),
and then calculate the probability of antibiotic administration, P(AB),
dependent on treatment seeking location.
No seeking: P(AB) = 0
Informal sector: logit(P(AB)) = β₀ + β₄
Health facility: logit(P(AB)) = β₀ + β₁·I(neg) + β₂·I(pos) + β₃·I(need)
(where I(X) is 1 when event X is true and 0 otherwise,
logit(p)=log(p/(1-p)), event "need" is the event that death may occur
without treatment, events "neg" and "pos" are the events that a malaria
parasite diagnositic was used and indicated no parasites and parasites
respectively).



<a name="elt-prTreatment"></a> P(treatment|no diagnostic)
=========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [prTreatment](#elt-prTreatment)

```xml
<prTreatment>
    double
</prTreatment>
```

#### Documentation (element)

Probability of a non-malaria fever being treated with an antibiotic
given that no malaria diagnostic was used but independent of need.
Symbol: P₀.



<a name="elt-effectNegativeTest"></a> Effect of a negative test
===============================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectNegativeTest](#elt-effectNegativeTest)

```xml
<effectNegativeTest>
    double
</effectNegativeTest>
```

#### Documentation (element)

The effect of a negative malaria diagnostic on the odds ratio of
receiving antibiotics. Symbol: exp(β₁).



<a name="elt-effectPositiveTest"></a> Effect of a positive test
===============================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectPositiveTest](#elt-effectPositiveTest)

```xml
<effectPositiveTest>
    double
</effectPositiveTest>
```

#### Documentation (element)

The effect of a positive malaria diagnostic on the odds ratio of
receiving antibiotics. Symbol: exp(β₂).



<a name="elt-effectNeed"></a> Effect of need
============================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectNeed](#elt-effectNeed)

```xml
<effectNeed>
    double
</effectNeed>
```

#### Documentation (element)

The effect of needing antibiotic treatment on the odds ratio of
receiving antibiotics. Symbol: exp(β₃).



<a name="elt-effectInformal"></a> Effect of informal provider
=============================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectInformal](#elt-effectInformal)

```xml
<effectInformal>
    double
</effectInformal>
```

#### Documentation (element)

The effect of seeking treatment from an informal provider (i.e.
a provider untrained in NMF diagnosis) on the odds ratio of
receiving antibiotics. Symbol: exp(β₄)



<a name="elt-CFR"></a> Case fatality rate
=========================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [CFR](#elt-CFR)

```xml
<CFR
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</CFR>
```
*   [group](#elt-group-3)

#### Documentation (element)

Base case fatality rate for non-malaria fevers (probability of
death from a fever requiring antibiotic treatment given that no
antibiotic treatment is received, per age-group).


### Attributes

#### interpolation
```xml
interpolation=("none" or "linear")
```


Interpolation algorithm. Normally it is desirable for age-based
values to be continuous w.r.t. age. By default linear interpolation
is used.

With all algorithms except "none", the age groups are converted to a
set of points centred within each age range. Extra
points are added at each end (zero and infinity) to keep value
constant at both ends of the function. A zero-length age group may
be used as a kind of barrier to adjust the distribution; e.g. with
age group boundaries at 15, 20 and 25 years, a (linear) spline would
be drawn between ages 17.5 and 22.5, whereas with boundaries at
15, 20 and 20 years, a spline would be drawn between ages 17.5 and 20
years (may be desired if individuals are assumed to reach adult size
at 20).

Algorithms:
1. none: input values are used directly
2. linear: straight lines (on an age vs. value graph) are used to
interpolate data points.



<a name="elt-group-3"></a> age group
====================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [CFR](#elt-CFR-2) → [group](#elt-group-3)

```xml
<group
    lowerbound=double
  />
```

#### Documentation (element)

A series of values according to age groups, each specified with
a lower-bound and a value. The first lower-bound specified must be
zero; a final upper-bound of infinity is added to complete the last
age group. At least one age group is required. Normally these are
interpolated by a continuous function (see interpolation attribute).


### Attributes

#### Lower bound
```xml
lowerbound=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Lower bound of age group



<a name="elt-TreatmentEfficacy"></a> Treatment efficacy
=======================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [TreatmentEfficacy](#elt-TreatmentEfficacy)

```xml
<TreatmentEfficacy>
    double
</TreatmentEfficacy>
```

#### Documentation (element)

Probability that treatment would prevent a death (i.e. CFR is
multiplied by one minus this when treatment occurs).



<a name="elt-ImmediateOutcomes"></a> ImmediateOutcomes
======================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes)

```xml
<ImmediateOutcomes
  [ name=string ]
  [ useDiagnosticUC=boolean ] DEFAULT VALUE false
  >
IN ANY ORDER:
|   <drugRegimen ... /> 
|   <initialACR ... /> 
|   <compliance ... /> 
|   <nonCompliersEffective ... /> 
|   <treatmentActions ... /> 
|   <pSeekOfficialCareUncomplicated1 ... /> 
|   <pSelfTreatUncomplicated ... /> 
|   <pSeekOfficialCareUncomplicated2 ... /> 
|   <pSeekOfficialCareSevere ... /> 
| [ <liverStageDrug ... /> ]
</ImmediateOutcomes>
```
*   [drugRegimen](#elt-drugRegimen)
*   [initialACR](#elt-initialACR)
*   [compliance](#elt-compliance)
*   [nonCompliersEffective](#elt-nonCompliersEffective)
*   [treatmentActions](#elt-treatmentActions)
*   [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1)
*   [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)
*   [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2)
*   [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)
*   [liverStageDrug](#elt-liverStageDrug)

#### Documentation (type)

Description of "immediate outcomes" health system:
Tediosi et al case management model (Case management as
described in AJTMH 75 (suppl 2) pp90-103).


### Attributes

#### Name of case management parameterisation
```xml
name=string
```


Name of health system


#### useDiagnosticUC
```xml
useDiagnosticUC=boolean
```
**Default value:** false


<a name="elt-drugRegimen"></a> Description of drug regimen
==========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [drugRegimen](#elt-drugRegimen)

```xml
<drugRegimen
    firstLine=string
    secondLine=string
    inpatient=string
  />
```

#### Documentation (element)

Description of drug regimen.


### Attributes

#### First line drug
```xml
firstLine=string
```
**Units:** Drug code


Code for first line drug


#### Second line drug
```xml
secondLine=string
```
**Units:** Drug code


Code for second line drug


#### Drug use for treating inpatients
```xml
inpatient=string
```
**Units:** Drug code


Code for drug used for treating
inpatients



<a name="elt-initialACR"></a> Initial cure rate
===============================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR)

```xml
<initialACR>
IN THIS ORDER:
| [ <CQ ... /> ]
| [ <SP ... /> ]
| [ <AQ ... /> ]
| [ <SPAQ ... /> ]
| [ <ACT ... /> ]
| [ <QN ... /> ]
|   <selfTreatment ... /> 
</initialACR>
```
*   [CQ](#elt-CQ)
*   [SP](#elt-SP)
*   [AQ](#elt-AQ)
*   [SPAQ](#elt-SPAQ)
*   [ACT](#elt-ACT)
*   [QN](#elt-QN)
*   [selfTreatment](#elt-selfTreatment)

#### Documentation (element)

Initial cure rate



<a name="elt-CQ"></a> Chloroquine
=================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [CQ](#elt-CQ)

```xml
<CQ
    value=double
  />
```

#### Documentation (element)
Chloroquine

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-SP"></a> Sulphadoxine-pyrimethamine
================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SP](#elt-SP)

```xml
<SP
    value=double
  />
```

#### Documentation (element)

Sulphadoxine-pyrimethamine


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-AQ"></a> Amodiaquine
=================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [AQ](#elt-AQ)

```xml
<AQ
    value=double
  />
```

#### Documentation (element)
Amodiaquine

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-SPAQ"></a> Sulphadoxine-pyrimethamine/Amodiaquine
==============================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SPAQ](#elt-SPAQ)

```xml
<SPAQ
    value=double
  />
```

#### Documentation (element)

Sulphadoxine-pyrimethamine/Amodiaquine


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-ACT"></a> Artemisinine based combination therapy
=============================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [ACT](#elt-ACT)

```xml
<ACT
    value=double
  />
```

#### Documentation (element)

Artemisinine combination therapy


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-QN"></a> Quinine
=============================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [QN](#elt-QN)

```xml
<QN
    value=double
  />
```

#### Documentation (element)
Quinine

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-selfTreatment"></a> selfTreatment
==============================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [selfTreatment](#elt-selfTreatment)

```xml
<selfTreatment
    value=double
  />
```

#### Documentation (element)

Probability of self-treatment


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-compliance"></a> Adherence to treatment
====================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [compliance](#elt-compliance)

```xml
<compliance>
IN THIS ORDER:
| [ <CQ ... /> ]
| [ <SP ... /> ]
| [ <AQ ... /> ]
| [ <SPAQ ... /> ]
| [ <ACT ... /> ]
| [ <QN ... /> ]
|   <selfTreatment ... /> 
</compliance>
```
*   [CQ](#elt-CQ)
*   [SP](#elt-SP)
*   [AQ](#elt-AQ)
*   [SPAQ](#elt-SPAQ)
*   [ACT](#elt-ACT)
*   [QN](#elt-QN)
*   [selfTreatment](#elt-selfTreatment)

#### Documentation (element)

Adherence to treatment



<a name="elt-nonCompliersEffective"></a> Effectiveness of treatment in non-adherent patients
============================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [nonCompliersEffective](#elt-nonCompliersEffective)

```xml
<nonCompliersEffective>
IN THIS ORDER:
| [ <CQ ... /> ]
| [ <SP ... /> ]
| [ <AQ ... /> ]
| [ <SPAQ ... /> ]
| [ <ACT ... /> ]
| [ <QN ... /> ]
|   <selfTreatment ... /> 
</nonCompliersEffective>
```
*   [CQ](#elt-CQ)
*   [SP](#elt-SP)
*   [AQ](#elt-AQ)
*   [SPAQ](#elt-SPAQ)
*   [ACT](#elt-ACT)
*   [QN](#elt-QN)
*   [selfTreatment](#elt-selfTreatment)

#### Documentation (element)

Effectiveness of treatment for non-compliant patients



<a name="elt-treatmentActions"></a> treatmentActions
====================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions)

```xml
<treatmentActions>
IN ANY ORDER:
| [ <CQ ... /> ]
| [ <SP ... /> ]
| [ <AQ ... /> ]
| [ <SPAQ ... /> ]
| [ <ACT ... /> ]
| [ <QN ... /> ]
</treatmentActions>
```
*   [CQ](#elt-CQ-2)
*   [SP](#elt-SP-2)
*   [AQ](#elt-AQ-2)
*   [SPAQ](#elt-SPAQ-2)
*   [ACT](#elt-ACT-2)
*   [QN](#elt-QN-2)


<a name="elt-CQ-2"></a> CQ
==========================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [CQ](#elt-CQ-2)

```xml
<CQ
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</CQ>
```
*   [deploy](#elt-deploy-3)
*   [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.


#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.


### Attributes

#### Name
```xml
name=string
```


Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).



<a name="elt-deploy-3"></a> deploy
==================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [CQ](#elt-CQ-2) → [deploy](#elt-deploy-3)

```xml
<deploy
  [ maxAge=double ]
  [ minAge=double ] DEFAULT VALUE 0
  [ p=double ] DEFAULT VALUE 1
  >
IN THIS ORDER:
| ( <component ... /> )+
</deploy>
```
*   [component](#elt-component)

### Attributes

#### Maximum age of eligible humans
```xml
maxAge=double
```
**Units:** Years
**Min:** 0


Maximum age of eligible humans (defaults to no limit).

Input is rounded to the nearest time step.


#### Minimum age of eligible humans
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Default value:** 0


Minimum age of eligible humans (defaults to 0).

Input is rounded to the nearest time step.


#### Probability of delivery to eligible humans
```xml
p=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1
**Default value:** 1


Probability of this list of components being deployed, given
that other constraints are met.



<a name="elt-component"></a> component
======================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [CQ](#elt-CQ-2) → [deploy](#elt-deploy-3) → [component](#elt-component)

```xml
<component
    id=string
  />
```

#### Documentation (type)

The list of components deployed to eligible humans.


### Attributes

#### Identifier
```xml
id=string
```


The identifier (short name) of a component.



<a name="elt-clearInfections"></a> Prophylactic treatment
=========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day) → [treatmentSevere](#elt-treatmentSevere) → [clearInfections](#elt-clearInfections)

```xml
<clearInfections
    timesteps=string
    stage=("liver" or "blood" or "both")
  />
```

#### Documentation (element)

This clears infections according to several options: it can clear
all blood stage infections, all liver stage infections or both, and
it can act on multiple timesteps. To have a probability of no
action add another treatment option (which does nothing) and set
the probabilities of selection appropriately.

This allows immediate (legacy) or delayed action, a prophylactic
period, and selection of which stages are targeted. It is a simple
model but appropriate enough for use with the five day timestep
when assuming no resistance and that drug
failure is mainly caused by bad drugs or compliance.

The old treatment action for the five-day timestep model is
essentially this, with immediateAction (timesteps=-1) and
stage=both, except for the IPT model's SP action, which was more
like with timesteps>1 and stage=blood.


### Attributes

#### Length of effect
```xml
timesteps=string
```
**Units:** User defined (defaults to steps)


The number of timesteps during which this action remains
in effect (e.g. 2 means clear infections during the next
two timestep updates). Full clearance of the targeted stages
occurs during this time.

A special value of -1 means act immediately (retrospectively);
this the old behaviour. A value of 1 means act on the next
timestep only.

Both of these can be thought of as a model for short-acting
effective drug treatment; the main differences are that the
latter means parasite densities will remain high from the point
of view of surveys and diagnostics (i.e. mass screen and treat)
used before the next timestep and that the latter will also
remove infections starting the next timestep. Arguably the
latter is a better model, but the differences are perhaps
small, excepting where immediate treatment of fevers (i.e.
through the health system) can hide high parasite densities
from reporting and mass-screen-and-treat diagnostics. For
use by interventions, the latter model has nicer behaviour in
that the order of deployment of multiple interventions
deployed at the same time does not matter, and that the former
model retrospectively treats infections which may already have
caused fever, thus may have a lower health impact than it
should.

It is recommended to use the new model (value 1, or greater
than 1 if prophylactic effect is desired) unless wanting to
emulate the old behaviour.

Values of 0 or less than -1 are not allowed.

Can be specified in steps (e.g. 1t, -1t) or days (e.g. 5d).


#### Target stage
```xml
stage=("liver" or "blood" or "both")
```


Controls whether liver-stage or blood-stage infections
are cleared, or both.

Infections are considered liver-stage for one 5-day timestep,
blood-stage but pre-patent for some number of timesteps
(latentp - 1), then start the patent blood stage. If stage is
set to "liver", infections are only cleared during their first
timestep; if stage is set to "blood", infections are cleared
during pre-patent and patent blood stages; if stage is set to
"both" all infections are cleared.

The old behaviour (oddly considering the drugs it is meant to
emulate) is to clear both stages, except for the IPT model of
SP action, which cleared only patent blood-stage infections.



<a name="elt-SP-2"></a> SP
==========================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [SP](#elt-SP-2)

```xml
<SP
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</SP>
```
*   [deploy](#elt-deploy-3)
*   [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.


#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.


### Attributes

#### Name
```xml
name=string
```


Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).



<a name="elt-AQ-2"></a> AQ
==========================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [AQ](#elt-AQ-2)

```xml
<AQ
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</AQ>
```
*   [deploy](#elt-deploy-3)
*   [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.


#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.


### Attributes

#### Name
```xml
name=string
```


Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).



<a name="elt-SPAQ-2"></a> SPAQ
==============================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [SPAQ](#elt-SPAQ-2)

```xml
<SPAQ
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</SPAQ>
```
*   [deploy](#elt-deploy-3)
*   [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.


#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.


### Attributes

#### Name
```xml
name=string
```


Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).



<a name="elt-ACT-2"></a> ACT
============================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [ACT](#elt-ACT-2)

```xml
<ACT
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</ACT>
```
*   [deploy](#elt-deploy-3)
*   [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.


#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.


### Attributes

#### Name
```xml
name=string
```


Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).



<a name="elt-QN-2"></a> QN
==========================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [QN](#elt-QN-2)

```xml
<QN
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</QN>
```
*   [deploy](#elt-deploy-3)
*   [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.


#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.


### Attributes

#### Name
```xml
name=string
```


Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).



<a name="elt-pSeekOfficialCareUncomplicated1"></a> Probability that a patient with uncomplicated disease seeks official care immediately.
=========================================================================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1)

```xml
<pSeekOfficialCareUncomplicated1
    value=double
  />
```

#### Documentation (element)

Probability that a patient with newly incident
uncomplicated disease seeks official care


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-pSelfTreatUncomplicated"></a> Probability that a patient with uncomplicated disease will self-treat.
=================================================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)

```xml
<pSelfTreatUncomplicated
    value=double
  />
```

#### Documentation (element)

Probability that a patient with uncomplicated disease without
recent history of disease (i.e. first line) will self-treat.

Note that in second line cases there is no probability of self-treatment.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-pSeekOfficialCareUncomplicated2"></a> Probability that a recurring patient seeks official care
===========================================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2)

```xml
<pSeekOfficialCareUncomplicated2
    value=double
  />
```

#### Documentation (element)

Probability that a patient with recurrence of
uncomplicated disease seeks official care


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-pSeekOfficialCareSevere"></a> Probability that a patient with severe disease obtains appropriate care
==================================================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)

```xml
<pSeekOfficialCareSevere
    value=double
  />
```

#### Documentation (element)

Probability that a patient with severe disease
obtains appropriate care


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-liverStageDrug"></a> liverStageDrug
================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [liverStageDrug](#elt-liverStageDrug)

```xml
<liverStageDrug>
IN ANY ORDER:
|   <pHumanCannotReceive ... /> 
| [ <ignoreCannotReceive ... /> ]
| [ <pUseUncomplicated ... /> ]
|   <effectivenessOnUse ... /> 
</liverStageDrug>
```
*   [pHumanCannotReceive](#elt-pHumanCannotReceive)
*   [ignoreCannotReceive](#elt-ignoreCannotReceive)
*   [pUseUncomplicated](#elt-pUseUncomplicated)
*   [effectivenessOnUse](#elt-effectivenessOnUse)

#### Documentation (type)

Parameters for drug treatment which have an effect on the liver-stage of parasites (Primaquine and potentially Tafenoquine); for use with the Vivax model only.

Note: if this section is not listed, the following default values are
assumed: pHumanCannotReceive=0, pUseUncomplicated=0,
effectivenessOnUse=1.



<a name="elt-pHumanCannotReceive"></a> Probability that human is incompatible with liver-stage drug treatment
=============================================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [liverStageDrug](#elt-liverStageDrug) → [pHumanCannotReceive](#elt-pHumanCannotReceive)

```xml
<pHumanCannotReceive
    value=double
  />
```

#### Documentation (element)

Chance that a human is determined to be unable to receive liver-stage drug
treatment. Treatment is neither reported or given for such humans.

This is sampled once per human at birth.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-ignoreCannotReceive"></a> Ignore liver-stage drug treatment incompatibility
========================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [liverStageDrug](#elt-liverStageDrug) → [ignoreCannotReceive](#elt-ignoreCannotReceive)

```xml
<ignoreCannotReceive
    value=boolean
  />
```

#### Documentation (element)

If true, ignore pHumanCannotReceive and consider all humans eligible
for treatment; if false (or not specified), do not treat those demed
incompatible with liver-stage drug treatment.

The point of this is that pHumanCannotReceive cannot be altered by
changeHS interventions, but this property can be.


### Attributes

#### Input parameter value
```xml
value=boolean
```

A boolean value.


<a name="elt-pUseUncomplicated"></a> Prob use in UC case
========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [liverStageDrug](#elt-liverStageDrug) → [pUseUncomplicated](#elt-pUseUncomplicated)

```xml
<pUseUncomplicated
    value=double
  />
```

#### Documentation (element)

This feature is deprecated; it is suggested to use the "simple
treatment" feature configured to clear liver-stage parasites,
leaving this option unset or zero.

Chance of liver-stage drug treatment being used for routine treatment of an
uncomplicated case.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-effectivenessOnUse"></a> Effectiveness
===================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [liverStageDrug](#elt-liverStageDrug) → [effectivenessOnUse](#elt-effectivenessOnUse)

```xml
<effectivenessOnUse
    value=double
  />
```

#### Documentation (element)

Chance that liver-stage drug treatment is effective.

On application, a random variable is sampled against this probability.
If false, the treatment does nothing; if true, the treatment clears all
liver stage parasites. Where effectiveness is longer than a single
time step (prophylactic effect), this sample still only happens once
(thus either no effect or all liver stages cleared over multiple steps).


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-DecisionTree5Day"></a> DecisionTree5Day
====================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day)

```xml
<DecisionTree5Day
  [ name=string ]
  >
IN ANY ORDER:
|   <pSeekOfficialCareUncomplicated1 ... /> 
|   <pSelfTreatUncomplicated ... /> 
|   <pSeekOfficialCareUncomplicated2 ... /> 
|   <pSeekOfficialCareSevere ... /> 
| [ <liverStageDrug ... /> ]
|   <treeUCOfficial ... /> 
|   <treeUCSelfTreat ... /> 
|   <cureRateSevere ... /> 
|   <treatmentSevere ... /> 
</DecisionTree5Day>
```
*   [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1-2)
*   [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated-2)
*   [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2-2)
*   [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere-2)
*   [liverStageDrug](#elt-liverStageDrug-2)
*   [treeUCOfficial](#elt-treeUCOfficial)
*   [treeUCSelfTreat](#elt-treeUCSelfTreat)
*   [cureRateSevere](#elt-cureRateSevere)
*   [treatmentSevere](#elt-treatmentSevere)

#### Documentation (type)

Description of the health system using the 5-day timestep with decision
tree model: access is configured as in the Tediosi et al case
management model (Case management as described in AJTMH 75 (suppl 2)
pp90-103) while treatment decisions are configured via decision trees.

Besides greater flexibility, this allows treatment via PK/PD models.


### Attributes

#### Name of case management parameterisation
```xml
name=string
```


Name of health system



<a name="elt-pSeekOfficialCareUncomplicated1-2"></a> Probability that a patient with uncomplicated disease seeks official care immediately.
===========================================================================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day) → [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1-2)

```xml
<pSeekOfficialCareUncomplicated1
    value=double
  />
```

#### Documentation (element)

Probability that a patient with newly incident
uncomplicated disease seeks official care


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-pSelfTreatUncomplicated-2"></a> Probability that a patient with uncomplicated disease will self-treat.
===================================================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day) → [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated-2)

```xml
<pSelfTreatUncomplicated
    value=double
  />
```

#### Documentation (element)

Probability that a patient with uncomplicated disease without
recent history of disease (i.e. first line) will self-treat.

Note that in second line cases there is no probability of self-treatment.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-pSeekOfficialCareUncomplicated2-2"></a> Probability that a recurring patient seeks official care
=============================================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day) → [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2-2)

```xml
<pSeekOfficialCareUncomplicated2
    value=double
  />
```

#### Documentation (element)

Probability that a patient with recurrence of
uncomplicated disease seeks official care


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-pSeekOfficialCareSevere-2"></a> Probability that a patient with severe disease obtains appropriate care
====================================================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day) → [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere-2)

```xml
<pSeekOfficialCareSevere
    value=double
  />
```

#### Documentation (element)

Probability that a patient with severe disease
obtains appropriate care


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-liverStageDrug-2"></a> liverStageDrug
==================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day) → [liverStageDrug](#elt-liverStageDrug-2)

```xml
<liverStageDrug>
IN ANY ORDER:
|   <pHumanCannotReceive ... /> 
| [ <ignoreCannotReceive ... /> ]
| [ <pUseUncomplicated ... /> ]
|   <effectivenessOnUse ... /> 
</liverStageDrug>
```
*   [pHumanCannotReceive](#elt-pHumanCannotReceive)
*   [ignoreCannotReceive](#elt-ignoreCannotReceive)
*   [pUseUncomplicated](#elt-pUseUncomplicated)
*   [effectivenessOnUse](#elt-effectivenessOnUse)

#### Documentation (type)

Parameters for drug treatment which have an effect on the liver-stage of parasites (Primaquine and potentially Tafenoquine); for use with the Vivax model only.

Note: if this section is not listed, the following default values are
assumed: pHumanCannotReceive=0, pUseUncomplicated=0,
effectivenessOnUse=1.



<a name="elt-treeUCOfficial"></a> treeUCOfficial
================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day) → [treeUCOfficial](#elt-treeUCOfficial)

```xml
<treeUCOfficial
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</treeUCOfficial>
```
*   [multiple](#elt-multiple)
*   [caseType](#elt-caseType-2)
*   [diagnostic](#elt-diagnostic)
*   [random](#elt-random)
*   [age](#elt-age)
*   [noTreatment](#elt-noTreatment)
*   [treatFailure](#elt-treatFailure)
*   [treatPKPD](#elt-treatPKPD)
*   [treatSimple](#elt-treatSimple)
*   [deploy](#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-treeUCSelfTreat"></a> treeUCSelfTreat
==================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day) → [treeUCSelfTreat](#elt-treeUCSelfTreat)

```xml
<treeUCSelfTreat
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</treeUCSelfTreat>
```
*   [multiple](#elt-multiple)
*   [caseType](#elt-caseType-2)
*   [diagnostic](#elt-diagnostic)
*   [random](#elt-random)
*   [age](#elt-age)
*   [noTreatment](#elt-noTreatment)
*   [treatFailure](#elt-treatFailure)
*   [treatPKPD](#elt-treatPKPD)
*   [treatSimple](#elt-treatSimple)
*   [deploy](#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-cureRateSevere"></a> Cure rate (severe cases)
==========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day) → [cureRateSevere](#elt-cureRateSevere)

```xml
<cureRateSevere
    value=double
  />
```

#### Documentation (element)

The probability of clearing parasites given access to
appropriate (hospital) care, for a severe case.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-treatmentSevere"></a> treatmentSevere
==================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day) → [treatmentSevere](#elt-treatmentSevere)

```xml
<treatmentSevere
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</treatmentSevere>
```
*   [deploy](#elt-deploy-3)
*   [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.


#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.


### Attributes

#### Name
```xml
name=string
```


Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).



<a name="elt-CFR-2"></a> Case fatality rate for inpatients
==========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [CFR](#elt-CFR-2)

```xml
<CFR
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</CFR>
```
*   [group](#elt-group-3)

#### Documentation (element)

Case fatality rate (probability of an inpatient fatality from a
bout of severe malaria, per age-group).


### Attributes

#### interpolation
```xml
interpolation=("none" or "linear")
```


Interpolation algorithm. Normally it is desirable for age-based
values to be continuous w.r.t. age. By default linear interpolation
is used.

With all algorithms except "none", the age groups are converted to a
set of points centred within each age range. Extra
points are added at each end (zero and infinity) to keep value
constant at both ends of the function. A zero-length age group may
be used as a kind of barrier to adjust the distribution; e.g. with
age group boundaries at 15, 20 and 25 years, a (linear) spline would
be drawn between ages 17.5 and 22.5, whereas with boundaries at
15, 20 and 20 years, a spline would be drawn between ages 17.5 and 20
years (may be desired if individuals are assumed to reach adult size
at 20).

Algorithms:
1. none: input values are used directly
2. linear: straight lines (on an age vs. value graph) are used to
interpolate data points.



<a name="elt-pSequelaeInpatient"></a> Probabilities of sequelae in inpatients
=============================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSequelaeInpatient](#elt-pSequelaeInpatient)

```xml
<pSequelaeInpatient
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</pSequelaeInpatient>
```
*   [group](#elt-group-3)

#### Documentation (element)

List of age-specific probabilities of sequelae in inpatients,
during a severe bout of malaria.


### Attributes

#### interpolation
```xml
interpolation=("none" or "linear")
```


Interpolation algorithm. Normally it is desirable for age-based
values to be continuous w.r.t. age. By default linear interpolation
is used.

With all algorithms except "none", the age groups are converted to a
set of points centred within each age range. Extra
points are added at each end (zero and infinity) to keep value
constant at both ends of the function. A zero-length age group may
be used as a kind of barrier to adjust the distribution; e.g. with
age group boundaries at 15, 20 and 25 years, a (linear) spline would
be drawn between ages 17.5 and 22.5, whereas with boundaries at
15, 20 and 20 years, a spline would be drawn between ages 17.5 and 20
years (may be desired if individuals are assumed to reach adult size
at 20).

Algorithms:
1. none: input values are used directly
2. linear: straight lines (on an age vs. value graph) are used to
interpolate data points.



<a name="elt-changeEIR"></a> Change transmission levels
=======================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [changeEIR](#elt-changeEIR)

```xml
<changeEIR
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</changeEIR>
```
*   [timedDeployment](#elt-timedDeployment-2)

#### Documentation (element)

New description of transmission level for models not
supporting vector control interventions. Use of this overrides
previous transmission levels such that human infectiousness no
longer has any feedback effect on transmission. Supplied EIR
data must last until end of simulation.


### Attributes

#### Name of intervention
```xml
name=string
```


Name of intervention



<a name="elt-timedDeployment-2"></a> timedDeployment
====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [changeEIR](#elt-changeEIR) → [timedDeployment](#elt-timedDeployment-2)

```xml
<timedDeployment
    time=string
  >
IN THIS ORDER:
| ( <EIRDaily ... /> )+
</timedDeployment>
```
*   [EIRDaily](#elt-EIRDaily)

#### Documentation (type)

Replacement transmission levels. Disables feedback of
human infectiousness to mosquitoes on further mosquito
to human transmission. Must last until end of simulation.


### Attributes

#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this replacement occurs. See doc on
intervention period and on monitoring/startDate for
details of how times work.

Can be specified in steps, days, years, or as a date
(examples: 15t, 75d, 0.2y, 2000-03-16).



<a name="elt-EIRDaily"></a> EIRDaily
====================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [nonVector](#elt-nonVector) → [EIRDaily](#elt-EIRDaily)

```xml
<EIRDaily
  [ origin=string ]
  >
    double
</EIRDaily>
```

#### Documentation (type)

In the non-vector model, EIR is input as a sequence of daily values.
There must be at least one years' worth of entries (365), and if there
are more, values are wrapped and averaged (i.e. value for first day
of year is taken as the mean of values for days 0, 365+0, 2*365+0,
etc.).


### Attributes

#### Time origin of EIR sequence
```xml
origin=string
```





<a name="elt-importedInfections"></a> Imported infections
=========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections)

```xml
<importedInfections
  [ name=string ]
  >
IN THIS ORDER:
|   <timed ... /> 
</importedInfections>
```
*   [timed](#elt-timed)

#### Documentation (element)

Models importation of P. falciparum infections directly into humans
from an external source. This is infections, not inoculations or
EIR being imported.


### Attributes

#### Name of intervention
```xml
name=string
```


Name of intervention



<a name="elt-timed"></a> Rate of importation
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections) → [timed](#elt-timed)

```xml
<timed
  [ period=string ] DEFAULT VALUE 0
  >
IN THIS ORDER:
| ( <rate ... /> )+
</timed>
```
*   [rate](#elt-rate)

#### Documentation (element)

Rate of case importation, as a step function. Each value is
valid until replaced by the next value.


### Attributes

#### Period of repetition
```xml
period=string
```
**Units:** User defined (default: steps)
**Min:** 0
**Default value:** 0


If period is 0 (or effectively infinite), the last specified
value remains indefinitely in effect, otherwise the times of
all values specified must be less than the period, and values
are repeated modulo period (the step at time 'period+2t'
has same value as the step at '2t', etc.).

Can be specified in steps (e.g. 1t) or days (e.g. 365d).



<a name="elt-rate"></a> rate
============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections) → [timed](#elt-timed) → [rate](#elt-rate)

```xml
<rate
    time=string
  />
```

#### Documentation (type)
A time-rate pair.

### Attributes

#### Time of start
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this importation rate becomes active.

See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).



<a name="elt-insertR_0Case"></a> Insert R_0 case
================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [insertR_0Case](#elt-insertR_0Case)

```xml
<insertR_0Case
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</insertR_0Case>
```
*   [timedDeployment](#elt-timedDeployment-3)

#### Documentation (element)

Used to simulate R_0. First, infections should be eliminated,
immunity removed, and the population given an effective transmission-
blocking vaccine (not done by this intervention). Then this
intervention may be used to: pick one human, infect him, administer
a fully effective Preerythrocytic vaccine and remove
transmission-blocking vaccine effect on this human. Thus only this
one human will be a source of infections in an unprotected population,
and will not reinfected himself.


### Attributes

#### Name of intervention
```xml
name=string
```


Name of intervention



<a name="elt-timedDeployment-3"></a> timedDeployment
====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [insertR_0Case](#elt-insertR_0Case) → [timedDeployment](#elt-timedDeployment-3)

```xml
<timedDeployment
    time=string
  />
```

### Attributes

#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this intervention occurs.

See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).



<a name="elt-uninfectVectors"></a> Uninfect vectors
===================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [uninfectVectors](#elt-uninfectVectors)

```xml
<uninfectVectors
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</uninfectVectors>
```
*   [timedDeployment](#elt-timedDeployment-4)

#### Documentation (element)

Removes all infections from mosquitoes -- resulting in zero EIR to
humans, until such time that mosquitoes are re-infected and become
infectious. Only efficacious in dynamic EIR mode (when changeEIR was
not used).

Hypothetical, but potentially useful to simulate a setting starting
from no infections, but with enough mosquitoes to reach a set
equilibrium of exposure.


### Attributes

#### Name of intervention
```xml
name=string
```


Name of intervention



<a name="elt-timedDeployment-4"></a> timedDeployment
====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [uninfectVectors](#elt-uninfectVectors) → [timedDeployment](#elt-timedDeployment-4)

```xml
<timedDeployment
    time=string
  />
```

### Attributes

#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this intervention occurs.

See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).



<a name="elt-vectorPop"></a> Vector population intervention
===========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop)

```xml
<vectorPop>
IN THIS ORDER:
| ( <intervention ... /> )+
</vectorPop>
```
*   [intervention](#elt-intervention)

#### Documentation (element)
A list of parameterisations of generic vector host-inspecific interventions.


<a name="elt-intervention"></a> intervention
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention)

```xml
<intervention
    name=string
  >
IN THIS ORDER:
|   <description ... /> 
| [ <timed ... /> ]
</intervention>
```
*   [description](#elt-description)
*   [timed](#elt-timed-2)

#### Documentation (type)

An intervention which may have various effects on the vector populations as a whole. (Not host specific.)

Multiple instances of this intervention class are allowed (multiple parameterisations, not just deployments).

Each instance may have multiple deployments. In this case the effects of each instance
are independent (effects are combined) but the effects of multiple deployments of a single
instance are not independent (only the latest deployment has any effect).


### Attributes

#### Name of intervention
```xml
name=string
```


Name of intervention (e.g. larviciding, sugar bait).



<a name="elt-description"></a> description
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description)

```xml
<description>
IN THIS ORDER:
| ( <anopheles ... /> )+
</description>
```
*   [anopheles](#elt-anopheles)


<a name="elt-anopheles"></a> anopheles
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles)

```xml
<anopheles
    mosquito=string
  >
IN ANY ORDER:
| [ <seekingDeathRateIncrease ... /> ]
| [ <probDeathOvipositing ... /> ]
| [ <emergenceReduction ... /> ]
</anopheles>
```
*   [seekingDeathRateIncrease](#elt-seekingDeathRateIncrease)
*   [probDeathOvipositing](#elt-probDeathOvipositing)
*   [emergenceReduction](#elt-emergenceReduction)

#### Documentation (type)

Descriptions of the effects of vector interventions with per-species effects.


### Attributes

#### Species/subspecies/variant name
```xml
mosquito=string
```


Name of the species/subspecies/variant.



<a name="elt-seekingDeathRateIncrease"></a> Proportional increase in deaths while host searching
================================================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [seekingDeathRateIncrease](#elt-seekingDeathRateIncrease)

```xml
<seekingDeathRateIncrease
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</seekingDeathRateIncrease>
```
*   [decay](#elt-decay)

#### Documentation (element)

Describe an effect on the increase in the death rate while host
seeking (mu_vA) due to this intervention.

Enter the rate increase (i.e. if rate increases to 120% of normal,
give 0.2). New death rate while seeking is old × (1 + increase)
where increase is this factor given. Must have increas ≥ -1.


### Attributes

#### Initial proportion increase
```xml
initial=double
```
**Units:** dimensionless
**Min:** -1
**Max:** inf


<a name="elt-decay"></a> decay
==============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [seekingDeathRateIncrease](#elt-seekingDeathRateIncrease) → [decay](#elt-decay)

```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (type)

Specification of decay or survival of a parameter.


### Attributes

#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:

constant: 1

step: 1 for t less than L, otherwise 0

linear: 1 - t/L for t less than L, otherwise 0

exponential: exp( - t/L * log(2) )

weibull: exp( -(t/L)^k * log(2) )

hill: 1 / (1 + (t/L)^k)

smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0


#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).

This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.


#### k
```xml
k=double
```
**Units:** none
**Min:** 0
**Default value:** 1.0


Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.


#### μ (mu)
```xml
mu=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).

Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.


#### σ (sigma)
```xml
sigma=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).



<a name="elt-probDeathOvipositing"></a> Proportion ovipositing mosquitoes killed
================================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [probDeathOvipositing](#elt-probDeathOvipositing)

```xml
<probDeathOvipositing
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</probDeathOvipositing>
```
*   [decay](#elt-decay-2)

#### Documentation (element)

Describe an effect of increased mortality while ovipositing
due to this intervention. Enter the probability of dying due to
this intervention.


### Attributes

#### Initial probability of killing
```xml
initial=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1


<a name="elt-decay-2"></a> decay
================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [probDeathOvipositing](#elt-probDeathOvipositing) → [decay](#elt-decay-2)

```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (type)

Specification of decay or survival of a parameter.


### Attributes

#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:

constant: 1

step: 1 for t less than L, otherwise 0

linear: 1 - t/L for t less than L, otherwise 0

exponential: exp( - t/L * log(2) )

weibull: exp( -(t/L)^k * log(2) )

hill: 1 / (1 + (t/L)^k)

smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0


#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).

This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.


#### k
```xml
k=double
```
**Units:** none
**Min:** 0
**Default value:** 1.0


Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.


#### μ (mu)
```xml
mu=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).

Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.


#### σ (sigma)
```xml
sigma=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).



<a name="elt-emergenceReduction"></a> Proportion of emerging pupa killed
========================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [emergenceReduction](#elt-emergenceReduction)

```xml
<emergenceReduction
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</emergenceReduction>
```
*   [decay](#elt-decay-3)

#### Documentation (element)

Describe an effect on emergence of pupa into adults: this value is the
proportion of emerging pupa which are killed by this intervention.

This can be used as a crude way of modelling larviciding. It ca
also be used to increase emergence by giving a negative value.
The emergence rate is "old rate" × (1 - factor) where factor is the
value given here; thus, for example, using -1 will double emergence.


### Attributes

#### Initial proportion reduction
```xml
initial=double
```
**Units:** dimensionless
**Min:** -inf
**Max:** 1


<a name="elt-decay-3"></a> decay
================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [emergenceReduction](#elt-emergenceReduction) → [decay](#elt-decay-3)

```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (type)

Specification of decay or survival of a parameter.


### Attributes

#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:

constant: 1

step: 1 for t less than L, otherwise 0

linear: 1 - t/L for t less than L, otherwise 0

exponential: exp( - t/L * log(2) )

weibull: exp( -(t/L)^k * log(2) )

hill: 1 / (1 + (t/L)^k)

smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0


#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).

This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.


#### k
```xml
k=double
```
**Units:** none
**Min:** 0
**Default value:** 1.0


Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.


#### μ (mu)
```xml
mu=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).

Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.


#### σ (sigma)
```xml
sigma=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).



<a name="elt-timed-2"></a> Vector population intervention deployment
====================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [timed](#elt-timed-2)

```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*   [deploy](#elt-deploy-4)

#### Documentation (element)

List of timed vector population intervention deployment



<a name="elt-deploy-4"></a> deploy
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [timed](#elt-timed-2) → [deploy](#elt-deploy-4)

```xml
<deploy
    time=string
  />
```

### Attributes

#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this deployment occurs.

See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).



<a name="elt-vectorTrap"></a> Baited trap
=========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap)

```xml
<vectorTrap>
IN THIS ORDER:
| ( <intervention ... /> )+
</vectorTrap>
```
*   [intervention](#elt-intervention-2)

#### Documentation (element)

Traps attract and kill mosquitoes. They are modelled as a
non-human-host where the probability of mosquitoes surviving
feeding is zero (since otherwise the simulator would assume
surviving mosquitoes have had a blood meal), and where this
"host" is initially not present.

Model: each type of trap has has an initial availability
relative to a human and a decay in availability. Each
deployment has a fixed maximum lifespan, after which the
traps from that deployment are removed (it is up to the
user whether this is after availability is effectively zero
or sooner, either coinciding with a redeployment or
causing a reduction in overall effectiveness of traps).



<a name="elt-intervention-2"></a> intervention
==============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2)

```xml
<intervention
  [ name=string ]
  >
IN THIS ORDER:
| ( <description ... /> )+
| [ <timed ... /> ]
</intervention>
```
*   [description](#elt-description-2)
*   [timed](#elt-timed-3)

#### Documentation (type)

Parameters and deployment of one type of trap. In case multiple types
of trap are needed simultaneously, multiple elements can be used. Note
that different types of trap do not interact except that all will
attract mosquitoes.


### Attributes

#### Descriptive name for type of trap
```xml
name=string
```


Optional name for this type of trap



<a name="elt-description-2"></a> Description
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2) → [description](#elt-description-2)

```xml
<description
    mosquito=string
  >
IN THIS ORDER:
|   <relativeAvailability ... /> 
|   <decayOfAvailability ... /> 
</description>
```
*   [relativeAvailability](#elt-relativeAvailability)
*   [decayOfAvailability](#elt-decayOfAvailability)

#### Documentation (element)

Parameters associated with a vector trap intervention, per
mosquito species.


### Attributes

#### Species/subspecies/variant name
```xml
mosquito=string
```


Name of the species/subspecies/variant.



<a name="elt-relativeAvailability"></a> Initial relative availability
=====================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2) → [description](#elt-description-2) → [relativeAvailability](#elt-relativeAvailability)

```xml
<relativeAvailability
    value=double
  />
```

#### Documentation (element)

Describes the availiability of a trap to a
host-seeking mosquito relative to an average
unprotected adult.

I.e. if this parameter is 2, then each trap will on
average attract twice as many mosquitoes as
unprotected adults.

This is the initial availability; it may decay
towards zero depending on the configured
decay function.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-decayOfAvailability"></a> Decay of availability
============================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2) → [description](#elt-description-2) → [decayOfAvailability](#elt-decayOfAvailability)

```xml
<decayOfAvailability
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (element)

Describes how availability decays to zero.

If decay heterogeneity/variance is used, there will be a
sample once-per-deployment (i.e. all traps of the same
deployment will be affected the same way). There is no
support for variances between traps (except in this crude
way, between deployments).


#### Documentation (type)

Specification of decay or survival of a parameter.


### Attributes

#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:

constant: 1

step: 1 for t less than L, otherwise 0

linear: 1 - t/L for t less than L, otherwise 0

exponential: exp( - t/L * log(2) )

weibull: exp( -(t/L)^k * log(2) )

hill: 1 / (1 + (t/L)^k)

smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0


#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).

This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.


#### k
```xml
k=double
```
**Units:** none
**Min:** 0
**Default value:** 1.0


Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.


#### μ (mu)
```xml
mu=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).

Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.


#### σ (sigma)
```xml
sigma=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).



<a name="elt-timed-3"></a> Vector trap intervention deployment
==============================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2) → [timed](#elt-timed-3)

```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )*
</timed>
```
*   [deploy](#elt-deploy-5)

#### Documentation (element)

List of timed vector trap intervention deployment



<a name="elt-deploy-5"></a> deploy
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2) → [timed](#elt-timed-3) → [deploy](#elt-deploy-5)

```xml
<deploy
    ratioToHumans=double
    lifespan=string
  />
```

### Attributes

#### Ratio to humans
```xml
ratioToHumans=double
```
**Min:** 0
**Max:** inf


The number of traps deployed, by this
deployment, per adult human.

E.g. if there are currently 100 traps and 1000
humans, then a ratio of 0.1 will increase the
number of traps to 200.


#### Lifespan
```xml
lifespan=string
```
**Units:** Steps or Days or Years


Life of the trap until replaced or removed, e.g.
"73t" or "1y". After this time period, these traps
will be removed from the simulation.

New deployments do not automatically remove old
traps. Existing traps cannot be refurbished in the
model. It may make sense to make the end-of-life
coincide with a new deployment.



<a name="elt-human"></a> Human-specific interventions
=====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human)

```xml
<human>
IN THIS ORDER:
| ( <component ... /> )+
| ( <deployment ... /> )*
</human>
```
*   [component](#elt-component-2)
*   [deployment](#elt-deployment)

#### Documentation (element)

Encapsulates all interventions whose effects are specific to the
human host: any interventions where target humans may be selected
via population-coverage, age limits and sub-population membership.



<a name="elt-component-2"></a> Component
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2)

```xml
<component
    id=string
  [ name=string ]
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <screen ... /> 
| |   <treatSimple ... /> 
| |   <treatPKPD ... /> 
| |   <decisionTree ... /> 
| |   <PEV ... /> 
| |   <BSV ... /> 
| |   <TBV ... /> 
| |   <ITN ... /> 
| |   <IRS ... /> 
| |   <GVI ... /> 
| | [ <recruitmentOnly ... /> ]
| |   <clearImmunity ... /> 
| [ <subPopRemoval ... /> ]
</component>
```
*   [screen](#elt-screen)
*   [treatSimple](#elt-treatSimple-3)
*   [treatPKPD](#elt-treatPKPD-3)
*   [decisionTree](#elt-decisionTree)
*   [PEV](#elt-PEV)
*   [BSV](#elt-BSV)
*   [TBV](#elt-TBV)
*   [ITN](#elt-ITN)
*   [IRS](#elt-IRS)
*   [GVI](#elt-GVI)
*   [recruitmentOnly](#elt-recruitmentOnly)
*   [clearImmunity](#elt-clearImmunity)
*   [subPopRemoval](#elt-subPopRemoval)

#### Documentation (element)

A parameterisation of an effect achieved by one component of an
intervention. (An intervention is described as the effects of a set
of components plus deployments of those components. This describes
the components individually, not deployments or which components
comprise an intervention.)

Each element describes one component: its effects, decay of the(se)
effect(s), and related stuff (e.g. description of indirect decay
and of usage levels).

Different interventions can deploy the same component to the same
perso. In most cases this will just deploy a fresh instance (e.g. a
new bed net will replace the old (nobody uses multiple bed nets),
or a new drug dose will act on top of previous doses, or in the
case of a vaccine, effect depends on the total number of previous
inoculations (including from other interventions).

Where multiple components of the same type (but with different ids)
are deployed (whether within a single intervention or by multiple
interventions), they act independently (e.g. two bed nets deployed
to a single host would act to reduce attractiveness or survival of
mosquitoes biting that host twice — this may be useful to simulate
some novel vector intervention since the two nets may have separate
parameters).


### Attributes

#### Component identifier
```xml
id=string
```


A short name or code identifying the intervention component
(used to refer to this component when describing an intervention).
Also the id of the sub-population defined as those hosts who have
received this intervention and who haven't subsequently been removed
from the sub-population.


#### Name of component
```xml
name=string
```


An informal name/description for the component



<a name="elt-screen"></a> screen
================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen)

```xml
<screen
    diagnostic=string
  >
IN THIS ORDER:
| ( <positive ... /> )*
| ( <negative ... /> )*
</screen>
```
*   [positive](#elt-positive-2)
*   [negative](#elt-negative-2)

#### Documentation (type)

This can be combined with MDA to achieve mass screen and treat (MSAT)
or other types of mass screening intervention.

When deployed to a host, this simulates a test of patent malaria
(microscopy, RDT or some such), then triggers deployment of whichever
intervention components are configured (deployments for both positive
and negative test outcomes can be configured).

The use of the screening itself is reported (if enabled), but not the
outcome. Deployment of interventions triggered by the screening may
be reported, however.


### Attributes

#### Name of diagnostic
```xml
diagnostic=string
```


Name of a parameterised diagnostic (see scenario/diagnostics).



<a name="elt-positive-2"></a> positive
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [positive](#elt-positive-2)

```xml
<positive
    id=string
  />
```

#### Documentation (type)

The list of components deployed to eligible humans.


### Attributes

#### Identifier
```xml
id=string
```


The identifier (short name) of a component.



<a name="elt-negative-2"></a> negative
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [negative](#elt-negative-2)

```xml
<negative
    id=string
  />
```

#### Documentation (type)

The list of components deployed to eligible humans.


### Attributes

#### Identifier
```xml
id=string
```


The identifier (short name) of a component.



<a name="elt-treatSimple-3"></a> treatSimple
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [treatSimple](#elt-treatSimple-3)

```xml
<treatSimple
    durationLiver=string
    durationBlood=string
  />
```

#### Documentation (type)

Simple treatment model, targetting liver- and/or blood-stage
infections. This is all-or-nothing treatment which, when deploymed,
completely clears all infections of the targetted stages. This makes it
unsuitable for modeling resistance, but suitable for use with simple
infection models.

Infections are considered liver-stage when less than five days old and
blood-stage after that. Effects are described independently for the two
stages.


### Attributes

#### Length of liver-stage effect
```xml
durationLiver=string
```
**Units:** User defined


Controls action on liver-stage infections. 0 means no action, -1 step
is a compatibility option to act like treatment before schema version
32 (which removed infections retrospectively), 1 step or any duration
which equals some whole number of steps n>0 means to clear all
liver-stage infections found on the next 1 or n steps.

Note on -1 compatibility option: the main difference to 1 step
(clearing on the next timestep) is that parasite densities will be
reduced immediately, and thus from the point of view of surveys and
mass screen and treat interventions a peak in density which is
immediately treated through case management will not be seen.

Can be specified in steps (e.g. 1t, -1t) or days (e.g. 5d).


#### Length of blood-stage effect
```xml
durationBlood=string
```
**Units:** User defined


Controls action on blood-stage infections. 0 means no action, -1 step
is a compatibility option to act like treatment before schema version
32 (which removed infections retrospectively), 1 step or any duration
which equals some whole number of steps n>0 means to clear all
blood-stage infections found on the next 1 or n steps.

Note on -1 compatibility option: the main difference to 1 step
(clearing on the next timestep) is that parasite densities will be
reduced immediately, and thus from the point of view of surveys and
mass screen and treat interventions a peak in density which is
immediately treated through case management will not be seen.

Can be specified in steps (e.g. 1t, -1t) or days (e.g. 5d).



<a name="elt-treatPKPD-3"></a> treatPKPD
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [treatPKPD](#elt-treatPKPD-3)

```xml
<treatPKPD
    schedule=string
    dosage=string
  [ delay_h=double ] DEFAULT VALUE 0
  />
```

#### Documentation (type)

A command to administer drugs according to a given schedule and
dosage table, optionally with a delay.


### Attributes

#### Name of treatment schedule
```xml
schedule=string
```


The name of a schedule to use for treatment.


#### Name of dosage table
```xml
dosage=string
```


The name of a dosage table to use for treatment.


#### Delay (hours)
```xml
delay_h=double
```
**Default value:** 0


Optionally, this can be given to delay the start of treatment by a
given number of hours. If not specified, treatment is not delayed. If
a delay is given, all medications within the treatment schedule used
are delayed by this number of hours.



<a name="elt-decisionTree"></a> decisionTree
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree)

```xml
<decisionTree
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</decisionTree>
```
*   [multiple](#elt-multiple)
*   [caseType](#elt-caseType-2)
*   [diagnostic](#elt-diagnostic)
*   [random](#elt-random)
*   [age](#elt-age)
*   [noTreatment](#elt-noTreatment)
*   [treatFailure](#elt-treatFailure)
*   [treatPKPD](#elt-treatPKPD)
*   [treatSimple](#elt-treatSimple)
*   [deploy](#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.


### Attributes

#### Name
```xml
name=string
```


An optional piece of documentation attached to this node.



<a name="elt-PEV"></a> Vaccines
===============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV)

```xml
<PEV>
IN THIS ORDER:
|   <decay ... /> 
|   <efficacyB ... /> 
| ( <initialEfficacy ... /> )+
</PEV>
```
*   [decay](#elt-decay-4)
*   [efficacyB](#elt-efficacyB)
*   [initialEfficacy](#elt-initialEfficacy)

#### Documentation (element)

Pre-erythrocytic vaccine (PEV): prevents a proportion of infections
from commencing.


#### Documentation (type)
Description of a vaccine's effect


<a name="elt-decay-4"></a> Decay of effect
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [decay](#elt-decay-4)

```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (element)

Specification of decay of efficacy. Documentation: see DecayFunction type
or https://github.com/SwissTPH/openmalaria/wiki/ModelDecayFunctions


#### Documentation (type)

Specification of decay or survival of a parameter.


### Attributes

#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:

constant: 1

step: 1 for t less than L, otherwise 0

linear: 1 - t/L for t less than L, otherwise 0

exponential: exp( - t/L * log(2) )

weibull: exp( -(t/L)^k * log(2) )

hill: 1 / (1 + (t/L)^k)

smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0


#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).

This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.


#### k
```xml
k=double
```
**Units:** none
**Min:** 0
**Default value:** 1.0


Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.


#### μ (mu)
```xml
mu=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).

Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.


#### σ (sigma)
```xml
sigma=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).



<a name="elt-efficacyB"></a> Variance parameter for vaccine efficacy
====================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [efficacyB](#elt-efficacyB)

```xml
<efficacyB
    value=double
  />
```

#### Documentation (element)

Measure of variation in vaccine efficacy: efficacy is sampled from
a beta distribution with efficacyB its beta parameter and its alpha
parameter fixed such that the mean is that given by initialEfficacy.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-initialEfficacy"></a> Initial mean efficacy
========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [initialEfficacy](#elt-initialEfficacy)

```xml
<initialEfficacy
    value=double
  />
```

#### Documentation (element)

Mean efficacy values before decay (see efficacyB and decay parameter
descriptions for sampling and decay). The i-th value in this list
is used for the efficacy of the vaccine after the i-th dose. Where
more doses are given than there are values in this list, the last
value is repeated.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-BSV"></a> Vaccines
===============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [BSV](#elt-BSV)

```xml
<BSV>
IN THIS ORDER:
|   <decay ... /> 
|   <efficacyB ... /> 
| ( <initialEfficacy ... /> )+
</BSV>
```
*   [decay](#elt-decay-4)
*   [efficacyB](#elt-efficacyB)
*   [initialEfficacy](#elt-initialEfficacy)

#### Documentation (element)

Blood-stage vaccine (BSV): acts as a killing factor on blood-stage
parasites. Exact action depends on the within host model.


#### Documentation (type)
Description of a vaccine's effect


<a name="elt-TBV"></a> Vaccines
===============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [TBV](#elt-TBV)

```xml
<TBV>
IN THIS ORDER:
|   <decay ... /> 
|   <efficacyB ... /> 
| ( <initialEfficacy ... /> )+
</TBV>
```
*   [decay](#elt-decay-4)
*   [efficacyB](#elt-efficacyB)
*   [initialEfficacy](#elt-initialEfficacy)

#### Documentation (element)

Transmission-blocking vaccine (TBV): one minus this scales the
probability of transmission to mosquitoes


#### Documentation (type)
Description of a vaccine's effect


<a name="elt-ITN"></a> Bed nets
===============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN)

```xml
<ITN>
IN THIS ORDER:
| [ <usage ... /> ]
|   <holeRate ... /> 
|   <ripRate ... /> 
|   <ripFactor ... /> 
|   <initialInsecticide ... /> 
|   <insecticideDecay ... /> 
|   <attritionOfNets ... /> 
| ( <anophelesParams ... /> )+
</ITN>
```
*   [usage](#elt-usage)
*   [holeRate](#elt-holeRate)
*   [ripRate](#elt-ripRate)
*   [ripFactor](#elt-ripFactor)
*   [initialInsecticide](#elt-initialInsecticide)
*   [insecticideDecay](#elt-insecticideDecay)
*   [attritionOfNets](#elt-attritionOfNets)
*   [anophelesParams](#elt-anophelesParams)

#### Documentation (element)

Description of bed-net interventions (ITNs, LLINs).



<a name="elt-usage"></a> Proportion of time nets are used by humans
===================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [usage](#elt-usage)

```xml
<usage
    value=double
  />
```

#### Documentation (element)

Usage of nets by humans, from 0 to 1.

At the moment this is constant across humans and deterministic:
relative attractiveness and survival factors are
base*(1-usage*propActing) + intervention_factor*usage*propActing.

See also "propActing" (proportion of bits for which net acts).


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-holeRate"></a> Rate at which holes are made
========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [holeRate](#elt-holeRate)

```xml
<holeRate
    mean=double
    sigma=double
  />
```

#### Documentation (element)

The rate at which new holes are made in nets.

nHoles(t) = nHoles(t-1) + X where X~Pois(R/T) where T is the number
of time-steps per year. R is sampled from
log-normal: R ~ log N( log(mean)-sigma²/2, sigma² ) and is covariant
with ripRate and insecticideDecay. (To be exact, a single Gaussian
sample is taken, adjusted for each sigma then exponentiated.)


#### Documentation (type)

Parameters of a log-normal distribution.

Variates are sampled as: X ~ ln N( log(mean)-sigma²/2, sigma² ).

Equivalent R sample: rlnorm(n, log(m) - s*s/2, s)


### Attributes

#### mean
```xml
mean=double
```
**Units:** (same as base units)


The mean of the lognormal distribution.


#### sigma
```xml
sigma=double
```


Sigma parameter of the lognormal distribution; sigma squared is the
variance of the log of samples.



<a name="elt-ripRate"></a> Rate at which holes are enlarged
===========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [ripRate](#elt-ripRate)

```xml
<ripRate
    mean=double
    sigma=double
  />
```

#### Documentation (element)

Each existing hole has a probability of being ripped bigger according
to a Poisson process with this rate as (only) parameter.

New rips occur in a net at rate X~Pois(h×R/T) where h is the number
of existing holes and T the number of time-steps per year. R is
sampled from log-normal: R ~ log N( log(mean)-sigma²/2, sigma² )
and is covariant with holeRate and insecticideDecay. (To be exact, a
single Gaussian sample is taken, adjusted for the each and sigma
then exponentiated.)


#### Documentation (type)

Parameters of a log-normal distribution.

Variates are sampled as: X ~ ln N( log(mean)-sigma²/2, sigma² ).

Equivalent R sample: rlnorm(n, log(m) - s*s/2, s)


### Attributes

#### mean
```xml
mean=double
```
**Units:** (same as base units)


The mean of the lognormal distribution.


#### sigma
```xml
sigma=double
```


Sigma parameter of the lognormal distribution; sigma squared is the
variance of the log of samples.



<a name="elt-ripFactor"></a> Rip factor
=======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [ripFactor](#elt-ripFactor)

```xml
<ripFactor
    value=double
  />
```

#### Documentation (element)

This factor expresses how important rips are in increasing the hole.

The hole index of a net is h + F×x where h and x are the total numbers
of holes and rips respectively and F is the rip factor.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-initialInsecticide"></a> Initial insecticide
=========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [initialInsecticide](#elt-initialInsecticide)

```xml
<initialInsecticide
    mu=double
    sigma=double
  />
```

#### Documentation (element)

The insecticide concentration of new nets is Gaussian distributed with
mean "mu" and a standard deviation "sigma". The standard deviation
should be small relative to the mean to avoid negative initial
concentration. Any negative values sampled are set to 0.


#### Documentation (type)

Parameters of a normal distribution.

Variates are sampled as: X ~ N( mu, sigma² ).


### Attributes

#### mu
```xml
mu=double
```
**Units:** (same as base units)


The mean of the normal distribution.


#### sigma
```xml
sigma=double
```
**Units:** (same as base units)


The standard deviation of variates.



<a name="elt-insecticideDecay"></a> Decay of insecticide
========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [insecticideDecay](#elt-insecticideDecay)

```xml
<insecticideDecay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (element)

Decay curve for insecticide content of nets. Documentation: see DecayFunction
type or https://github.com/SwissTPH/openmalaria/wiki/ModelDecayFunctions

The distribution of decay rates over nets is covariant with the
distribution of ripRate and holeRate over nets. This distribution is
generated by taking one sample per net from a Gaussian distribution
with mean 0 and standard deviation 1. For each variable, the sample
is multiplied by the respective sigma and a constant added such that,
once exponentiated, the mean of the variable over nets is 1. The
variable is then exponentiated and multiplied by the required mean
rate for the respective variable.


#### Documentation (type)

Specification of decay or survival of a parameter.


### Attributes

#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:

constant: 1

step: 1 for t less than L, otherwise 0

linear: 1 - t/L for t less than L, otherwise 0

exponential: exp( - t/L * log(2) )

weibull: exp( -(t/L)^k * log(2) )

hill: 1 / (1 + (t/L)^k)

smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0


#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).

This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.


#### k
```xml
k=double
```
**Units:** none
**Min:** 0
**Default value:** 1.0


Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.


#### μ (mu)
```xml
mu=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).

Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.


#### σ (sigma)
```xml
sigma=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).



<a name="elt-attritionOfNets"></a> Attrition of nets
====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [attritionOfNets](#elt-attritionOfNets)

```xml
<attritionOfNets
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (element)

Specifies the rate at which nets are disposed of over time.
Documentation: see DecayFunction type or
https://github.com/SwissTPH/openmalaria/wiki/ModelDecayFunctions

In the current model, nets are disposed of randomly (no correlation
with state of decay) such that the chance of each net surviving until
age t is the value of this decay function at time t. Equivalently
(where a large number of nets are distributed at the same time), the
proportion of nets remaining in use should match this decay function
over time.

Humans are removed from the intervention component's sub-population
on disposal (attrition) of their nets. Currently this event is not 
reported.


#### Documentation (type)

Specification of decay or survival of a parameter.


### Attributes

#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:

constant: 1

step: 1 for t less than L, otherwise 0

linear: 1 - t/L for t less than L, otherwise 0

exponential: exp( - t/L * log(2) )

weibull: exp( -(t/L)^k * log(2) )

hill: 1 / (1 + (t/L)^k)

smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0


#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).

This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.


#### k
```xml
k=double
```
**Units:** none
**Min:** 0
**Default value:** 1.0


Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.


#### μ (mu)
```xml
mu=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).

Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.


#### σ (sigma)
```xml
sigma=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).



<a name="elt-anophelesParams"></a> anophelesParams
==================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams)

```xml
<anophelesParams
    mosquito=string
  [ propActive=double ] DEFAULT VALUE 1
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <deterrency ... /> 
| |   <twoStageDeterrency ... /> 
|   <preprandialKillingEffect ... /> 
|   <postprandialKillingEffect ... /> 
</anophelesParams>
```
*   [deterrency](#elt-deterrency)
*   [twoStageDeterrency](#elt-twoStageDeterrency)
*   [preprandialKillingEffect](#elt-preprandialKillingEffect)
*   [postprandialKillingEffect](#elt-postprandialKillingEffect)

### Attributes

#### Mosquito species
```xml
mosquito=string
```


Name of the affected anopheles-mosquito species.


#### Proportion of bites for which net acts
```xml
propActive=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1
**Default value:** 1


The proportion of bites, when nets are in use, for which the net
has any action whatsoever on the mosquito.

At the moment this is constant across humans and deterministic:
relative attractiveness and survival factors are
base*(1-usage*propActing) + intervention_factor*usage*propActing.

See also "usage" (proportion of time nets are used by humans).



<a name="elt-deterrency"></a> Relative attractiveness
=====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [deterrency](#elt-deterrency)

```xml
<deterrency
    holeFactor=double
    interactionFactor=double
    holeScalingFactor=double
  />
```

#### Documentation (element)

Effect of net on attractiveness of humans to mosquitoes relative to
an unprotected adult human. Parameterisations should take into
account that mosquitoes do not always bite indoors.

Attractiveness of the human is multiplied by
exp(log(H)×h + log(P)×p + log(I)×h×p
where H, P and I are the hole, insecticide and interaction factors
respectively, h=exp(-holeIndex×holeScalingFactor) and
p=1−exp(-insecticideContent×insecticideScalingFactor).


### Attributes

#### Hole factor
```xml
holeFactor=double
```
**Units:** none
**Max:** 1


Value expected to be at least 0. Negative values are not
necessarily invalid, but allow nets to increase transmission.


#### Interaction factor
```xml
interactionFactor=double
```
**Units:** none
**Max:** 1


holeFactor + insecticideFactor + interactionFactor must not be greater
than 1, and is expected to be at least 0. A negative value is not
necessarily invalid, but allows nets to increase transmission.


#### Hole scaling factor
```xml
holeScalingFactor=double
```
**Units:** none
**Min:** 0


<a name="elt-twoStageDeterrency"></a> Relative attractiveness
=============================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency)

```xml
<twoStageDeterrency>
IN ANY ORDER:
|   <entering ... /> 
|   <attacking ... /> 
</twoStageDeterrency>
```
*   [entering](#elt-entering)
*   [attacking](#elt-attacking)

#### Documentation (element)

Effect of net on attractiveness of humans to mosquitoes relative to
an unprotected adult human. Parameterisations should take into
account that mosquitoes do not always bite indoors.

This deterrency model multiplies human attractiveness by
pEnt×pAtt divided by a base factor to normalise the output to
1 when there are no nets.



<a name="elt-entering"></a> RA (entering)
=========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [entering](#elt-entering)

```xml
<entering
    insecticideFactor=double
    insecticideScalingFactor=double
  />
```

#### Documentation (element)

pEnt represents the relative probability of entering due to
ITNs: pEnt = exp(log(P)×p) where P is the insecticide
factor and 
p=1−exp(-insecticideContent×insecticideScalingFactor).


### Attributes

#### Insecticide factor
```xml
insecticideFactor=double
```
**Units:** none
**Max:** 1


Value expected to be at least 0. Negative values are not
necessarily invalid, but allow nets to increase transmission.


#### Insecticide scaling factor
```xml
insecticideScalingFactor=double
```
**Units:** none
**Min:** 0


<a name="elt-attacking"></a> RA (attacking)
===========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [attacking](#elt-attacking)

```xml
<attacking
    baseFactor=double
  />
```

#### Documentation (element)

pAtt represents the relative probability of attacking a human
after entering a house due to ITNs (i.e. of feeding/dying vs.
flying off): pAtt = B + H×h + P×p + I×h×p
where B is the base (without net) probability; H, P and
I are the hole, insecticide and interaction factors
respectively, h=exp(-holeIndex×holeScalingFactor) and
p=1−exp(-insecticideContent×insecticideScalingFactor).


### Attributes

#### Probability of mosquito death without intervention
```xml
baseFactor=double
```
**Units:** dimensionless


<a name="elt-preprandialKillingEffect"></a> Pre-prandial killing effect
=======================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [preprandialKillingEffect](#elt-preprandialKillingEffect)

```xml
<preprandialKillingEffect
    baseFactor=double
  />
```

#### Documentation (element)

Effect of net on survival mosquitoes as they seek to bite a human
after choosing that human, relative to the same person not
sleeping under a net. Parameterisations should take into
account that mosquitoes do not always bite indoors.

Killing proportion is calculated as K = B + H×h + P×p + I×h×p
where B is the base (without net) probability of death,
H, P and I are the hole, insecticide and interaction factors
respectively, h=exp(-holeIndex×holeScalingFactor) and
p=1−exp(-insecticideContent×insecticideScalingFactor).

Survival of mosquitoes is adjusted via multiplication by (1−K) / (1−B).
To keep this in the range [0,1], we require that B+H ≤ 1, B+P ≤ 1,
B+H+P+I ≤ 1, H ≥ 0, P ≥ 0 and H+P+I ≥ 0.


### Attributes

#### Probability of mosquito death without intervention
```xml
baseFactor=double
```
**Units:** dimensionless


<a name="elt-postprandialKillingEffect"></a> Post-prandial killing effect
=========================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [postprandialKillingEffect](#elt-postprandialKillingEffect)

```xml
<postprandialKillingEffect
    baseFactor=double
  />
```

#### Documentation (element)

Effect of net on survival mosquitoes as they seek to escape from
a human host and rest after a blood meal, relative to the same
person not sleeping under a net. Parameterisations should take
into account that mosquitoes do not always bite indoors.

Killing proportion is calculated as K = B + H×h + P×p + I×h×p
where B is the base (without net) probability of death,
H, P and I are the hole, insecticide and interaction factors
respectively, h=exp(-holeIndex×holeScalingFactor) and
p=1−exp(-insecticideContent×insecticideScalingFactor).

Survival of mosquitoes is adjusted via multiplication by (1−K) / (1−B).
To keep this in the range [0,1], we require that B+H ≤ 1, B+P ≤ 1,
B+H+P+I ≤ 1, H ≥ 0, P ≥ 0 and H+P+I ≥ 0.


### Attributes

#### Probability of mosquito death without intervention
```xml
baseFactor=double
```
**Units:** dimensionless


<a name="elt-IRS"></a> Indoor residual spraying
===============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS)

```xml
<IRS>
IN THIS ORDER:
| [ <usage ... /> ]
|   <initialInsecticide ... /> 
|   <insecticideDecay ... /> 
| ( <anophelesParams ... /> )+
</IRS>
```
*   [usage](#elt-usage-2)
*   [initialInsecticide](#elt-initialInsecticide-2)
*   [insecticideDecay](#elt-insecticideDecay-2)
*   [anophelesParams](#elt-anophelesParams-2)

#### Documentation (element)

Description of indoor residual spraying interventions.


#### Documentation (type)

Description of effect for the more complex and probably more realistic
Briet model: IRS has three effects, whos strength is calculated as a
function of surviving insecticide content.



<a name="elt-usage-2"></a> Proportion of Indoor residual spraying (IRS) interventions
=====================================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [usage](#elt-usage-2)

```xml
<usage
    value=double
  />
```

#### Documentation (element)

Usage of Indoor residual spraying (IRS) interventions, from 0 to 1.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-initialInsecticide-2"></a> Initial insecticide
===========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [initialInsecticide](#elt-initialInsecticide-2)

```xml
<initialInsecticide
    mu=double
    sigma=double
  />
```

#### Documentation (element)

The insecticide concentration of IRS (at time of spraying) is
Gaussian distributed with mean "mu" and a standard deviation "sigma".
The standard deviation should be small relative to the mean to avoid
negative initial concentration. Any negative values sampled are set
to 0.


#### Documentation (type)

Parameters of a normal distribution.

Variates are sampled as: X ~ N( mu, sigma² ).


### Attributes

#### mu
```xml
mu=double
```
**Units:** (same as base units)


The mean of the normal distribution.


#### sigma
```xml
sigma=double
```
**Units:** (same as base units)


The standard deviation of variates.



<a name="elt-insecticideDecay-2"></a> Decay of insecticide
==========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [insecticideDecay](#elt-insecticideDecay-2)

```xml
<insecticideDecay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (element)

Decay curve for insecticide content of IRS. Documentation: see DecayFunction
type or https://github.com/SwissTPH/openmalaria/wiki/ModelDecayFunctions


#### Documentation (type)

Specification of decay or survival of a parameter.


### Attributes

#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:

constant: 1

step: 1 for t less than L, otherwise 0

linear: 1 - t/L for t less than L, otherwise 0

exponential: exp( - t/L * log(2) )

weibull: exp( -(t/L)^k * log(2) )

hill: 1 / (1 + (t/L)^k)

smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0


#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).

This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.


#### k
```xml
k=double
```
**Units:** none
**Min:** 0
**Default value:** 1.0


Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.


#### μ (mu)
```xml
mu=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).

Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.


#### σ (sigma)
```xml
sigma=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).



<a name="elt-anophelesParams-2"></a> Per-mosquito species parameters
====================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2)

```xml
<anophelesParams
    mosquito=string
  [ propActive=double ] DEFAULT VALUE 1
  >
IN THIS ORDER:
|   <deterrency ... /> 
|   <preprandialKillingEffect ... /> 
|   <postprandialKillingEffect ... /> 
</anophelesParams>
```
*   [deterrency](#elt-deterrency-2)
*   [preprandialKillingEffect](#elt-preprandialKillingEffect-2)
*   [postprandialKillingEffect](#elt-postprandialKillingEffect-2)

### Attributes

#### Mosquito species
```xml
mosquito=string
```


Name of the affected anopheles-mosquito species.


#### Proportion of bites for which IRS acts
```xml
propActive=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1
**Default value:** 1


The proportion of bites for which the IRS
has any action whatsoever on the mosquito.

At the moment this is constant across humans and deterministic:
relative attractiveness and survival factors are
base*(1-propActing) + intervention_factor*propActing.



<a name="elt-deterrency-2"></a> Relative attractiveness
=======================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [deterrency](#elt-deterrency-2)

```xml
<deterrency
    insecticideFactor=double
    insecticideScalingFactor=double
  />
```

#### Documentation (element)

Effect of IRS on attractiveness of humans to mosquitoes relative to
an unprotected adult human. Parameterisations should take into
account that mosquitoes do not always bite indoors.

Attractiveness of the human is multiplied by exp(P×log(p))
where P is the insecticide factor,
p=1−exp(-insecticideContent×insecticideScalingFactor).


### Attributes

#### Insecticide factor
```xml
insecticideFactor=double
```
**Units:** none
**Max:** 1


Value expected to be at least 0. Negative values are not
necessarily invalid, but allow nets to increase transmission.


#### Insecticide scaling factor
```xml
insecticideScalingFactor=double
```
**Units:** none
**Min:** 0


<a name="elt-preprandialKillingEffect-2"></a> Pre-prandial killing effect
=========================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [preprandialKillingEffect](#elt-preprandialKillingEffect-2)

```xml
<preprandialKillingEffect
    baseFactor=double
  />
```

#### Documentation (element)

Effect of IRS on survival mosquitoes as they seek to bite a human
after choosing that human, relative to the same person not
protected by IRS. Parameterisations should take into account
that mosquitoes do not always bite indoors. This parameter has
been added since some data shows IRS to have a preprandial
killing effect.

Killing proportion is calculated as K = B + P×p where B is the
base (without protection) probability of death, and P is the
insecticide factor,
p=1−exp(-insecticideContent×insecticideScalingFactor).

Survival of mosquitoes is adjusted via multiplication by (1−K) / (1−B).
To keep this in the range [0,1], we require that B+P ≤ 1 and P ≥ 0.


### Attributes

#### Probability of mosquito death without intervention
```xml
baseFactor=double
```
**Units:** dimensionless


<a name="elt-postprandialKillingEffect-2"></a> Post-prandial killing effect
===========================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [postprandialKillingEffect](#elt-postprandialKillingEffect-2)

```xml
<postprandialKillingEffect
    baseFactor=double
  />
```

#### Documentation (element)

Effect of IRS on survival mosquitoes as they seek to escape from
a human host and rest after a blood meal, relative to the same
person not protected by IRS. Parameterisations should take
into account that mosquitoes do not always bite indoors.

Killing proportion is calculated as K = B + P×p where B is the
base (without protection) probability of death, and P is the
insecticide factor,
p=1−exp(-insecticideContent×insecticideScalingFactor).

Survival of mosquitoes is adjusted via multiplication by (1−K) / (1−B).
To keep this in the range [0,1], we require that B+P ≤ 1 and P ≥ 0.


### Attributes

#### Probability of mosquito death without intervention
```xml
baseFactor=double
```
**Units:** dimensionless


<a name="elt-GVI"></a> Generic vector intervention
==================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI)

```xml
<GVI>
IN THIS ORDER:
| [ <usage ... /> ]
|   <decay ... /> 
| ( <anophelesParams ... /> )+
</GVI>
```
*   [usage](#elt-usage-3)
*   [decay](#elt-decay-5)
*   [anophelesParams](#elt-anophelesParams-3)

#### Documentation (element)

Low-level description of intervention effects on vectors (i.e.
mosquitoes). Can be used to describe simple ITN or IRS
interventions (though more complex models are available for these
interventions) or other interventions such as mosquito repellant
or ivermectin.

Note that all actions of this intervention component will decay
according to a single decay function. If independant decay is
wanted, a separate component can be used for each action.



<a name="elt-usage-3"></a> Proportion of generic vector interventions
=====================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [usage](#elt-usage-3)

```xml
<usage
    value=double
  />
```

#### Documentation (element)

Usage of Generic vector interventions, from 0 to 1.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-decay-5"></a> Decay
================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [decay](#elt-decay-5)

```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (element)

Description of decay of all intervention effects.
Documentation: see DecayFunction type or
https://github.com/SwissTPH/openmalaria/wiki/ModelDecayFunctions


#### Documentation (type)

Specification of decay or survival of a parameter.


### Attributes

#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:

constant: 1

step: 1 for t less than L, otherwise 0

linear: 1 - t/L for t less than L, otherwise 0

exponential: exp( - t/L * log(2) )

weibull: exp( -(t/L)^k * log(2) )

hill: 1 / (1 + (t/L)^k)

smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0


#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).

This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.


#### k
```xml
k=double
```
**Units:** none
**Min:** 0
**Default value:** 1.0


Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.


#### μ (mu)
```xml
mu=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).

Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.


#### σ (sigma)
```xml
sigma=double
```
**Min:** 0
**Default value:** 0


If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.

The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).



<a name="elt-anophelesParams-3"></a> Per-mosquito species parameters
====================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3)

```xml
<anophelesParams
    mosquito=string
  [ propActive=double ] DEFAULT VALUE 1
  >
IN THIS ORDER:
| [ <deterrency ... /> ]
| [ <preprandialKillingEffect ... /> ]
| [ <postprandialKillingEffect ... /> ]
</anophelesParams>
```
*   [deterrency](#elt-deterrency-3)
*   [preprandialKillingEffect](#elt-preprandialKillingEffect-3)
*   [postprandialKillingEffect](#elt-postprandialKillingEffect-3)

### Attributes

#### Mosquito species
```xml
mosquito=string
```


Name of the affected anopheles-mosquito species.


#### Proportion of bites for which IRS acts
```xml
propActive=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1
**Default value:** 1


The proportion of bites for which the IRS
has any action whatsoever on the mosquito.

At the moment this is constant across humans and deterministic:
relative attractiveness and survival factors are
base*(1-propActing) + intervention_factor*propActing.



<a name="elt-deterrency-3"></a> Relative attractiveness
=======================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [deterrency](#elt-deterrency-3)

```xml
<deterrency
    value=double
  />
```

#### Documentation (element)

Effect of IRS on attractiveness of humans to mosquitoes relative to
an unprotected adult human. Parameterisations should take into
account that mosquitoes do not always bite indoors.

Attractiveness of the human is multiplied this factor times
survival of effect.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-preprandialKillingEffect-3"></a> Pre-prandial killing effect
=========================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [preprandialKillingEffect](#elt-preprandialKillingEffect-3)

```xml
<preprandialKillingEffect
    value=double
  />
```

#### Documentation (element)

Effect of IRS on survival mosquitoes as they seek to bite a human
after choosing that human, relative to the same person not
protected by IRS. Parameterisations should take into account
that mosquitoes do not always bite indoors. This parameter has
been added since some data shows IRS to have a preprandial
killing effect.

Killing proportion is this factor multiplied by survival of effect.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-postprandialKillingEffect-3"></a> Post-prandial killing effect
===========================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [postprandialKillingEffect](#elt-postprandialKillingEffect-3)

```xml
<postprandialKillingEffect
    value=double
  />
```

#### Documentation (element)

Effect of IRS on survival mosquitoes as they seek to escape from
a human host and rest after a blood meal, relative to the same
person not protected by IRS. Parameterisations should take
into account that mosquitoes do not always bite indoors.

Killing proportion is this factor multiplied by survival of effect.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-recruitmentOnly"></a> Recruitment only
===================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [recruitmentOnly](#elt-recruitmentOnly)

```xml
<recruitmentOnly/>
```

#### Documentation (element)

Recruitment of a host into a sub-population.

All human-targeting intervention deployments recruit simulated
humans into a sub-population which can be used for the purposes
of cumulative deployment, deployment only to a sub-population and
defining a cohort. This pseudo-intervention can be used to define
a sub-population without also deploying some intervention.



<a name="elt-clearImmunity"></a> Clear Immunity
===============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [clearImmunity](#elt-clearImmunity)

```xml
<clearImmunity/>
```

#### Documentation (element)

Removes all exposure-related immunitsy gained over time by hosts
without removing infections (or affecting the ability to gain
immunity through exposure).

Hypothetical, but potentially useful to simulate scenarios with
unprotected humans.



<a name="elt-subPopRemoval"></a> subPopRemoval
==============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [subPopRemoval](#elt-subPopRemoval)

```xml
<subPopRemoval
  [ onFirstBout=boolean ] DEFAULT VALUE false
  [ onFirstTreatment=boolean ] DEFAULT VALUE false
  [ onFirstInfection=boolean ] DEFAULT VALUE false
  [ afterYears=double ]
  />
```

#### Documentation (type)

Each human intervention component corresponds to a sub-population:
those who have received or are considered to be protected by the
intervention component. Humans automatically become members of this
sub-population when receiving an intervention component; this element
controls how humans are removed from the sub-population.

ITN attrition also removes humans from sub-populations.

Note that sub-populations do not directly correspond to an
intervention's effects: lack of effectiveness does not imply removal
from the sub-population (except as explicitly configured here) and
removal from the sub-population does not halt an intervention's
effects.

Sub-populations may be used to define a cohort, to restrict deployment
of other interventions and to use cumulative deployment mode. A sub-
population may or may not correspond (roughly) to humans protected by
some intervention.


### Attributes

#### Time to first episode only
```xml
onFirstBout=boolean
```
**Default value:** false


If true, remove individuals from the sub-population at the start of
the first episode (start of a clinical bout) since they were
recruited into the sub-population. This is intended for cohort
studies which measure time to the first episode, using active
case detection.

Reports delayed due to health-system memory are forced out when this
occurs. Note that this can increase the number of uncomplicated cases
reported across the entire population; for this reason reports are
not forced on recruitment or most removal options.

This does not prevent re-recruitment in the case that recruitment
settings could conceivably recruit the same individual twice.


#### Time to first treatment only
```xml
onFirstTreatment=boolean
```
**Default value:** false


If true, remove individuals from the sub-population when they first
seektreatment since they were recruited into the sub-population. This
is intended for cohort studies which measure the time to first
episode, using passive case detection.

Reports delayed due to health-system memory are forced out when this
occurs. Note that this can increase the number of uncomplicated cases
reported across the entire population; for this reason reports are
not forced on recruitment or most removal options.

This does not prevent re-recruitment in the case that recruitment
settings could conceivably recruit the same individual twice.


#### Time to first infection only
```xml
onFirstInfection=boolean
```
**Default value:** false


If true, remove individuals from the sub-population at completion of
the first survey in which they present with a patent infection since
they were recruited into the sub-population. This intended for cohort
studies which measure time to the first infection, using active
case detection.

Reports delayed due to health-system memory are forced out when this
occurs. Note that this can increase the number of uncomplicated cases
reported across the entire population; for this reason reports are
not forced on recruitment or most removal options.

This does not prevent re-recruitment in the case that recruitment settings could
conceivably recruit the same individual twice.


#### Remove from sub-population after
```xml
afterYears=double
```
**Units:** Years
**Min:** 0


If given, membership to the sub-population of humans who have
received this intervention component expires after the given number of
years. Note that future deployments renew membership (e.g. if this
parameter is 4 years and the intervention is redeployed 3 years from
now, expiry happens after 7 years).

This provides a crude way of modelling a cohort protected by some
intervention. A few interventions provide more detailed ways of
modelling expiry of protection. In any case, "expiry of protection"
is an abstract concept and does not imply that all protection has
ceased, even in the simulator.

This may also be useful for cumulative deployment.

Minimum duration is zero, which implies the human is effectively
never a member of the sub-population; a duration of one timestep
implies the human is a member of the sub-population while any futher
interventions are deployed on the same time as this human becomes a
member and on the next update of the human (including transmission
and health system events) but not beyond that. If this attribute is
not given, the simulated human is a member until death or some other
option triggers removal.

Input is rounded to the nearest time step.



<a name="elt-deployment"></a> Deployment
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment)

```xml
<deployment
  [ name=string ]
  >
IN THIS ORDER:
| ( <component ... /> )+
| ( <condition ... /> )*
| ( <continuous ... /> )*
| ( <timed ... /> )*
</deployment>
```
*   [component](#elt-component-3)
*   [condition](#elt-condition)
*   [continuous](#elt-continuous-2)
*   [timed](#elt-timed-4)

#### Documentation (element)

This element describes deployment of an intervention: which
components are deployed, how humans are selected for deployment
(via timed or age-based deployment) as well as a few additional
restrictions (e.g. vaccine dosing restrictions).

All components deployed by this intervention are deployed to the
same people (each timed or continuous deployment selects recipients
and then gives each recipient all components of the intervention).


### Attributes

#### Intervention name
```xml
name=string
```

Name of intervention


<a name="elt-component-3"></a> component
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [component](#elt-component-3)

```xml
<component
    id=string
  />
```

#### Documentation (type)

The list of components deployed to eligible humans.


### Attributes

#### Identifier
```xml
id=string
```


The identifier (short name) of a component.



<a name="elt-condition"></a> Condition
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [condition](#elt-condition)

```xml
<condition
    measure=string
  [ minValue=double ]
  [ maxValue=double ]
    initialState=boolean
  />
```

#### Documentation (element)

If conditions are specified, deployment of this intervention will only go ahead
if all specified conditions are true. Condition statements are evaluated only
during surveys, so deployment is enabled or disabled depending on the results
of the most recent survey. So called *unreported surveys* can be used to
reevaluate conditions without increasing granularity of output.

Conditions are evaluated for the whole population, not for individual age-groups
or cohorts.

This affects all types of deployment.


### Attributes

#### Measure
```xml
measure=string
```


The monitoring measure to test. Not all measures are available for use.


#### Minimum value
```xml
minValue=double
```


Minimum value. If specified, the measured variable must be greater than this
value for the condition to be satisfied.


#### Maximum value
```xml
maxValue=double
```


Maximum value. If specified, the measured variable must be less than this
value for the condition to be satisfied.


#### Initial state
```xml
initialState=boolean
```


Whether this condition is considered true or false before updated by a survey.



<a name="elt-continuous-2"></a> Age-based (continuous) deployment
=================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2)

```xml
<continuous>
IN THIS ORDER:
| [ <restrictToSubPop ... /> ]
| ( <deploy ... /> )+
</continuous>
```
*   [restrictToSubPop](#elt-restrictToSubPop)
*   [deploy](#elt-deploy-6)

#### Documentation (element)
List of ages at which deployment takes place
(through EPI, post-natal and school-based programmes, etc.).

A sub-population restriction may be added as a property of the
list of continuous deployments.



<a name="elt-restrictToSubPop"></a> restrictToSubPop
====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2) → [restrictToSubPop](#elt-restrictToSubPop)

```xml
<restrictToSubPop
    id=string
  [ complement=boolean ] DEFAULT VALUE false
  />
```

#### Documentation (type)

If this element is specified, deployment is restricted to some
sub-population (specified via the "id" attribute); otherwise the
target population is the entire simulated population. Either way, other
deployment restrictions (age, time, number of vaccine doeses) still
apply.


### Attributes

#### Sub-population identifier
```xml
id=string
```


The identifier (short name) of the sub-population (i.e. the "id" of
some intervention component). Also see the "complement" attribute.


#### Complement
```xml
complement=boolean
```
**Default value:** false


If this is not specified or is false, deployment is restricted to the
sub-population of people protected by the intervention component
who's id is given. If complement is set to true, deployment is
instead restricted to the complement of that sub-population, i.e. to
those 


<a name="elt-deploy-6"></a> deploy
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2) → [deploy](#elt-deploy-6)

```xml
<deploy
    targetAgeYrs=double
  [ begin=string ]
  [ end=string ]
  />
```

### Attributes

#### Target age
```xml
targetAgeYrs=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Target age of intervention.

Input is rounded to the nearest time step.


#### First time active
```xml
begin=string
```
**Units:** User defined (defauls to steps)


First time at which this deployment is active. If not specified,
deployment starts at the beginning of the intervention period.

See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).


#### End step
```xml
end=string
```
**Units:** User defined (defauls to steps)


End of the period during which the intervention is active (to be
exact, the first step of the intervention period at which the
item becomes inactive). If not specified, deployment never
ceases after starting during the simulation.

See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).



<a name="elt-timed-4"></a> Mass (timed) deployment
==================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-4)

```xml
<timed>
IN THIS ORDER:
| [ <restrictToSubPop ... /> ]
| [ <cumulativeCoverage ... /> ]
| ( <deploy ... /> )+
</timed>
```
*   [restrictToSubPop](#elt-restrictToSubPop-2)
*   [cumulativeCoverage](#elt-cumulativeCoverage)
*   [deploy](#elt-deploy-7)

#### Documentation (element)

List of timed deployments of the intervention (that is, of
deployment campaigns).

Cumulative deployment mode can be specified for all deployments in a timed list.
To allow multiple cumulative deployment descriptions, the entire timed list
may be repeated.



<a name="elt-restrictToSubPop-2"></a> restrictToSubPop
======================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-4) → [restrictToSubPop](#elt-restrictToSubPop-2)

```xml
<restrictToSubPop
    id=string
  [ complement=boolean ] DEFAULT VALUE false
  />
```

#### Documentation (type)

If this element is specified, deployment is restricted to some
sub-population (specified via the "id" attribute); otherwise the
target population is the entire simulated population. Either way, other
deployment restrictions (age, time, number of vaccine doeses) still
apply.


### Attributes

#### Sub-population identifier
```xml
id=string
```


The identifier (short name) of the sub-population (i.e. the "id" of
some intervention component). Also see the "complement" attribute.


#### Complement
```xml
complement=boolean
```
**Default value:** false


If this is not specified or is false, deployment is restricted to the
sub-population of people protected by the intervention component
who's id is given. If complement is set to true, deployment is
instead restricted to the complement of that sub-population, i.e. to
those 


<a name="elt-cumulativeCoverage"></a> Cumulative coverage
=========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-4) → [cumulativeCoverage](#elt-cumulativeCoverage)

```xml
<cumulativeCoverage
    component=string
  />
```

#### Documentation (element)

If this element is not specified, standard deployment occurs, where
a portion of the population as given by the coverage property of this
campaign is selected, and interventions are deployed to all of
these people (regardless of previous coverage).

If this attribute is specified, instead, the population is divided
into two sets: those who are a member of a certain sub-population and
those who are not (see "subPopRemoval" element).
If the proportion of people in the
first set is less than the desired coverage, then the proportion of
people from the second set needed to increase total coverage to the
desired coverage is calculated. This proportion is then used as the
probablity of selection from the second set into a third set of
people who then receive all interventions deployed by this campaign.

Note that selection is stochastic so the final coverage level may not
be exactly that desired. Note also that the component used when
selecting people need not actually be one of the components deployed
by this intervention, although that is the intended use case.


### Attributes

#### Component identifier
```xml
component=string
```


The identifier (short name) of the component used when
selecting people.



<a name="elt-deploy-7"></a> deploy
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-4) → [deploy](#elt-deploy-7)

```xml
<deploy
    time=string
  [ maxAge=double ]
  [ minAge=double ] DEFAULT VALUE 0
  [ repeatStep=string ]
  [ repeatEnd=string ]
  />
```

### Attributes

#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this deployment occurs.

See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).


#### Maximum age of eligible individuals
```xml
maxAge=double
```
**Units:** Years
**Min:** 0


Maximum age of eligible individuals (defaults to no limit).

Input is rounded to the nearest time step.


#### Minimum age of eligible individuals
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Default value:** 0


Minimum age of eligible individuals (defaults to 0).

Input is rounded to the nearest time step.


#### Step of repetition
```xml
repeatStep=string
```
**Units:** User defined

See repeatEnd's documentation.

#### End of repetition (exclusive)
```xml
repeatEnd=string
```
**Units:** User defined


Either both repeatStep and repeatEnd should be present
or neither. If present, the deployment is repeated every
repeatStep timesteps (i.e. if t0 is the initial time
and x is repeatStep, depolyments are done at times t0,
t0+x, t0+2*x, ...), ending before repeatEnd
(final repetition is the one before repeatEnd).

Note that repeatEnd may be specified as a date but
repeatStep must be a duration (days, steps or years).



<a name="elt-healthSystem"></a> Health system description
=========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem)

```xml
<healthSystem>
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <EventScheduler ... /> 
| |   <ImmediateOutcomes ... /> 
| |   <DecisionTree5Day ... /> 
|   <CFR ... /> 
|   <pSequelaeInpatient ... /> 
</healthSystem>
```
*   [EventScheduler](#elt-EventScheduler)
*   [ImmediateOutcomes](#elt-ImmediateOutcomes)
*   [DecisionTree5Day](#elt-DecisionTree5Day)
*   [CFR](#elt-CFR-2)
*   [pSequelaeInpatient](#elt-pSequelaeInpatient)

#### Documentation (element)

Description of health system.


#### Documentation (type)

Description of case management system, used to specify the initial model
or a replacement (an intervention). Encompasses case management
data and some other data required to derive case outcomes.

Contains a sub-element describing the particular health-system in use.
Health system data is here defined as data used to decide on a treatment
strategy, given a case requiring treatment.



<a name="elt-entomology"></a> Transmission and vector bionomics
===============================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology)

```xml
<entomology
    name=string
    mode=("forced" or "dynamic")
  [ scaledAnnualEIR=double ]
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <nonVector ... /> 
| |   <vector ... /> 
</entomology>
```
*   [nonVector](#elt-nonVector)
*   [vector](#elt-vector)

#### Documentation (element)

Description of entomological data


### Attributes

#### Entomology dataset name
```xml
name=string
```


Name of entomology data


#### Transmission model mode
```xml
mode=("forced" or "dynamic")
```


Transmission simulation mode: may be forced (in which case interventions
and changes to human infectiousness cannot affect EIR) or dynamic (in
which the above can affect EIR). The full vector model is only used in
dynamic mode. This can not be changed by interventions, except for the
changeEIR intervention for the non-vector model which replaces the EIR
with a new description (used in forced mode).


#### Override annual EIR
```xml
scaledAnnualEIR=double
```
**Units:** Infectious bites per adult per year


If set, the annual EIR (for all species of vector) is scaled to this
level; can be omitted if not needed.



<a name="elt-nonVector"></a> Transmission setting (vector control not enabled)
==============================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [nonVector](#elt-nonVector)

```xml
<nonVector
    eipDuration=int
  >
IN THIS ORDER:
| ( <EIRDaily ... /> )+
</nonVector>
```
*   [EIRDaily](#elt-EIRDaily)

#### Documentation (element)

Description of transmission setting for models without vector control interventions
(included for backward compatibility)


### Attributes

#### Duration of sporogony
```xml
eipDuration=int
```
**Units:** Days

The duration of sporogony in days


<a name="elt-vector"></a> Transmission setting (vector control enabled)
=======================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector)

```xml
<vector>
IN THIS ORDER:
| ( <anopheles ... /> )+
| ( <nonHumanHosts ... /> )*
</vector>
```
*   [anopheles](#elt-anopheles-2)
*   [nonHumanHosts](#elt-nonHumanHosts-2)

#### Documentation (element)
Parameters of the transmission model


<a name="elt-anopheles-2"></a> anopheles
========================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2)

```xml
<anopheles
    mosquito=string
    propInfected=double
    propInfectious=double
  >
IN THIS ORDER:
|   <seasonality ... /> 
|   <mosq ... /> 
| [ <lifeCycle ... /> ]
| [ <simpleMPD ... /> ]
| ( <nonHumanHosts ... /> )*
</anopheles>
```
*   [seasonality](#elt-seasonality)
*   [mosq](#elt-mosq)
*   [lifeCycle](#elt-lifeCycle)
*   [simpleMPD](#elt-simpleMPD)
*   [nonHumanHosts](#elt-nonHumanHosts)

#### Documentation (type)
Description of input EIR for
one specific vector species in terms of a Fourier approximation
to the ln of the EIR during the burn in period

### Attributes

#### Identifier for this anopheles species
```xml
mosquito=string
```

Identifier for this anopheles species

#### Initial estimate of proportion of mosquitoes infected (ρ_O)
```xml
propInfected=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1

Initial guess of the proportion of mosquitoes which are infected, o: O_v(t) = o*N_v(t). Only used as a starting value.

#### Initial estimate of proportion of mosquitoes infectious (ρ_S)
```xml
propInfectious=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1

Initial estimate of the proportion of mosquitoes which are infectious, s: S_v(t) = s*N_v(t). Used as a starting value and then fit.


<a name="elt-seasonality"></a> Seasonality of transmission
==========================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality)

```xml
<seasonality
    input=("EIR")
  [ annualEIR=double ]
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <fourierSeries ... /> 
| |   <monthlyValues ... /> 
| |   <dailyValues ... /> 
</seasonality>
```
*   [fourierSeries](#elt-fourierSeries)
*   [monthlyValues](#elt-monthlyValues)
*   [dailyValues](#elt-dailyValues)

#### Documentation (element)
Specifies the seasonality of transmission
and optionally the level of annual transmission.

### Attributes

#### Seasonality input
```xml
input=("EIR")
```

Specify what seasonality measure is given.

At the moment, only EIR is supported, but in the future, all the
below should be supported.

EIR: seasonality of entomological inoculations is input.
Units: entomological inoculations per adult per annum.

hostSeeking: seasonality of densities of flying host-seeking
mosquitoes is input (in the model this is notated N_v).
Units: mosquitoes.

emergence: seasonality of emergence pupa into adults.
Units: mosquitoes.

larvalResources: seasonality of larval resources. Units: X.


#### Annual EIR
```xml
annualEIR=double
```
**Units:** Inoculations per adult per annum
**Min:** 0

If this attribute is included, EIR for this
species is scaled to this level. Note that if the scaledAnnualEIR
attribute of the entomology element is also used, EIR is scaled
again, making this attribute the EIR relative to other species.

With some seasonality inputs, this attribute is optional, in which
case (if scaledAnnualEIR is also not specified) transmission depends
on all parameters of the vector. With some seasonality inputs,
however, this parameter must be specified.


<a name="elt-fourierSeries"></a> Fourier approximation to pre-intervention EIR
==============================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality) → [fourierSeries](#elt-fourierSeries)

```xml
<fourierSeries
    EIRRotateAngle=double
  >
IN THIS ORDER:
| ( <coeffic ... /> )*
</fourierSeries>
```
*   [coeffic](#elt-coeffic)

#### Documentation (element)

Seasonality is reproduced from the exponential of a fourier
series specified by the following coefficients. Note that
the a0 term is not needed; the annualEIR attribute of the
seasonality element should be used to scale EIR instead.


### Attributes

#### Rotation angle defining the origin of the Fourier approximation to ln (EIR)
```xml
EIRRotateAngle=double
```
**Units:** Radians


Rotation angle defining the origin of the Fourier approximation to ln (EIR)



<a name="elt-coeffic"></a> Pair of Fourier coefficients
=======================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality) → [fourierSeries](#elt-fourierSeries) → [coeffic](#elt-coeffic)

```xml
<coeffic
    a=double
    b=double
  />
```

#### Documentation (element)

A pair of Fourier series coefficients. The first element
specifies a1 and b1, the second a2 and b2, etc. Any number
(from 0 up) of pairs may be given.


### Attributes

#### a_n parameter of Fourier approximation to ln(EIR)
```xml
a=double
```


a_n parameter of Fourier approximation to ln(EIR) for
some natural number n.


#### b_n parameter of Fourier approximation to ln(EIR)
```xml
b=double
```


b_n parameter of Fourier approximation to ln(EIR) for
some natural number n.



<a name="elt-monthlyValues"></a> List of monthly values
=======================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality) → [monthlyValues](#elt-monthlyValues)

```xml
<monthlyValues
    smoothing=("none" or "fourier")
  >
IN THIS ORDER:
| ( <value ... /> ){12,12}
</monthlyValues>
```
*   [value](#elt-value)

#### Documentation (element)

Description of seasonality from monthly values. Multiple
smoothing methods are possible (see smoothing attribute).

List should contain twelve entries: January to December.


### Attributes

#### Smoothing function
```xml
smoothing=("none" or "fourier")
```


How the monthly values are converted into a daily
sequence of values:

1) none: no smoothing (step function)

2) Fourier: a Fourier series (with terms up to a2/b2)
is fit to the sequence of monthly values and used to
generate a smoothed list of daily values.



<a name="elt-value"></a> Monthly value
======================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality) → [monthlyValues](#elt-monthlyValues) → [value](#elt-value)

```xml
<value>
    double
</value>
```

#### Documentation (element)

Monthly value



<a name="elt-dailyValues"></a> List of daily values
===================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality) → [dailyValues](#elt-dailyValues)

```xml
<dailyValues>
IN THIS ORDER:
| ( <value ... /> ){365,365}
</dailyValues>
```
*   [value](#elt-value-2)

#### Documentation (element)

Description of seasonality from daily values.

List should contain 365 entries: 1st January to 31st December.



<a name="elt-value-2"></a> Daily value
======================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality) → [dailyValues](#elt-dailyValues) → [value](#elt-value-2)

```xml
<value>
    double
</value>
```

#### Documentation (element)

Daily value



<a name="elt-mosq"></a> Mosquito feeding cycle parameters
=========================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq)

```xml
<mosq
    minInfectedThreshold=double
  >
IN ANY ORDER:
|   <mosqRestDuration ... /> 
|   <extrinsicIncubationPeriod ... /> 
|   <mosqLaidEggsSameDayProportion ... /> 
|   <mosqSeekingDuration ... /> 
|   <mosqSurvivalFeedingCycleProbability ... /> 
|   <availabilityVariance ... /> 
|   <mosqProbBiting ... /> 
|   <mosqProbFindRestSite ... /> 
|   <mosqProbResting ... /> 
|   <mosqProbOvipositing ... /> 
|   <mosqHumanBloodIndex ... /> 
</mosq>
```
*   [mosqRestDuration](#elt-mosqRestDuration)
*   [extrinsicIncubationPeriod](#elt-extrinsicIncubationPeriod)
*   [mosqLaidEggsSameDayProportion](#elt-mosqLaidEggsSameDayProportion)
*   [mosqSeekingDuration](#elt-mosqSeekingDuration)
*   [mosqSurvivalFeedingCycleProbability](#elt-mosqSurvivalFeedingCycleProbability)
*   [availabilityVariance](#elt-availabilityVariance)
*   [mosqProbBiting](#elt-mosqProbBiting)
*   [mosqProbFindRestSite](#elt-mosqProbFindRestSite)
*   [mosqProbResting](#elt-mosqProbResting)
*   [mosqProbOvipositing](#elt-mosqProbOvipositing)
*   [mosqHumanBloodIndex](#elt-mosqHumanBloodIndex)

#### Documentation (element)
Parameters describing the feeding cycle and human
mosquito interaction of a single species of anopheles mosquito.


### Attributes

#### Mininum infected threshold for mosquitos
```xml
minInfectedThreshold=double
```
**Min:** 0

If less than this many mosquitoes remain infected, transmission is interrupted.


<a name="elt-mosqRestDuration"></a> Duration of the resting period of the vector
================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqRestDuration](#elt-mosqRestDuration)

```xml
<mosqRestDuration
    value=int
  />
```

#### Documentation (element)
name:Duration of the resting period of the vector (days);

### Attributes

#### Input parameter value
```xml
value=int
```

An integer value.


<a name="elt-extrinsicIncubationPeriod"></a> Extrinsic incubation period
========================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [extrinsicIncubationPeriod](#elt-extrinsicIncubationPeriod)

```xml
<extrinsicIncubationPeriod
    value=int
  />
```

#### Documentation (element)
name:Extrinsic incubation period (days)

### Attributes

#### Input parameter value
```xml
value=int
```

An integer value.


<a name="elt-mosqLaidEggsSameDayProportion"></a> Proportion of mosquitoes host seeking on same day as ovipositing
=================================================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqLaidEggsSameDayProportion](#elt-mosqLaidEggsSameDayProportion)

```xml
<mosqLaidEggsSameDayProportion
    value=double
  />
```

#### Documentation (element)
Proportion of mosquitoes host seeking on same day as ovipositing

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-mosqSeekingDuration"></a> Duration of the host-seeking period of the vector
========================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqSeekingDuration](#elt-mosqSeekingDuration)

```xml
<mosqSeekingDuration
    value=double
  />
```

#### Documentation (element)
Duration of the host-seeking period of the vector (days)

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-mosqSurvivalFeedingCycleProbability"></a> Probability that the mosquito survives the feeding cycle
===============================================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqSurvivalFeedingCycleProbability](#elt-mosqSurvivalFeedingCycleProbability)

```xml
<mosqSurvivalFeedingCycleProbability
    value=double
  />
```

#### Documentation (element)
Probability that the mosquito survives the feeding cycle

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-availabilityVariance"></a> Variance in human availability rate
===========================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [availabilityVariance](#elt-availabilityVariance)

```xml
<availabilityVariance
    value=double
  />
```

#### Documentation (element)
Variance in availability rate of humans to
mosquitoes. The mean rate is calculated based on other parameters.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-mosqProbBiting"></a> Probability that the mosquito succesfully bites chosen host
=============================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqProbBiting](#elt-mosqProbBiting)

```xml
<mosqProbBiting
    mean=double
    variance=double
  />
```

#### Documentation (element)
Probability that the mosquito succesfully bites chosen host

#### Documentation (type)

Parameters of a normal distribution, provided as mean and variance.

Variates are sampled from Be(α,β) where α and β are determined from the
mean and variance as follows: let v be the variance and c=mean/(1-mean).
Then we set α=cβ and β=((c+1)²v - c)/((c+1)³v).


### Attributes

#### mean
```xml
mean=double
```
**Units:** none


The mean of the beta distribution (must be in the open range (0,1)).


#### variance
```xml
variance=double
```
**Units:** none


The standard deviation of variates.



<a name="elt-mosqProbFindRestSite"></a> Probability that the mosquito escapes host and finds a resting place after biting
=========================================================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqProbFindRestSite](#elt-mosqProbFindRestSite)

```xml
<mosqProbFindRestSite
    mean=double
    variance=double
  />
```

#### Documentation (element)
Probability that the mosquito escapes host and finds a resting place after biting

#### Documentation (type)

Parameters of a normal distribution, provided as mean and variance.

Variates are sampled from Be(α,β) where α and β are determined from the
mean and variance as follows: let v be the variance and c=mean/(1-mean).
Then we set α=cβ and β=((c+1)²v - c)/((c+1)³v).


### Attributes

#### mean
```xml
mean=double
```
**Units:** none


The mean of the beta distribution (must be in the open range (0,1)).


#### variance
```xml
variance=double
```
**Units:** none


The standard deviation of variates.



<a name="elt-mosqProbResting"></a> Probability of mosquito successfully resting after finding a resting site
============================================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqProbResting](#elt-mosqProbResting)

```xml
<mosqProbResting
    mean=double
    variance=double
  />
```

#### Documentation (element)
Probability of mosquito successfully resting after finding a resting site

#### Documentation (type)

Parameters of a normal distribution, provided as mean and variance.

Variates are sampled from Be(α,β) where α and β are determined from the
mean and variance as follows: let v be the variance and c=mean/(1-mean).
Then we set α=cβ and β=((c+1)²v - c)/((c+1)³v).


### Attributes

#### mean
```xml
mean=double
```
**Units:** none


The mean of the beta distribution (must be in the open range (0,1)).


#### variance
```xml
variance=double
```
**Units:** none


The standard deviation of variates.



<a name="elt-mosqProbOvipositing"></a> Probability of a mosquito successfully laying eggs given that it has rested
==================================================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqProbOvipositing](#elt-mosqProbOvipositing)

```xml
<mosqProbOvipositing
    value=double
  />
```

#### Documentation (element)
Probability of a mosquito successfully laying eggs given that it has rested

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-mosqHumanBloodIndex"></a> Human blood index
========================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqHumanBloodIndex](#elt-mosqHumanBloodIndex)

```xml
<mosqHumanBloodIndex
    value=double
  />
```

#### Documentation (element)
The proportion of resting mosquitoes which fed on human blood during the last feed.

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-lifeCycle"></a> Mosquito life cycle parameters
===========================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [lifeCycle](#elt-lifeCycle)

```xml
<lifeCycle
  [ estimatedLarvalResources=double ] DEFAULT VALUE 1e8
  >
IN ANY ORDER:
|   <eggStage ... /> 
|   <larvalStage ... /> 
|   <pupalStage ... /> 
|   <femaleEggsLaidByOviposit ... /> 
</lifeCycle>
```
*   [eggStage](#elt-eggStage)
*   [larvalStage](#elt-larvalStage)
*   [pupalStage](#elt-pupalStage)
*   [femaleEggsLaidByOviposit](#elt-femaleEggsLaidByOviposit)

#### Documentation (element)

Parameters describing the life-cycle of this species of mosquito


### Attributes

#### Estimate of larval resources
```xml
estimatedLarvalResources=double
```
**Units:** X
**Default value:** 1e8


An estimate of mean annual availability of resources to larvae.
Used to get the resource usage fitting algorithm going; if the
algorithm fails to fit the resource availability then tweaking
this parameter may help. In other cases tweaking this parameter
shouldn't be necessary.

Default value is 10⁸ (1e8). Units are arbitrary but must be the same as
those used by the resourceUsage parameter.



<a name="elt-eggStage"></a> Egg stage
=====================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [lifeCycle](#elt-lifeCycle) → [eggStage](#elt-eggStage)

```xml
<eggStage
    duration=int
    survival=double
  />
```

#### Documentation (element)

Parameters for the egg stage of development


#### Documentation (type)

Parameters associated with a mosquito development stage.


### Attributes

#### Duration
```xml
duration=int
```
**Units:** Days


Duration of the stage (i.e. length of time mosquito is an
egg/larva/pupa).


#### Probability of survival
```xml
survival=double
```
**Units:** Proportion


Probability that mosquito survives this size (probability of egg
hatching, a larva becoming a pupa or a pupa emerging as an adult,
at the start of that stage).



<a name="elt-larvalStage"></a> larvalStage
==========================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [lifeCycle](#elt-lifeCycle) → [larvalStage](#elt-larvalStage)

```xml
<larvalStage>
</larvalStage>
```
*   [daily](#elt-daily)

#### Documentation (type)

Parameters for the larval stage of development


#### Documentation (base type)

Parameters associated with a mosquito development stage.



<a name="elt-daily"></a> Daily development
==========================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [lifeCycle](#elt-lifeCycle) → [larvalStage](#elt-larvalStage) → [daily](#elt-daily)

```xml
<daily
    resourceUsage=double
    effectCompetition=double
  />
```

#### Documentation (element)

List of parameters which apply during the larval
stage of development. List length must equal stage
duration, with first item corresponding to first
24 hours after hatching, second item to hours
24-48, and so on.


### Attributes

#### Resource usage
```xml
resourceUsage=double
```
**Units:** X


Resource usage during larval stage of development.
Units are arbitrary.


#### Effect of competition
```xml
effectCompetition=double
```
**Units:** none


Effect of competition over resources on development.



<a name="elt-pupalStage"></a> Pupal stage
=========================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [lifeCycle](#elt-lifeCycle) → [pupalStage](#elt-pupalStage)

```xml
<pupalStage
    duration=int
    survival=double
  />
```

#### Documentation (element)

Parameters for the pupal stage of development


#### Documentation (type)

Parameters associated with a mosquito development stage.


### Attributes

#### Duration
```xml
duration=int
```
**Units:** Days


Duration of the stage (i.e. length of time mosquito is an
egg/larva/pupa).


#### Probability of survival
```xml
survival=double
```
**Units:** Proportion


Probability that mosquito survives this size (probability of egg
hatching, a larva becoming a pupa or a pupa emerging as an adult,
at the start of that stage).



<a name="elt-femaleEggsLaidByOviposit"></a> Eggs laid by ovipositing mosquito
=============================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [lifeCycle](#elt-lifeCycle) → [femaleEggsLaidByOviposit](#elt-femaleEggsLaidByOviposit)

```xml
<femaleEggsLaidByOviposit
    value=double
  />
```

#### Documentation (element)

The total number of female eggs laid by a female
mosquito at the conclusion to a feeding cycle.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-simpleMPD"></a> Simple Mosq-Pop-Dynamics parameters
================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [simpleMPD](#elt-simpleMPD)

```xml
<simpleMPD>
IN ANY ORDER:
|   <developmentDuration ... /> 
|   <developmentSurvival ... /> 
|   <femaleEggsLaidByOviposit ... /> 
</simpleMPD>
```
*   [developmentDuration](#elt-developmentDuration)
*   [developmentSurvival](#elt-developmentSurvival)
*   [femaleEggsLaidByOviposit](#elt-femaleEggsLaidByOviposit-2)

#### Documentation (element)

Parameters describing the simple mosquito population dynamics model.

This is a simpler version of the life-cycle model, requiring less
parameters and with much simpler initialisation.



<a name="elt-developmentDuration"></a> Duration
===============================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [simpleMPD](#elt-simpleMPD) → [developmentDuration](#elt-developmentDuration)

```xml
<developmentDuration
    value=int
  />
```

#### Documentation (element)

Duration from egg laying to emergence in days.


### Attributes

#### Input parameter value
```xml
value=int
```

An integer value.


<a name="elt-developmentSurvival"></a> Probability of survival
==============================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [simpleMPD](#elt-simpleMPD) → [developmentSurvival](#elt-developmentSurvival)

```xml
<developmentSurvival
    value=double
  />
```

#### Documentation (element)

Probability that mosquito survives from the egg being laid to emergence,
given no resouce limitations (no density constraints).


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-femaleEggsLaidByOviposit-2"></a> Eggs laid by ovipositing mosquito
===============================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [simpleMPD](#elt-simpleMPD) → [femaleEggsLaidByOviposit](#elt-femaleEggsLaidByOviposit-2)

```xml
<femaleEggsLaidByOviposit
    value=double
  />
```

#### Documentation (element)

The total number of female eggs laid by a female
mosquito at the conclusion to a feeding cycle.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-nonHumanHosts"></a> Alternative (non-human) host paramters
=======================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [nonHumanHosts](#elt-nonHumanHosts)

```xml
<nonHumanHosts
    name=string
  >
IN ANY ORDER:
|   <mosqRelativeEntoAvailability ... /> 
|   <mosqProbBiting ... /> 
|   <mosqProbFindRestSite ... /> 
|   <mosqProbResting ... /> 
</nonHumanHosts>
```
*   [mosqRelativeEntoAvailability](#elt-mosqRelativeEntoAvailability)
*   [mosqProbBiting](#elt-mosqProbBiting-2)
*   [mosqProbFindRestSite](#elt-mosqProbFindRestSite-2)
*   [mosqProbResting](#elt-mosqProbResting-2)

#### Documentation (element)
Non human host parameters, per type of host (must
match up with non-species-specific parameters).

### Attributes

#### Identifier for this category of non-human hosts
```xml
name=string
```

Identifier for this category of non-human hosts


<a name="elt-mosqRelativeEntoAvailability"></a> Relative availability of non-human host (ξ_i)
=============================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [nonHumanHosts](#elt-nonHumanHosts) → [mosqRelativeEntoAvailability](#elt-mosqRelativeEntoAvailability)

```xml
<mosqRelativeEntoAvailability
    value=double
  />
```

#### Documentation (element)

Relative availability of non-human hosts of type i to other
non-human hosts; the sum of this across all non-human hosts
must be 1.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-mosqProbBiting-2"></a> Probability of mosquito successfully biting host
====================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [nonHumanHosts](#elt-nonHumanHosts) → [mosqProbBiting](#elt-mosqProbBiting-2)

```xml
<mosqProbBiting
    value=double
  />
```

#### Documentation (element)
Probability of mosquito successfully biting host

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-mosqProbFindRestSite-2"></a> Probability that the mosquito escapes host and finds a resting place after biting
===========================================================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [nonHumanHosts](#elt-nonHumanHosts) → [mosqProbFindRestSite](#elt-mosqProbFindRestSite-2)

```xml
<mosqProbFindRestSite
    value=double
  />
```

#### Documentation (element)
Probability that the mosquito escapes host and finds a resting place after biting

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-mosqProbResting-2"></a> Probability of mosquito successfully resting after finding a resting site
==============================================================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [nonHumanHosts](#elt-nonHumanHosts) → [mosqProbResting](#elt-mosqProbResting-2)

```xml
<mosqProbResting
    value=double
  />
```

#### Documentation (element)
Probability of mosquito successfully resting after finding a resting site

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-nonHumanHosts-2"></a> nonHumanHosts
================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [nonHumanHosts](#elt-nonHumanHosts-2)

```xml
<nonHumanHosts
    name=string
    number=double
  />
```

### Attributes

#### Species of alternative host
```xml
name=string
```


Name of this species of non human hosts (must match up
with those described per anopheles section).


#### Population size of alternative host species
```xml
number=double
```
**Units:** Number


Population size of this non-human host.



<a name="elt-parasiteGenetics"></a> Parasite genetics
=====================================================
→ [scenario](#elt-scenario) → [parasiteGenetics](#elt-parasiteGenetics)

```xml
<parasiteGenetics
    samplingMode=("initial" or "tracking")
  >
IN THIS ORDER:
| ( <locus ... /> )+
</parasiteGenetics>
```
*   [locus](#elt-locus)

#### Documentation (element)

A specification of genotypes of infection parasites.

May be omitted; in this case there is no modelling of genetic
differences of infections (resistance, fitness).


### Attributes

#### samplingMode
```xml
samplingMode=("initial" or "tracking")
```


This controls how genotypes are determined for new infections during
the intervention period. Prior to this (in initialisation phases),
genotypes are always sampled using the specified initial frequencies.

Mode "initial" continues to sample genotypes using initial
frequencies (i.e. independent of the success of parent generations of
parasites).

Mode "tracking" samples genotypes based on the success parent
generations of parasites have in infecting mosquitoes, tracked per
genotype.

It is possible that in the future a recombination option will be
added to this list, however designing a suitable model is not
trivial.



<a name="elt-locus"></a> Locus
==============================
→ [scenario](#elt-scenario) → [parasiteGenetics](#elt-parasiteGenetics) → [locus](#elt-locus)

```xml
<locus
    name=string
  >
IN THIS ORDER:
| ( <allele ... /> )+
</locus>
```
*   [allele](#elt-allele)

#### Documentation (element)

Describes a locus, or a point at which an infection may
vary. The genotype of an infection is determined by
choosing one allele at each locus. Initial frequencies of
alleles are specified independently for each locus, but
subsequent infections are selected according to success of
genotypes.

Alleles at loci can affect fitness and resistance to any
number of drugs.


### Attributes

#### Name of locus
```xml
name=string
```

Name of the Locus


<a name="elt-allele"></a> Allele
================================
→ [scenario](#elt-scenario) → [parasiteGenetics](#elt-parasiteGenetics) → [locus](#elt-locus) → [allele](#elt-allele)

```xml
<allele
    name=string
    initialFrequency=double
    fitness=double
  />
```

#### Documentation (element)

Describes an allele, or one possible genetic option
of multiple at one point of variance.


### Attributes

#### Name
```xml
name=string
```


Name of the allele; used to refer to it elsewhere.


#### Initial frequency
```xml
initialFrequency=double
```


Specification of how commonly this allele occurs during warmup
relative to other alleles of the same locus.

During the simulation's initialisation phases, the frequency at which
each allele of each locus occurs is fixed. After the initialisation
phase, frequency of alleles is modelled as an emergent property of
the success of genotypes.


#### Fitness factor
```xml
fitness=double
```


Fitness factor of the allele. This is multiplication factor used to
speed up or slow down replication of parasites.

For example, if a genotype has an allele with a fitness factor of 1
at one locus and another allele with a fitness factor of 0.8 at a
second locus, then the parasites with the genotype will replicate 20%
slower than the baseline.



<a name="elt-pharmacology"></a> Drug parameters (PK, PD and usage)
==================================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology)

```xml
<pharmacology>
IN THIS ORDER:
|   <treatments ... /> 
|   <drugs ... /> 
</pharmacology>
```
*   [treatments](#elt-treatments)
*   [drugs](#elt-drugs)

#### Documentation (element)

Drug model parameters and drug usage parameters


#### Documentation (type)

A library of drug related data for the PK/PD model.



<a name="elt-treatments"></a> Treatments library
================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments)

```xml
<treatments>
IN THIS ORDER:
| ( <schedule ... /> )+
| ( <dosages ... /> )+
</treatments>
```
*   [schedule](#elt-schedule)
*   [dosages](#elt-dosages)

#### Documentation (element)

A library of drug deployment schedules and dosages.



<a name="elt-schedule"></a> schedule
====================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [schedule](#elt-schedule)

```xml
<schedule
    name=string
  >
IN THIS ORDER:
| ( <medicate ... /> )*
</schedule>
```
*   [medicate](#elt-medicate)

#### Documentation (type)

A schedule for the administration of drugs in a course of treatment.

Note that dose sizes are multiplied by some multiplier (see dosages)
and the times of all doses may be delayed.


### Attributes

#### Name
```xml
name=string
```


Name for referring to this deployment schedule



<a name="elt-medicate"></a> medicate
====================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [schedule](#elt-schedule) → [medicate](#elt-medicate)

```xml
<medicate
    drug=string
    mg=double
    hour=double
  />
```

### Attributes

#### drug
```xml
drug=string
```


Abbreviated name of drug compound


#### Drug dose (mg with multiplier)
```xml
mg=double
```
**Units:** mg per something


Quantity of drug compound in mg per *something*. A separate dosage
table must be used when medicating, which may specify multipliers of
this number based on patient age or weight.


#### Time of administration
```xml
hour=double
```
**Units:** Hours
**Min:** 0


Number of hours past start of timestep this drug dose is administered
at (first dose should be at hour 0).



<a name="elt-dosages"></a> dosages
==================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [dosages](#elt-dosages)

```xml
<dosages
    name=string
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| | ( <age ... /> )+
| | ( <bodymass ... /> )+
| |   <multiply ... /> 
</dosages>
```
*   [age](#elt-age-4)
*   [bodymass](#elt-bodymass)
*   [multiply](#elt-multiply)

#### Documentation (type)

A table for selecting a dose size given an age.

Categories must uniquely cover all ages from birth, with no upper
bound. Categories must be listed in order of age, increasing; the first
must have lower bound 0. Upper bounds are equal to the lower bound of
the next category, (but are exclusive where lower bounds are
inclusive); the last category has no upper bound.


### Attributes

#### Name
```xml
name=string
```


Name for referring to this dosage table



<a name="elt-age-4"></a> age
============================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [dosages](#elt-dosages) → [age](#elt-age-4)

```xml
<age
    lowerbound=double
    dose_mult=double
  />
```

#### Documentation (type)

Gives a dose multiplier for an age or body mass range.


### Attributes

#### Lower bound (inclusive)
```xml
lowerbound=double
```
**Units:** years
**Min:** 0

#### Dose multiplier
```xml
dose_mult=double
```
**Min:** 0


The dose size given in the schedule (in mg) is multiplied by
this value for patients falling into this age range when this
dosage table is used.



<a name="elt-bodymass"></a> bodymass
====================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [dosages](#elt-dosages) → [bodymass](#elt-bodymass)

```xml
<bodymass
    lowerbound=double
    dose_mult=double
  />
```

#### Documentation (type)

Gives a dose multiplier for an age or body mass range.


### Attributes

#### Lower bound (inclusive)
```xml
lowerbound=double
```
**Units:** years
**Min:** 0

#### Dose multiplier
```xml
dose_mult=double
```
**Min:** 0


The dose size given in the schedule (in mg) is multiplied by
this value for patients falling into this age range when this
dosage table is used.



<a name="elt-multiply"></a> Multiply dose
=========================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [dosages](#elt-dosages) → [multiply](#elt-multiply)

```xml
<multiply
    by=("kg")
  />
```

#### Documentation (element)

Multiply the dose by some quantity, such as patient weight.


### Attributes

#### By what?
```xml
by=("kg")
```


Quantity to multiply the dose by. Only option is "kg"
(patient weight in kg).



<a name="elt-drugs"></a> Drug library
=====================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs)

```xml
<drugs>
IN THIS ORDER:
| ( <drug ... /> )+
</drugs>
```
*   [drug](#elt-drug)

#### Documentation (element)

A library of drug PK/PD data.



<a name="elt-drug"></a> drug
============================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug)

```xml
<drug
    abbrev=string
  >
IN THIS ORDER:
|   <PD ... /> 
|   <PK ... /> 
</drug>
```
*   [PD](#elt-PD)
*   [PK](#elt-PK)

#### Documentation (type)

A drug description with PK/PD parameters.


### Attributes

#### abbrev
```xml
abbrev=string
```


<a name="elt-PD"></a> PD
========================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD)

```xml
<PD
  [ locus=string ]
  >
IN THIS ORDER:
| ( <phenotype ... /> )+
</PD>
```
*   [phenotype](#elt-phenotype)

### Attributes

#### Locus
```xml
locus=string
```


Optional; if present specifies the locus corresponding to this
drug's PD phenotypes: each phenotype must then match one of
that locus's alleles. Otherwise the drug should specify only
one phenotype.

There is currently a one-to-many correspondance between loci
and drugs.



<a name="elt-phenotype"></a> PD parameters for some allele / resistance phenotype
=================================================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD) → [phenotype](#elt-phenotype)

```xml
<phenotype
  [ name=string ]
  >
IN THIS ORDER:
| ( <restriction ... /> )*
|   <max_killing_rate ... /> 
|   <IC50 ... /> 
|   <slope ... /> 
</phenotype>
```
*   [restriction](#elt-restriction)
*   [max_killing_rate](#elt-max_killing_rate)
*   [IC50](#elt-IC50)
*   [slope](#elt-slope)

#### Documentation (element)

Pharmaco-Dynamic parameters for some resistance phenotype.

To model resistance to this drug, describe multiple infection
phenotypes (with respect to these PD parameters) and list one
or more "restrict" elements for each phenotype.

Loci are specified elsewhere. Multiple loci may influence the
action of a single drug and each locus may influence multiple
drugs.


### Attributes

#### Name of phenotype
```xml
name=string
```


Name of the phenotype; for documentation use only.



<a name="elt-restriction"></a> Restrict phenotype applicability to certain alleles
==================================================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD) → [phenotype](#elt-phenotype) → [restriction](#elt-restriction)

```xml
<restriction
    onLocus=string
    toAllele=string
  />
```

#### Documentation (element)

Specifies the mapping from genotype to phenotype. For each drug
type, if only one phenotype is present, restrictions need not be
specified, but otherwise restrictions must be specified.

The set of loci affecting phenotypes of this drug's action must be
fixed for any drug type. Each phenotype must list, for each of
these loci, a restriction to one or more alleles under the locus.


### Attributes

#### Locus relevant to the mapping of alleles to this phenotype
```xml
onLocus=string
```


A locus under which only a restricted set of alleles map to
this phenotype.


#### Alleles mapping to this phenotype
```xml
toAllele=string
```


One allele of a locus upon which phenotype choice depends.
If multiple alleles under this locus should map to the same
phenotype, repeat the whole "restriction onLocus..." element.



<a name="elt-max_killing_rate"></a> Maximal parasite killing rate
=================================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD) → [phenotype](#elt-phenotype) → [max_killing_rate](#elt-max_killing_rate)

```xml
<max_killing_rate>
    double
</max_killing_rate>
```

#### Documentation (element)

k1 — Maximal parasite killing rate.



<a name="elt-IC50"></a> IC50
============================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD) → [phenotype](#elt-phenotype) → [IC50](#elt-IC50)

```xml
<IC50
  [ sigma=double ] DEFAULT VALUE 0
  >
    double
</IC50>
```

#### Documentation (element)

Half maximal effect concentration. If sigma > 0, the IC50 is
sampled for each infection from a log-normal distribution with mean
of this value and the sigma value specified, i.e.
X ~ log N( log(mean) - s^2 / 2, s^2 ) .


### Attributes

#### Sigma parameter for per-infection variation of IC50
```xml
sigma=double
```
**Default value:** 0


Distribution parameter describing per-infection variation of
IC50. If zero or not specified, the IC50 is not sampled. See
documentation of parent element.



<a name="elt-slope"></a> Slope of effect curve
==============================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD) → [phenotype](#elt-phenotype) → [slope](#elt-slope)

```xml
<slope>
    double
</slope>
```

#### Documentation (element)

n — Slope of the concentration effect curve



<a name="elt-PK"></a> PK
========================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK)

```xml
<PK>
IN THIS ORDER:
|   <negligible_concentration ... /> 
| EXACTLY ONE OF:
| |   <half_life ... /> 
| | IN THIS ORDER:
| | |   <k ... /> 
| | |   <m_exponent ... /> 
| [ <k_a ... /> ]
| [ <conversion ... /> ]
|   <vol_dist ... /> 
| [ <compartment2 ... /> ]
| [ <compartment3 ... /> ]
</PK>
```
*   [negligible_concentration](#elt-negligible_concentration)
*   [half_life](#elt-half_life)
*   [k](#elt-k)
*   [m_exponent](#elt-m_exponent)
*   [k_a](#elt-k_a)
*   [conversion](#elt-conversion)
*   [vol_dist](#elt-vol_dist)
*   [compartment2](#elt-compartment2)
*   [compartment3](#elt-compartment3)


<a name="elt-negligible_concentration"></a> Drug concentration considered negligible
====================================================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [negligible_concentration](#elt-negligible_concentration)

```xml
<negligible_concentration>
    double
</negligible_concentration>
```

#### Documentation (element)

Concentration below which drug's effects are deemed negligible and can
be removed from simulation.



<a name="elt-half_life"></a> drug half-life
===========================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [half_life](#elt-half_life)

```xml
<half_life>
    double
</half_life>
```

#### Documentation (element)

Used to calculate elimination rate λ, calculated as
λ = ln(2) / half_life. The basic form of decay is
C(t) = C0 * exp(-λ*t).

Alternatively, elimination rate can be specified via k
and m_exponent.



<a name="elt-k"></a> Constant associated with elimination rate (k)
==================================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [k](#elt-k)

```xml
<k
    mean=double
  [ cv=double ]
    distr=("lnorm" or "const")
  />
```

#### Documentation (element)

Constant used to calculate the elimination rate λ, which
is calculated as λ = k / (body_mass ^ m_exponent), where
body_mass is the patient's weight in kg and m_exponent is
the next parameter. The basic form of decay is
C(t) = C0 * exp(-λ*t).

If sigma > 0, k is sampled per-human from the log-normal
distribution: ln N( ln(mean) - σ^2 / 2, σ^2).

Alternatively, elimination rate can be specified via half_life.


#### Documentation (type)

Parameters of some distribution. The mean is that provided and the
standard deviation is cv*mean.

Log-normal:
σ = cv * mean ;
μ = ln(mean) - σ² / 2 ;
X ~ ln N( μ, σ² ) ;
equivalent R sample: rlnorm(1, log(mean) - ((cv * mean)^2) / 2, cv * mean).


### Attributes

#### mean
```xml
mean=double
```
**Units:** (same as base units)


The mean of the distribution.


#### Coefficient of variance
```xml
cv=double
```
**Units:** unitless


Coefficient of variance (mean * cv gives standard deviation).

Must be specified when distribution is not constant.


#### Distribution
```xml
distr=("lnorm" or "const")
```


Selects the distribution to use.

const: constant (no distribution). Setting cv=0 has the same behaviour.

lnorm: log-normal distribution



<a name="elt-m_exponent"></a> Constant associated with elimination rate (m_exponent)
====================================================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [m_exponent](#elt-m_exponent)

```xml
<m_exponent>
    double
</m_exponent>
```

#### Documentation (element)

Constant used to calculate the elimination rate λ, which
is calculated as λ = k / (body_mass ^ m_exponent), where
body_mass is the patient's weight in kg and k is the
previous parameter. The basic form of decay is
C(t) = C0 * exp(-λ*t).

Alternatively, elimination rate can be specified via half_life.

Note that in the case of a conversion model, this applies
to *both* the elimination and the conversion rates.



<a name="elt-k_a"></a> Absorption rate constant (k_a)
=====================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [k_a](#elt-k_a)

```xml
<k_a
    mean=double
  [ cv=double ]
    distr=("lnorm" or "const")
  />
```

#### Documentation (element)

Absorption rate parameter. Not allowed for one compartment
models, but required for two and three compartment models and
one compartment with conversion model (for the parent drug
only).


#### Documentation (type)

Parameters of some distribution. The mean is that provided and the
standard deviation is cv*mean.

Log-normal:
σ = cv * mean ;
μ = ln(mean) - σ² / 2 ;
X ~ ln N( μ, σ² ) ;
equivalent R sample: rlnorm(1, log(mean) - ((cv * mean)^2) / 2, cv * mean).


### Attributes

#### mean
```xml
mean=double
```
**Units:** (same as base units)


The mean of the distribution.


#### Coefficient of variance
```xml
cv=double
```
**Units:** unitless


Coefficient of variance (mean * cv gives standard deviation).

Must be specified when distribution is not constant.


#### Distribution
```xml
distr=("lnorm" or "const")
```


Selects the distribution to use.

const: constant (no distribution). Setting cv=0 has the same behaviour.

lnorm: log-normal distribution



<a name="elt-conversion"></a> Conversion parameters (parent drug)
=================================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [conversion](#elt-conversion)

```xml
<conversion>
IN ANY ORDER:
|   <metabolite ... /> 
|   <rate ... /> 
|   <molRatio ... /> 
</conversion>
```
*   [metabolite](#elt-metabolite)
*   [rate](#elt-rate-2)
*   [molRatio](#elt-molRatio)

#### Documentation (element)

Configures the parent drug in a conversion model.

To use a conversion model, the parent drug should have this
section defined as well as half-life or k (direct
elimination; this may be zero) and k_a (absorption rate;
this may be large).

The metabolite drug should define half-life or k (elimination
of metabolite), but not k_a (absorption rate) or this section
(conversion). It is not possible for the metabolite to itself
undergo conversion with the current models.



<a name="elt-metabolite"></a> Metabolite drug (abbreviation)
============================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [conversion](#elt-conversion) → [metabolite](#elt-metabolite)

```xml
<metabolite>
    string
</metabolite>
```

#### Documentation (element)

The abbreviation of the metabolite drug (e.g. "DHA" or
"DHA_AR").



<a name="elt-rate-2"></a> Rate of conversion
============================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [conversion](#elt-conversion) → [rate](#elt-rate-2)

```xml
<rate
    mean=double
  [ cv=double ]
    distr=("lnorm" or "const")
  />
```

#### Documentation (element)

Rate of conversion of parent drug to metabolite.


#### Documentation (type)

Parameters of some distribution. The mean is that provided and the
standard deviation is cv*mean.

Log-normal:
σ = cv * mean ;
μ = ln(mean) - σ² / 2 ;
X ~ ln N( μ, σ² ) ;
equivalent R sample: rlnorm(1, log(mean) - ((cv * mean)^2) / 2, cv * mean).


### Attributes

#### mean
```xml
mean=double
```
**Units:** (same as base units)


The mean of the distribution.


#### Coefficient of variance
```xml
cv=double
```
**Units:** unitless


Coefficient of variance (mean * cv gives standard deviation).

Must be specified when distribution is not constant.


#### Distribution
```xml
distr=("lnorm" or "const")
```


Selects the distribution to use.

const: constant (no distribution). Setting cv=0 has the same behaviour.

lnorm: log-normal distribution



<a name="elt-molRatio"></a> Molecular weight ratio
==================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [conversion](#elt-conversion) → [molRatio](#elt-molRatio)

```xml
<molRatio>
    double
</molRatio>
```

#### Documentation (element)

Ratio of molecular weights: molecular weight of the
metabolite divided by molecular weight of the parent.



<a name="elt-vol_dist"></a> Volume of Distribution (Vd)
=======================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [vol_dist](#elt-vol_dist)

```xml
<vol_dist
  [ sigma=double ] DEFAULT VALUE 0
  >
    double
</vol_dist>
```

#### Documentation (element)

Volume of Distribution


### Attributes

#### Sigma parameter for per-human variation of Vd
```xml
sigma=double
```
**Default value:** 0


Distribution parameter describing per-human variation of
volume of distribution. If zero or not specified,
the parameter is not sampled. See documentation of
parent element.



<a name="elt-compartment2"></a> Second compartment parameters
=============================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment2](#elt-compartment2)

```xml
<compartment2>
IN ANY ORDER:
|   <a12 ... /> 
|   <a21 ... /> 
</compartment2>
```
*   [a12](#elt-a12)
*   [a21](#elt-a21)

#### Documentation (element)

Optional element specifying conversion parameters to- and
from- a second compartment.



<a name="elt-a12"></a> Absorption rate to compartment 2 (a12)
=============================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment2](#elt-compartment2) → [a12](#elt-a12)

```xml
<a12
    mean=double
  [ cv=double ]
    distr=("lnorm" or "const")
  />
```

#### Documentation (element)

Absorption rate from the central compartment to the
first periphery compartment (2). The parameter
k12 = a12 / m where m is the body mass (kg).

It is sampled per-patient when sigma > 0.


#### Documentation (type)

Parameters of some distribution. The mean is that provided and the
standard deviation is cv*mean.

Log-normal:
σ = cv * mean ;
μ = ln(mean) - σ² / 2 ;
X ~ ln N( μ, σ² ) ;
equivalent R sample: rlnorm(1, log(mean) - ((cv * mean)^2) / 2, cv * mean).


### Attributes

#### mean
```xml
mean=double
```
**Units:** (same as base units)


The mean of the distribution.


#### Coefficient of variance
```xml
cv=double
```
**Units:** unitless


Coefficient of variance (mean * cv gives standard deviation).

Must be specified when distribution is not constant.


#### Distribution
```xml
distr=("lnorm" or "const")
```


Selects the distribution to use.

const: constant (no distribution). Setting cv=0 has the same behaviour.

lnorm: log-normal distribution



<a name="elt-a21"></a> Absorption rate from compartment 2 (a21)
===============================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment2](#elt-compartment2) → [a21](#elt-a21)

```xml
<a21
    mean=double
  [ cv=double ]
    distr=("lnorm" or "const")
  />
```

#### Documentation (element)

Absorption rate from the first periphery compartment
(2) to the central compartment. The parameter
k21 = a21 / m where m is the body mass (kg).

It is sampled per-patient when sigma > 0.


#### Documentation (type)

Parameters of some distribution. The mean is that provided and the
standard deviation is cv*mean.

Log-normal:
σ = cv * mean ;
μ = ln(mean) - σ² / 2 ;
X ~ ln N( μ, σ² ) ;
equivalent R sample: rlnorm(1, log(mean) - ((cv * mean)^2) / 2, cv * mean).


### Attributes

#### mean
```xml
mean=double
```
**Units:** (same as base units)


The mean of the distribution.


#### Coefficient of variance
```xml
cv=double
```
**Units:** unitless


Coefficient of variance (mean * cv gives standard deviation).

Must be specified when distribution is not constant.


#### Distribution
```xml
distr=("lnorm" or "const")
```


Selects the distribution to use.

const: constant (no distribution). Setting cv=0 has the same behaviour.

lnorm: log-normal distribution



<a name="elt-compartment3"></a> Third compartment parameters
============================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment3](#elt-compartment3)

```xml
<compartment3>
IN ANY ORDER:
|   <a13 ... /> 
|   <a31 ... /> 
</compartment3>
```
*   [a13](#elt-a13)
*   [a31](#elt-a31)

#### Documentation (element)

Optional element specifying conversion parameters to- and
from- a third compartment.



<a name="elt-a13"></a> Absorption rate to compartment 3 (a13)
=============================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment3](#elt-compartment3) → [a13](#elt-a13)

```xml
<a13
    mean=double
  [ cv=double ]
    distr=("lnorm" or "const")
  />
```

#### Documentation (element)

Absorption rate from the central compartment to the
second periphery compartment (3). The parameter
k13 = a13 / m where m is the body mass (kg).

It is sampled per-patient when sigma > 0.


#### Documentation (type)

Parameters of some distribution. The mean is that provided and the
standard deviation is cv*mean.

Log-normal:
σ = cv * mean ;
μ = ln(mean) - σ² / 2 ;
X ~ ln N( μ, σ² ) ;
equivalent R sample: rlnorm(1, log(mean) - ((cv * mean)^2) / 2, cv * mean).


### Attributes

#### mean
```xml
mean=double
```
**Units:** (same as base units)


The mean of the distribution.


#### Coefficient of variance
```xml
cv=double
```
**Units:** unitless


Coefficient of variance (mean * cv gives standard deviation).

Must be specified when distribution is not constant.


#### Distribution
```xml
distr=("lnorm" or "const")
```


Selects the distribution to use.

const: constant (no distribution). Setting cv=0 has the same behaviour.

lnorm: log-normal distribution



<a name="elt-a31"></a> Absorption rate from compartment 3 (a31)
===============================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment3](#elt-compartment3) → [a31](#elt-a31)

```xml
<a31
    mean=double
  [ cv=double ]
    distr=("lnorm" or "const")
  />
```

#### Documentation (element)

Absorption rate from the second periphery compartment
(3) to the central compartment. The parameter
k31 = a31 / m where m is the body mass (kg).

It is sampled per-patient when sigma > 0.


#### Documentation (type)

Parameters of some distribution. The mean is that provided and the
standard deviation is cv*mean.

Log-normal:
σ = cv * mean ;
μ = ln(mean) - σ² / 2 ;
X ~ ln N( μ, σ² ) ;
equivalent R sample: rlnorm(1, log(mean) - ((cv * mean)^2) / 2, cv * mean).


### Attributes

#### mean
```xml
mean=double
```
**Units:** (same as base units)


The mean of the distribution.


#### Coefficient of variance
```xml
cv=double
```
**Units:** unitless


Coefficient of variance (mean * cv gives standard deviation).

Must be specified when distribution is not constant.


#### Distribution
```xml
distr=("lnorm" or "const")
```


Selects the distribution to use.

const: constant (no distribution). Setting cv=0 has the same behaviour.

lnorm: log-normal distribution



<a name="elt-diagnostics"></a> Diagnostic parameters
====================================================
→ [scenario](#elt-scenario) → [diagnostics](#elt-diagnostics)

```xml
<diagnostics>
IN THIS ORDER:
| ( <diagnostic ... /> )*
</diagnostics>
```
*   [diagnostic](#elt-diagnostic-3)

#### Documentation (element)

Diagnostic model parameters



<a name="elt-diagnostic-3"></a> diagnostic
==========================================
→ [scenario](#elt-scenario) → [diagnostics](#elt-diagnostics) → [diagnostic](#elt-diagnostic-3)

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
*   [deterministic](#elt-deterministic)
*   [stochastic](#elt-stochastic)

### Attributes

#### Name of diagnostic
```xml
name=string
```


Name of this diagnostic (parameterisation). May be used elsewhere in
the XML document to refer to this set of diagnostic parameters.


#### Parasite density units / methodology
```xml
units=("Other" or "Garki" or "Malariatherapy")
```


Parasite densities, as estimated according to standard microscopy
methods, the Garki method, and as derived from Malariatherapy data
are not equivalent. Internally, a "bias" factor is used to convert
values estimated by one methods to values comparable with another
(see AJTMHv75 supplement 2 pp20-21).

This option allows specification of which methodology the density
given in the diagnostic specification is measured with. Values
allowed are: Malariatherapy, Garki and Other. If not specified,
Other is assumed, unless the GARKI_DENSITY_BIAS model option is used,
in which case this option must be specified.



<a name="elt-deterministic"></a> Deterministic detection
========================================================
→ [scenario](#elt-scenario) → [diagnostics](#elt-diagnostics) → [diagnostic](#elt-diagnostic-3) → [deterministic](#elt-deterministic)

```xml
<deterministic
    minDensity=double
  />
```

#### Documentation (element)

Specify that an artificial deterministic test is used: outcome is
positive if parasite density is at least the minimum given.


### Attributes

#### Minimum detectible density
```xml
minDensity=double
```
**Units:** parasites/microlitre
**Min:** 0


The minimum density at which parasites can be detected. If 0,
the test outcome is always positive.



<a name="elt-stochastic"></a> Non-deterministic detection
=========================================================
→ [scenario](#elt-scenario) → [diagnostics](#elt-diagnostics) → [diagnostic](#elt-diagnostic-3) → [stochastic](#elt-stochastic)

```xml
<stochastic
    dens_50=double
    specificity=double
  />
```

#### Documentation (element)

An improved model of detection which is non-deterministic, including
false positive results as well as false negatives.

The probability of a positive outcome is modelled as 1 + s×(x/(x+d) - 1)
where x is the parasite density, d is the density at which the test outcome
has a 50% chance of being positive, and s is the probability of a positive
outcome given no parasites (the specificity).

Some parameterisations:

Microscopy sensitivity/specificity data in Africa;
Source: expert opinion — Allan Schapira
dens_50 = 20.0
specificity = .75

RDT sensitivity/specificity for Plasmodium falciparum in Africa
Source: Murray et al (Clinical Microbiological Reviews, Jan. 2008)
dens_50 = 50.0;
specificity = .942;


### Attributes

#### Density 50
```xml
dens_50=double
```
**Units:** parasites/microlitre
**Min:** 0


The density at which the test outcome has a 50% chance of being positive.


#### Specificity
```xml
specificity=double
```
**Units:** Dimensionless
**Min:** 0
**Max:** 1


The probability of a positive test outcome in the absense of parasites.



<a name="elt-model"></a> Model options and parameters
=====================================================
→ [scenario](#elt-scenario) → [model](#elt-model)

```xml
<model>
IN ANY ORDER:
|   <ModelOptions ... /> 
|   <clinical ... /> 
|   <human ... /> 
| [ <vivax ... /> ]
|   <parameters ... /> 
</model>
```
*   [ModelOptions](#elt-ModelOptions)
*   [clinical](#elt-clinical)
*   [human](#elt-human-2)
*   [vivax](#elt-vivax)
*   [parameters](#elt-parameters)

#### Documentation (element)

Encapsulation of all parameters which describe the model according
to which fitting is done.



<a name="elt-ModelOptions"></a> Model Options
=============================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [ModelOptions](#elt-ModelOptions)

```xml
<ModelOptions>
IN THIS ORDER:
| ( <option ... /> )*
</ModelOptions>
```
*   [option](#elt-option)

#### Documentation (element)

All model options (bug fixes, choices between models, etc.).                    
The list of recognised options can be found in the code at:
model/util/ModelOptions.h and should also be in the wiki.



<a name="elt-clinical"></a> clinical
====================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical)

```xml
<clinical
    healthSystemMemory=string
  >
IN ANY ORDER:
| [ <NeonatalMortality ... /> ]
| [ <NonMalariaFevers ... /> ]
</clinical>
```
*   [NeonatalMortality](#elt-NeonatalMortality)
*   [NonMalariaFevers](#elt-NonMalariaFevers-2)

#### Documentation (type)

Description of clinical parameters that are related to the health-system description, but which contain data
that cannot be changed as part of an intervention and that are not restricted to treatment.


### Attributes

#### Follow-up period during which recurrence is considered a treatment failure
```xml
healthSystemMemory=string
```
**Units:** User-defined (defaults to steps)


Follow-up period during which a recurrence is
considered to be a treatment failure

Can be specified in steps (e.g. 6t) or days (e.g. 28d).



<a name="elt-NeonatalMortality"></a> Neonatal mortality parameters
==================================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NeonatalMortality](#elt-NeonatalMortality)

```xml
<NeonatalMortality
    diagnostic=string
  />
```

### Attributes

#### Diagnostic used to parameterise model
```xml
diagnostic=string
```


The name of a diagnostic used to parameterise the model.

Neonatal mortality is derived from malaria patency of a certain
sub-population of humans. This is the diagnostic used to asses
patency for this purpose.

If this is not specified, the monitoring diagnostic is used.



<a name="elt-NonMalariaFevers-2"></a> NonMalariaFevers
======================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2)

```xml
<NonMalariaFevers>
IN THIS ORDER:
|   <incidence ... /> 
| [ <prNeedTreatmentNMF ... /> ]
| [ <prNeedTreatmentMF ... /> ]
</NonMalariaFevers>
```
*   [incidence](#elt-incidence)
*   [prNeedTreatmentNMF](#elt-prNeedTreatmentNMF)
*   [prNeedTreatmentMF](#elt-prNeedTreatmentMF)

#### Documentation (type)

Description of the incidence of non-malaria fever. Non-malaria fevers
are only modelled if the NON_MALARIA_FEVERS option is used.



<a name="elt-incidence"></a> P(NMF)
===================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2) → [incidence](#elt-incidence)

```xml
<incidence
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</incidence>
```
*   [group](#elt-group-3)

#### Documentation (element)

Probability that a non-malaria fever occurs given that no concurrent
malaria fever occurs.


### Attributes

#### interpolation
```xml
interpolation=("none" or "linear")
```


Interpolation algorithm. Normally it is desirable for age-based
values to be continuous w.r.t. age. By default linear interpolation
is used.

With all algorithms except "none", the age groups are converted to a
set of points centred within each age range. Extra
points are added at each end (zero and infinity) to keep value
constant at both ends of the function. A zero-length age group may
be used as a kind of barrier to adjust the distribution; e.g. with
age group boundaries at 15, 20 and 25 years, a (linear) spline would
be drawn between ages 17.5 and 22.5, whereas with boundaries at
15, 20 and 20 years, a spline would be drawn between ages 17.5 and 20
years (may be desired if individuals are assumed to reach adult size
at 20).

Algorithms:
1. none: input values are used directly
2. linear: straight lines (on an age vs. value graph) are used to
interpolate data points.



<a name="elt-prNeedTreatmentNMF"></a> P(need treatment | NMF)
=============================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2) → [prNeedTreatmentNMF](#elt-prNeedTreatmentNMF)

```xml
<prNeedTreatmentNMF
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</prNeedTreatmentNMF>
```
*   [group](#elt-group-3)

#### Documentation (element)

Probability that a non-malarial fever requires treatment with
antibiotics (assuming fever is not induced by malaria, although
concurrent parasites may be present).


### Attributes

#### interpolation
```xml
interpolation=("none" or "linear")
```


Interpolation algorithm. Normally it is desirable for age-based
values to be continuous w.r.t. age. By default linear interpolation
is used.

With all algorithms except "none", the age groups are converted to a
set of points centred within each age range. Extra
points are added at each end (zero and infinity) to keep value
constant at both ends of the function. A zero-length age group may
be used as a kind of barrier to adjust the distribution; e.g. with
age group boundaries at 15, 20 and 25 years, a (linear) spline would
be drawn between ages 17.5 and 22.5, whereas with boundaries at
15, 20 and 20 years, a spline would be drawn between ages 17.5 and 20
years (may be desired if individuals are assumed to reach adult size
at 20).

Algorithms:
1. none: input values are used directly
2. linear: straight lines (on an age vs. value graph) are used to
interpolate data points.



<a name="elt-prNeedTreatmentMF"></a> P(need treatment | MF)
===========================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2) → [prNeedTreatmentMF](#elt-prNeedTreatmentMF)

```xml
<prNeedTreatmentMF
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</prNeedTreatmentMF>
```
*   [group](#elt-group-3)

#### Documentation (element)

Probability that a malaria fever needs treatment with
antibiotics (assuming fever is induced by malaria, although
concurrent bacteria may be present).

Meaning partially overlaps with separate model for comorbidity
given malaria.


### Attributes

#### interpolation
```xml
interpolation=("none" or "linear")
```


Interpolation algorithm. Normally it is desirable for age-based
values to be continuous w.r.t. age. By default linear interpolation
is used.

With all algorithms except "none", the age groups are converted to a
set of points centred within each age range. Extra
points are added at each end (zero and infinity) to keep value
constant at both ends of the function. A zero-length age group may
be used as a kind of barrier to adjust the distribution; e.g. with
age group boundaries at 15, 20 and 25 years, a (linear) spline would
be drawn between ages 17.5 and 22.5, whereas with boundaries at
15, 20 and 20 years, a spline would be drawn between ages 17.5 and 20
years (may be desired if individuals are assumed to reach adult size
at 20).

Algorithms:
1. none: input values are used directly
2. linear: straight lines (on an age vs. value graph) are used to
interpolate data points.



<a name="elt-human-2"></a> human
================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human-2)

```xml
<human>
IN THIS ORDER:
|   <availabilityToMosquitoes ... /> 
| [ <weight ... /> ]
</human>
```
*   [availabilityToMosquitoes](#elt-availabilityToMosquitoes)
*   [weight](#elt-weight)

#### Documentation (type)

Parameters of host models.



<a name="elt-availabilityToMosquitoes"></a> Availability to mosquitoes
======================================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human-2) → [availabilityToMosquitoes](#elt-availabilityToMosquitoes)

```xml
<availabilityToMosquitoes
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</availabilityToMosquitoes>
```
*   [group](#elt-group-3)

#### Documentation (element)

Availability of humans to mosquitoes relative to an adult, categorized by age group


### Attributes

#### interpolation
```xml
interpolation=("none" or "linear")
```


Interpolation algorithm. Normally it is desirable for age-based
values to be continuous w.r.t. age. By default linear interpolation
is used.

With all algorithms except "none", the age groups are converted to a
set of points centred within each age range. Extra
points are added at each end (zero and infinity) to keep value
constant at both ends of the function. A zero-length age group may
be used as a kind of barrier to adjust the distribution; e.g. with
age group boundaries at 15, 20 and 25 years, a (linear) spline would
be drawn between ages 17.5 and 22.5, whereas with boundaries at
15, 20 and 20 years, a spline would be drawn between ages 17.5 and 20
years (may be desired if individuals are assumed to reach adult size
at 20).

Algorithms:
1. none: input values are used directly
2. linear: straight lines (on an age vs. value graph) are used to
interpolate data points.



<a name="elt-weight"></a> Weight
================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human-2) → [weight](#elt-weight)

```xml
<weight
    multStdDev=double
  >
IN THIS ORDER:
| ( <group ... /> )+
</weight>
```
*   [group](#elt-group-3)

#### Documentation (element)

By age group data on human weight (mass).


### Attributes

#### Standard deviation
```xml
multStdDev=double
```
**Units:** None
**Min:** 0


Each human is assigned a weight multiplier from a normal distribution
with mean 1 and this standard deviation at birth. His/her weight
is this multiplier times the mean from age distribution.
A standard deviation of zero for no heterogeneity is valid; a rough
value from Tanzanian data is 0.14.



<a name="elt-vivax"></a> vivax
==============================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax)

```xml
<vivax>
IN ANY ORDER:
|   <probBloodStageInfectiousToMosq ... /> 
|   <hypnozoiteRelease ... /> 
|   <bloodStageProtectionLatency ... /> 
|   <bloodStageLengthDays ... /> 
|   <clinicalEvents ... /> 
</vivax>
```
*   [probBloodStageInfectiousToMosq](#elt-probBloodStageInfectiousToMosq)
*   [hypnozoiteRelease](#elt-hypnozoiteRelease)
*   [bloodStageProtectionLatency](#elt-bloodStageProtectionLatency)
*   [bloodStageLengthDays](#elt-bloodStageLengthDays)
*   [clinicalEvents](#elt-clinicalEvents)


<a name="elt-probBloodStageInfectiousToMosq"></a> probBloodStageInfectiousToMosq
================================================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [probBloodStageInfectiousToMosq](#elt-probBloodStageInfectiousToMosq)

```xml
<probBloodStageInfectiousToMosq
    value=double
  />
```

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-hypnozoiteRelease"></a> hypnozoiteRelease
======================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [hypnozoiteRelease](#elt-hypnozoiteRelease)

```xml
<hypnozoiteRelease
  [ pSecondRelease=double ] DEFAULT VALUE 0
  >
IN ANY ORDER:
|   <numberHypnozoites ... /> 
|   <firstRelease ... /> 
| [ <secondRelease ... /> ]
</hypnozoiteRelease>
```
*   [numberHypnozoites](#elt-numberHypnozoites)
*   [firstRelease](#elt-firstRelease)
*   [secondRelease](#elt-secondRelease)

#### Documentation (type)

This element defines probabilites when and how many hypnozoites are released from the liverstage into the blood.

The gap between the start of a new brood of hypnozoites and its release are defined as follows:

latentP + latentRelapseDays + randomReleaseDelay

randomReleaseDelay is based on one or two lognormal distributions, which are defined in firstRelease and optionally secondRelease.

You can define 2 release distributions, which get added together and represent the probability of hypnozoites which get released before winter (first release) or after (second release).

You can omit the secondRelease element if no release to the blood happens after winter.


### Attributes

#### latent relapse days
```xml
pSecondRelease=double
```
**Default value:** 0


Probability of a second release. If undefined it is zero.



<a name="elt-numberHypnozoites"></a> Number of Hypnozoites
==========================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [hypnozoiteRelease](#elt-hypnozoiteRelease) → [numberHypnozoites](#elt-numberHypnozoites)

```xml
<numberHypnozoites
    max=int
    base=double
  />
```

#### Documentation (element)

numberHypnozoites calculates the number of hypnozoites in the liver stage based on a base which is between 0 and 1.

This number is random based on the following distribution and normalized:

max
∑ (base ^ n)
n = 0


### Attributes

#### max
```xml
max=int
```

#### base
```xml
base=double
```


<a name="elt-firstRelease"></a> firstRelease
============================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [hypnozoiteRelease](#elt-hypnozoiteRelease) → [firstRelease](#elt-firstRelease)

```xml
<firstRelease
    latentRelapseDays=int
  />
```

#### Documentation (base type)

Parameters of a normal distribution.

Variates are sampled as: X ~ N( mu, sigma² ).


### Attributes

#### latent relapse days
```xml
latentRelapseDays=int
```


Usually 15 days or 10 days (3 or 2 5-day timesteps).



<a name="elt-secondRelease"></a> secondRelease
==============================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [hypnozoiteRelease](#elt-hypnozoiteRelease) → [secondRelease](#elt-secondRelease)

```xml
<secondRelease
    latentRelapseDays=int
  />
```

#### Documentation (base type)

Parameters of a normal distribution.

Variates are sampled as: X ~ N( mu, sigma² ).


### Attributes

#### latent relapse days
```xml
latentRelapseDays=int
```


Usually 15 days or 10 days (3 or 2 5-day timesteps).



<a name="elt-bloodStageProtectionLatency"></a> bloodStageProtectionLatency
==========================================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [bloodStageProtectionLatency](#elt-bloodStageProtectionLatency)

```xml
<bloodStageProtectionLatency
    value=double
  />
```

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-bloodStageLengthDays"></a> bloodStageLengthDays
============================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [bloodStageLengthDays](#elt-bloodStageLengthDays)

```xml
<bloodStageLengthDays
    weibullScale=double
    weibullShape=double
  />
```

### Attributes

#### weibullScale
```xml
weibullScale=double
```

#### weibullShape
```xml
weibullShape=double
```


<a name="elt-clinicalEvents"></a> clinicalEvents
================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [clinicalEvents](#elt-clinicalEvents)

```xml
<clinicalEvents>
IN THIS ORDER:
|   <pPrimaryInfection ... /> 
|   <pRelapseOne ... /> 
|   <pRelapseTwoPlus ... /> 
|   <pEventIsSevere ... /> 
</clinicalEvents>
```
*   [pPrimaryInfection](#elt-pPrimaryInfection)
*   [pRelapseOne](#elt-pRelapseOne)
*   [pRelapseTwoPlus](#elt-pRelapseTwoPlus)
*   [pEventIsSevere](#elt-pEventIsSevere)

#### Documentation (type)

This elements holds all information about probabilites for clinical events from infections and relapses.



<a name="elt-pPrimaryInfection"></a> pPrimaryInfection
======================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [clinicalEvents](#elt-clinicalEvents) → [pPrimaryInfection](#elt-pPrimaryInfection)

```xml
<pPrimaryInfection
    a=double
    b=double
  />
```

### Attributes

#### a
```xml
a=double
```

#### b
```xml
b=double
```


<a name="elt-pRelapseOne"></a> pRelapseOne
==========================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [clinicalEvents](#elt-clinicalEvents) → [pRelapseOne](#elt-pRelapseOne)

```xml
<pRelapseOne
    a=double
    b=double
  />
```

### Attributes

#### a
```xml
a=double
```

#### b
```xml
b=double
```


<a name="elt-pRelapseTwoPlus"></a> pRelapseTwoPlus
==================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [clinicalEvents](#elt-clinicalEvents) → [pRelapseTwoPlus](#elt-pRelapseTwoPlus)

```xml
<pRelapseTwoPlus
    a=double
    b=double
  />
```

### Attributes

#### a
```xml
a=double
```

#### b
```xml
b=double
```


<a name="elt-pEventIsSevere"></a> pEventIsSevere
================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [clinicalEvents](#elt-clinicalEvents) → [pEventIsSevere](#elt-pEventIsSevere)

```xml
<pEventIsSevere
    value=double
  />
```

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-parameters"></a> Parameters of the model of epidemiology
=====================================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [parameters](#elt-parameters)

```xml
<parameters
    interval=int
    iseed=int
    latentp=string
  >
IN THIS ORDER:
| ( <parameter ... /> )+
</parameters>
```
*   [parameter](#elt-parameter)

#### Documentation (element)

Parameters of the epidemiological model


### Attributes

#### Simulation step
```xml
interval=int
```
**Units:** Days

Simulation step

#### Random number seed
```xml
iseed=int
```
**Units:** Number

Seed for RNG

#### Pre-erythrocytic latent period
```xml
latentp=string
```
**Units:** User defined (default: steps)
**Min:** 0
**Max:** 20


Pre-erythrocytic latent period

Can be specified in steps (e.g. 3t) or days (e.g. 15d).



<a name="elt-parameter"></a> parameter
======================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [parameters](#elt-parameters) → [parameter](#elt-parameter)

```xml
<parameter
  [ name=string ]
    number=int
    value=double
  [ include=boolean ]
  />
```

### Attributes

#### Name of parameter
```xml
name=string
```
**Units:** string

Name of parameter

#### Parameter number
```xml
number=int
```
**Units:** Number
**Min:** 1
**Max:** 100


Reference number of input parameter


#### Parameter value
```xml
value=double
```
**Units:** Number
**Min:** 0

Parameter value

#### Sampling indicator
```xml
include=boolean
```
**Units:** Number
**Min:** 0
**Max:** 1


True if parameter is to be sampled in optimization
runs. Not used in simulator app.

