Generated schema 29 documentation
=================================
This page is automatically generated from the following schema file: `scenario_29.xsd`.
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
    analysisNo=int
    name=string
    wuID=int
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:noNamespaceSchemaLocation="scenario_29.xsd"
  >
IN ANY ORDER:
|   <demography ... /> 
|   <monitoring ... /> 
|   <interventions ... /> 
|   <healthSystem ... /> 
|   <entomology ... /> 
| [ <pharmacology ... /> ]
|   <model ... /> 
</scenario>
```
*   [demography](#elt-demography)
*   [monitoring](#elt-monitoring)
*   [interventions](#elt-interventions)
*   [healthSystem](#elt-healthSystem)
*   [entomology](#elt-entomology)
*   [pharmacology](#elt-pharmacology)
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
**Units:** string


Name of intervention


#### Work unit identifier
```xml
wuID=int
```
**Units:** Number
**Min:** 1
**Max:** 100000000


Work unit ID. Only used to validate
checkpointing, to prevent checkpoint cheats.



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
**Units:** string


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
**Units:** years
**Min:** 0
**Max:** 100


Maximum age of simulated humans in years.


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

List of age groups included in demography


#### Documentation (type)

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


Percentage of human population in age group


#### upper bound of age group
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
  [ cohortOnly=boolean ]
  [ firstBoutOnly=boolean ]
  [ firstTreatmentOnly=boolean ]
  [ firstInfectionOnly=boolean ]
  >
IN THIS ORDER:
| [ <continuous ... /> ]
|   <SurveyOptions ... /> 
|   <surveys ... /> 
|   <ageGroup ... /> 
</monitoring>
```
*   [continuous](#elt-continuous)
*   [SurveyOptions](#elt-SurveyOptions)
*   [surveys](#elt-surveys)
*   [ageGroup](#elt-ageGroup-2)

#### Documentation (element)

Description of surveys


### Attributes

#### Name of monitoring information
```xml
name=string
```
**Units:** string


Name of monitoring data


#### Survey only cohort
```xml
cohortOnly=boolean
```


If true, for many output measures, the output comes only from individuals
in the cohort; otherwise output is from the entire population.

Does not need to be specified if no cohort-selecting "interventions"
are present.


#### Time to first episode only
```xml
firstBoutOnly=boolean
```


If true, remove individuals from the cohort at the start of the first episode
(start of a clinical bout) since they were recruited into the cohort.
This is intended for cohort studies that intend to measure time to
first episode, using active case detection.


#### Time to first treatment only
```xml
firstTreatmentOnly=boolean
```


If true, remove individuals from the cohort when they first seek
treatment since they were recruited into the cohort. This is intended
for cohort studies that intend to measure time to first episode,
using passive case detection.


#### Time to first infection only
```xml
firstInfectionOnly=boolean
```


If true, remove individuals from the cohort at completion of the first
survey in which they present with a patent infection since they were
recruited into the cohort. This intended for cohort studies that
intend to measure time to first infection, using active case detection.



<a name="elt-continuous"></a> continuous
========================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [continuous](#elt-continuous)

```xml
<continuous
    period=int
  [ duringInit=boolean ]
  >
IN THIS ORDER:
| ( <option ... /> )*
</continuous>
```
*   [option](#elt-option)

### Attributes

#### Days between reports
```xml
period=int
```
**Units:** Days
**Min:** 1
**Max:** unbounded


Number of timesteps between reports.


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

#### Model options required
```xml
name=string
```


Options define different model structures.
Option name. Must be one of a strictly defined set.
Options are not required to be listed if their default value is desired.


#### Indicator of whether option is required
```xml
value=boolean
```
**Default value:** true


Option value (true/false). Each option has a default value used
if the option is not listed (usually false but sometimes true).



<a name="elt-SurveyOptions"></a> Name of quantity
=================================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [SurveyOptions](#elt-SurveyOptions)

```xml
<SurveyOptions>
IN THIS ORDER:
| ( <option ... /> )*
</SurveyOptions>
```
*   [option](#elt-option)

#### Documentation (element)

List of all active survey options. See include/Survey.h for a list of
supported outputs. Should also be on the wiki.



<a name="elt-surveys"></a> Survey times (time steps)
====================================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys)

```xml
<surveys
    detectionLimit=double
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


Limit above which a human's infection is reported as patent.



<a name="elt-surveyTime"></a> Survey time
=========================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys) → [surveyTime](#elt-surveyTime)

```xml
<surveyTime>
    int
</surveyTime>
```

#### Documentation (element)

Survey time; 0 means just before start of main sim and is a valid survey-point.
Reported data is either from a point-time survey (immediate data) or is collected over the previous year (data from previous timesteps-per-year period).
Simulation will end immediately after last survey is taken.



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


#### Documentation (type)

List of age groups included in surveys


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
| [ <MDA ... /> ]
| [ <vaccine ... /> ]
| [ <IPT ... /> ]
| [ <ITN ... /> ]
| [ <IRS ... /> ]
| [ <vectorDeterrent ... /> ]
| [ <cohort ... /> ]
| [ <importedInfections ... /> ]
| [ <immuneSuppression ... /> ]
| [ <insertR_0Case ... /> ]
| [ <uninfectVectors ... /> ]
| [ <larviciding ... /> ]
</interventions>
```
*   [changeHS](#elt-changeHS)
*   [changeEIR](#elt-changeEIR)
*   [MDA](#elt-MDA)
*   [vaccine](#elt-vaccine)
*   [IPT](#elt-IPT)
*   [ITN](#elt-ITN)
*   [IRS](#elt-IRS)
*   [vectorDeterrent](#elt-vectorDeterrent)
*   [cohort](#elt-cohort)
*   [importedInfections](#elt-importedInfections)
*   [immuneSuppression](#elt-immuneSuppression)
*   [insertR_0Case](#elt-insertR_0Case)
*   [uninfectVectors](#elt-uninfectVectors)
*   [larviciding](#elt-larviciding)

#### Documentation (element)

List of interventions. Generally these are either point-time
distributions of something to some subset of the population, or
continuous-time distribution targetting individuals when they
reach a certain age.


### Attributes

#### Intervention
```xml
name=string
```
**Units:** string

Name of set of interventions


<a name="elt-changeHS"></a> Change health system
================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [changeHS](#elt-changeHS)

```xml
<changeHS
  [ name=string ]
  >
IN THIS ORDER:
| ( <timed ... /> )*
</changeHS>
```
*   [timed](#elt-timed)

#### Documentation (element)

Changes to the health system


### Attributes

#### Name of intervention
```xml
name=string
```
**Units:** string


Name of intervention



<a name="elt-timed"></a> timed
==============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [changeHS](#elt-changeHS) → [timed](#elt-timed)

```xml
<timed
    time=int
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <EventScheduler ... /> 
| |   <ImmediateOutcomes ... /> 
|   <CFR ... /> 
|   <pSequelaeInpatient ... /> 
</timed>
```
*   [EventScheduler](#elt-EventScheduler)
*   [ImmediateOutcomes](#elt-ImmediateOutcomes)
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
time=int
```
**Units:** time-steps
**Min:** 0


Time-step at which this replacement occurs, starting
from 0, the first intervention-period time-step.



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
<uncomplicated>
IN THIS ORDER:
|   <decisions ... /> 
|   <treatments ... /> 
</uncomplicated>
```
*   [decisions](#elt-decisions)
*   [treatments](#elt-treatments)

#### Documentation (type)

A set of decisions and a set of treatments.



<a name="elt-decisions"></a> decisions
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [decisions](#elt-decisions)

```xml
<decisions>
IN THIS ORDER:
| ( <decision ... /> )*
</decisions>
```
*   [decision](#elt-decision)

#### Documentation (type)

Description of decisions for a case management tree. A generic view
of this tree would be that each decision is deterministic, or based on probabilities which
may depend on other decisions. Probabilistic decisions are described here.

In general, each decision has a name, a defined set of outcome values, and a set of
dependent decisions mentioned by name. The following decisions, with their associated
outcomes, are provided by the code (and may not be included here):

* case (uncomplicated only): Returns "UC1" if there is no recent history
of a malarial case, or "UC2" if there is.
* result: Dependent on decision "test", this
performs a parasite density test. Output is one of "none" (no test
performed), "positive", "negative".

The following decisions must be described here:

* test (uncomplicated only): Outputs must be "none", "microscopy" or
"RDT" to describe which test the "result" decision uses.
* treatment: Describes which treatment to use. Values aren't restricted
but must match up with a treatment described in the corresponding
"treatments" section.
* hospitalisation (complicated only): none, immediate or delayed.



<a name="elt-decision"></a> decision
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [decisions](#elt-decisions) → [decision](#elt-decision)

```xml
<decision
    name=string
    depends=string
    values=string
  >
    string
</decision>
```

#### Documentation (type)

A decision describes how to choose between a set of values.

Lexically, it can contain symbols matching "[_\.a-zA-Z0-9]+", round brackets: (),
braces: {} and colons. Whitespace is ignored except to separate symbols.

Syntactically, it must match one TREE, where SYMBOL is a symbol described above.
(Here, "x|y" means x or y, "x+" means x occurs once or more, brackets show grouping.)
TREE := BRANCH_SET | OUTCOME
BRANCH_SET := BRANCH+
BRANCH := DECISION '(' VALUE ')' ( ':' OUTCOME | '{' TREE '}' )
OUTCOME, DECISION, VALUE := SYMBOL

For each BRANCH_SET each BRANCH must have the same DECISION. This
DECISION must be one of the dependencies mentioned in "depends". This
may be:
* another decision, in which case the VALUE immediately following in
brackets must correspond to one of its output values. The BRANCH_SET immediately
containing this BRANCH must represent each output value of the same decision
exactly once, and no parent BRANCH_SET may be for the same DECISION.
* "p": this indicates a probabilistic decision. In this case the value is a
probability, the sum of all values for the BRANCH_SET must be 1 and the decision
must be associated directly with OUTCOMEs (not sub-TREEs).
* "age": this indicates an age-test. The VALUE must have the form "a-b",
indicating that this branch will be taken for individuals aged such
that a <= age < b, where a,b are non-negative real numbers
or the special value "inf", and a <= b. All VALUEs in the
BRANCH_SET must cover all possible (non-negative real) ages, with no
overlap (hence, smallest a must be 0 and greatest b must be inf).

Semantically, each OUTCOME must be one of the values associated with this decision.


### Attributes

#### Name of decision
```xml
name=string
```


The name of this decision. The name must match the regular expression
"[_a-zA-Z0-9]+"; that is it can only contain letters, digits and _ characters
(no spaces, punctuation, etc.).


#### Preceding decisions
```xml
depends=string
```


A comma-separated list of decisions that must have already been evaluated before
this decision can be evaluated. Can be empty. Each must be hard-coded or
described here. Can include the special decisions "p" and "age",
though "age" cannot be combined with any other dependency.


#### Outcome values
```xml
values=string
```


A comma-separated list of outcome values this decision may have.
The name of each value must be of the same form as decision names (i.e.
only contain letters, digits and _ characters).



<a name="elt-treatments"></a> treatments
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments)

```xml
<treatments>
IN THIS ORDER:
| ( <treatment ... /> )*
</treatments>
```
*   [treatment](#elt-treatment)

#### Documentation (type)

A list of drug treatment tables. Each should have a name corresponding to
one of the "drug" decision's values.



<a name="elt-treatment"></a> treatment
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment)

```xml
<treatment
    name=string
  >
IN THIS ORDER:
|   <schedule ... /> 
| ( <modifier ... /> )*
</treatment>
```
*   [schedule](#elt-schedule)
*   [modifier](#elt-modifier)

#### Documentation (type)

A description of a base treatment schedule along with modifiers to handle
delays, quality variations, etc.


### Attributes

#### Treatment administered
```xml
name=string
```
**Units:** string


Name corresponding to one of the drug decision's output values.



<a name="elt-schedule"></a> schedule
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule)

```xml
<schedule>
IN THIS ORDER:
| ( <medicate ... /> )*
</schedule>
```
*   [medicate](#elt-medicate)

#### Documentation (type)

The base (unmodified) schedule of drugs administered for this treatment.



<a name="elt-medicate"></a> medicate
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule) → [medicate](#elt-medicate)

```xml
<medicate
    drug=string
    mg=double
    hour=double
  [ duration=double ]
  />
```

### Attributes

#### drug
```xml
drug=string
```
**Units:** string


Abbreviated name of drug compound


#### drug dose
```xml
mg=double
```
**Units:** mg

Quantity of drug compound

#### time of administration
```xml
hour=double
```
**Units:** hours
**Min:** 0


Number of hours past start of timestep this drug dose is administered
at (first dose should be at hour 0).


#### duration of administration
```xml
duration=double
```
**Units:** hours
**Min:** 0


If this attribute is given, use IV administration instead of orally.

Specifies the number of hours over which the dose is administered.



<a name="elt-modifier"></a> modifier
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier)

```xml
<modifier
    decision=string
  >
EXACTLY ONE OF:
| ( <multiplyQty ... /> )*
| ( <delay ... /> )*
| ( <selectTimeRange ... /> )*
</modifier>
```
*   [multiplyQty](#elt-multiplyQty)
*   [delay](#elt-delay)
*   [selectTimeRange](#elt-selectTimeRange)

#### Documentation (type)

A modifier for this treatment, according to the outputs of a decision.

The "decision" attribute must be the name of a known decision. Then, there must be a set of
multipyQty, delay or selectTimeRange sub-elements, each of which corresponds to one value
output of the decision.


### Attributes

#### decision
```xml
decision=string
```
**Units:** string


Specifies the decision that this modifier acts on.



<a name="elt-multiplyQty"></a> Active ingredient multipliers
============================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [multiplyQty](#elt-multiplyQty)

```xml
<multiplyQty
    value=string
    effect=string
  [ affectsCost=boolean ]
  />
```

#### Documentation (element)

Multiplies the quantity of active ingredients of drugs administered.

The "drugs" attribute is a comma-separated list of all active ingredients administered in
the base schedule (each must be listed once) and the content of this element is a comma-
separated list of multipliers for each active ingredient, listed in the same order as in
the "drugs" attribute. E.g. with drugs="A,B" and content "0.5,1" the quantity of drug A is
halved while that of B is unchanged.


### Attributes

#### value of decision
```xml
value=string
```
**Units:** string


Specifies a value of the decision to act on.


#### List of drugs affected
```xml
effect=string
```
**Units:** string


Comma-separated list of the effect the modifier has on each drug, in
the form DRUG1(EFFECT1),DRUG2(EFFECT2), etc.


#### Affects cost?
```xml
affectsCost=boolean
```
**Units:** none


Does this affect the cost? If false, the effective drug usage (w.r.t.
cost) is unaffected by this modifier; if true it is. Defaults to true
(if omitted).

Is meaningless for delays.



<a name="elt-delay"></a> Active ingredient delays
=================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [delay](#elt-delay)

```xml
<delay
    value=string
    effect=string
  [ affectsCost=boolean ]
  />
```

#### Documentation (element)

Delays administration of drugs listed in the base schedule by so many hours.

The "drugs" attribute is a comma-separated list of all active ingredients administered in
the base schedule (each must be listed once) and the content of this element is a comma-
separated list of delays (in hours) for each active ingredient, listed in the same order as in
the "drugs" attribute. E.g. with drugs="A,B" and content "0,6", drug A is administered as
in the base schedule while drug B is administered 6 hours later than specified.


### Attributes

#### value of decision
```xml
value=string
```
**Units:** string


Specifies a value of the decision to act on.


#### List of drugs affected
```xml
effect=string
```
**Units:** string


Comma-separated list of the effect the modifier has on each drug, in
the form DRUG1(EFFECT1),DRUG2(EFFECT2), etc.


#### Affects cost?
```xml
affectsCost=boolean
```
**Units:** none


Does this affect the cost? If false, the effective drug usage (w.r.t.
cost) is unaffected by this modifier; if true it is. Defaults to true
(if omitted).

Is meaningless for delays.



<a name="elt-selectTimeRange"></a> Active ingredient time-ranges
================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [selectTimeRange](#elt-selectTimeRange)

```xml
<selectTimeRange
    value=string
    effect=string
  [ affectsCost=boolean ]
  />
```

#### Documentation (element)

Selects which drug doses to administer according to time of administration (before times
are modified by delays). Half-open interval: [x,y)

The "drugs" attribute is a comma-separated list of all active ingredients administered in
the base schedule (each must be listed once) and the content of this element is a comma-
separated list of time-ranges (in hours) for each active ingredient, listed in the same
order as in the "drugs" attribute. The time-ranges should be of the form x-y and are
interpreted as the half-open interval [x,y); that is a drug listed with time t will only be
administered if x <= t < y.


### Attributes

#### value of decision
```xml
value=string
```
**Units:** string


Specifies a value of the decision to act on.


#### List of drugs affected
```xml
effect=string
```
**Units:** string


Comma-separated list of the effect the modifier has on each drug, in
the form DRUG1(EFFECT1),DRUG2(EFFECT2), etc.


#### Affects cost?
```xml
affectsCost=boolean
```
**Units:** none


Does this affect the cost? If false, the effective drug usage (w.r.t.
cost) is unaffected by this modifier; if true it is. Defaults to true
(if omitted).

Is meaningless for delays.



<a name="elt-complicated"></a> complicated
==========================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [complicated](#elt-complicated)

```xml
<complicated>
IN THIS ORDER:
|   <decisions ... /> 
|   <treatments ... /> 
</complicated>
```
*   [decisions](#elt-decisions)
*   [treatments](#elt-treatments)

#### Documentation (type)

A set of decisions and a set of treatments.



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

Maximum number of timesteps (including first of case) an individual will
remember they are sick before resetting.



<a name="elt-uncomplicatedCaseDuration"></a> Uncomplicated case duration
========================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [uncomplicatedCaseDuration](#elt-uncomplicatedCaseDuration)

```xml
<uncomplicatedCaseDuration>
    int
</uncomplicatedCaseDuration>
```

#### Documentation (element)

Fixed length of an uncomplicated case of malarial/non-malarial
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

Fixed length of a complicated/severe case of malaria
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

It is sometimes desirable to model delays to treatment seeking in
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
**Units:** none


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
    name=string
  >
IN THIS ORDER:
|   <drugRegimen ... /> 
|   <initialACR ... /> 
|   <compliance ... /> 
|   <nonCompliersEffective ... /> 
|   <pSeekOfficialCareUncomplicated1 ... /> 
|   <pSelfTreatUncomplicated ... /> 
|   <pSeekOfficialCareUncomplicated2 ... /> 
|   <pSeekOfficialCareSevere ... /> 
</ImmediateOutcomes>
```
*   [drugRegimen](#elt-drugRegimen)
*   [initialACR](#elt-initialACR)
*   [compliance](#elt-compliance)
*   [nonCompliersEffective](#elt-nonCompliersEffective)
*   [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1)
*   [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)
*   [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2)
*   [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)

#### Documentation (type)

Description of "immediate outcomes" health system:
Tediosi et al case management model (Case management as
described in AJTMH 75 (suppl 2) pp90-103).


### Attributes

#### Case Management model
```xml
name=string
```
**Units:** string


Name of health system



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

Description of drug regimen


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


<a name="elt-ACT"></a> ACT
==========================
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


<a name="elt-QN"></a> QN
========================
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

Effectiveness of treatment of non compliers



<a name="elt-pSeekOfficialCareUncomplicated1"></a> Probability that a patient with uncomplicated disease seeks official care immediately
========================================================================================================================================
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


<a name="elt-pSelfTreatUncomplicated"></a> Probability that a patient with uncomplicated disease self-treats
============================================================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)

```xml
<pSelfTreatUncomplicated
    value=double
  />
```

#### Documentation (element)

Probability that a patient with uncomplicated
disease self-treats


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


<a name="elt-CFR-2"></a> Case fatality rate in inpatients
=========================================================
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
**Units:** none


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

List of age specific probabilities of sequelae in inpatients,
during a severe bout.


### Attributes

#### interpolation
```xml
interpolation=("none" or "linear")
```
**Units:** none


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
| ( <timed ... /> )*
</changeEIR>
```
*   [timed](#elt-timed-2)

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
**Units:** string


Name of intervention



<a name="elt-timed-2"></a> timed
================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [changeEIR](#elt-changeEIR) → [timed](#elt-timed-2)

```xml
<timed
    time=int
  >
IN THIS ORDER:
| ( <EIRDaily ... /> )+
</timed>
```
*   [EIRDaily](#elt-EIRDaily)

#### Documentation (type)

Replacement transmission levels. Disables feedback of
human infectiousness to mosquitoes on further mosquito
to human transmission. Must last until end of simulation.


### Attributes

#### Time
```xml
time=int
```
**Units:** time-steps
**Min:** 0


Time-step at which this replacement occurs, starting
from 0, the first intervention-period time-step.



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
There must be at least a years' worth of entries (365), and if there
are more, values are wrapped and averaged (i.e. value for first day
of year is taken as the mean of values for days 0, 365+0, 2*365+0,
etc.).


### Attributes

#### Time origin of EIR sequence
```xml
origin=string
```





<a name="elt-MDA"></a> Mass drug administration
===============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA)

```xml
<MDA
  [ name=string ]
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| | [ <diagnostic ... /> ]
| | [ <description ... /> ]
| ( <timed ... /> )*
</MDA>
```
*   [diagnostic](#elt-diagnostic)
*   [description](#elt-description)
*   [timed](#elt-timed-3)

#### Documentation (element)

Description and deployment of MDA interventions
(can also be configured as screen and treat or intermittent
preventative treatment with 1-day time-step models).

Currently neither diagnostic nor description need be provided for
5-day timestep model; this may change in the future.


### Attributes

#### Name of intervention
```xml
name=string
```
**Units:** string


Name of intervention



<a name="elt-diagnostic"></a> Diagnostic (5-day)
================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [diagnostic](#elt-diagnostic)

```xml
<diagnostic>
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <deterministic ... /> 
| |   <stochastic ... /> 
</diagnostic>
```
*   [deterministic](#elt-deterministic)
*   [stochastic](#elt-stochastic)

#### Documentation (element)

Description of diagnostic used by mass treatment option
of five-day case management model — may be used to model
MDA without diagnostic or MSAT.

Drugs are administered whenever the test outcome is positive.



<a name="elt-deterministic"></a> Deterministic detection
========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [diagnostic](#elt-diagnostic) → [deterministic](#elt-deterministic)

```xml
<deterministic
    minDensity=double
  />
```

#### Documentation (element)

Specify that an artificial deterministic test is used: drugs are
administered if parasite density is at least the minimum given.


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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [diagnostic](#elt-diagnostic) → [stochastic](#elt-stochastic)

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
**Units:** none
**Min:** 0
**Max:** 1


The probability of a positive test outcome in the absense of parasites.



<a name="elt-description"></a> Diagnostic and treatment (1-day)
===============================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description)

```xml
<description
  [ name=string ]
  >
IN THIS ORDER:
|   <decisions ... /> 
|   <treatments ... /> 
</description>
```
*   [decisions](#elt-decisions)
*   [treatments](#elt-treatments)

#### Documentation (element)

Description of treatment type used by mass treatment option
of one-day case management model. Can be used to describe
one-size-fits-all mass drug dosing, age-based mass drug dosing
and screen-and-treat. Number of treatments given can be
reported by the nMDAs option.


#### Documentation (base type)

A set of decisions and a set of treatments.


### Attributes

#### Intervention
```xml
name=string
```
**Units:** string

Name of set of interventions


<a name="elt-timed-3"></a> Mass administration
==============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [timed](#elt-timed-3)

```xml
<timed
    time=int
  [ maxAge=double ] DEFAULT VALUE 100
  [ minAge=double ] DEFAULT VALUE 0
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  />
```

#### Documentation (element)

List of timed deployments of mass-drug-administration.


### Attributes

#### Time
```xml
time=int
```
**Units:** time-steps
**Min:** 0


Time-step at which this intervention occurs, starting
from 0, the first intervention-period time-step.


#### Maximum age of eligible individuals
```xml
maxAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100
**Default value:** 100


Maximum age of eligible individuals (defaults to 100)


#### Minimum age of eligible individuals
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100
**Default value:** 0


Minimum age of eligible individuals (defaults to 0)


#### Coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention


#### Cohort only
```xml
cohort=boolean
```
**Units:** Proportion
**Min:** 0
**Max:** 1
**Default value:** false


Restrict distribution to chosen cohort.



<a name="elt-vaccine"></a> Vaccines
===================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine)

```xml
<vaccine
  [ name=string ]
  >
IN THIS ORDER:
| ( <description ... /> ){0,3}
| ( <continuous ... /> )*
| ( <timed ... /> )*
</vaccine>
```
*   [description](#elt-description-2)
*   [continuous](#elt-continuous-2)
*   [timed](#elt-timed-4)

#### Documentation (element)

Description and deployment of vaccine interventions.


### Attributes

#### Name of intervention
```xml
name=string
```
**Units:** string


Name of intervention



<a name="elt-description-2"></a> description
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [description](#elt-description-2)

```xml
<description
    vaccineType=("PEV" or "BSV" or "TBV")
  [ name=string ]
  >
IN THIS ORDER:
|   <decay ... /> 
|   <efficacyB ... /> 
| ( <initialEfficacy ... /> )+
</description>
```
*   [decay](#elt-decay)
*   [efficacyB](#elt-efficacyB)
*   [initialEfficacy](#elt-initialEfficacy)

#### Documentation (type)
List of vaccine descriptions

### Attributes

#### Type of vaccine
```xml
vaccineType=("PEV" or "BSV" or "TBV")
```
**Units:** Code

Type of vaccine

#### Vaccine
```xml
name=string
```
**Units:** string

Name of vaccine


<a name="elt-decay"></a> Decay of effect
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [description](#elt-description-2) → [decay](#elt-decay)

```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
    L=double
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (element)

Specification of decay of efficacy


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
L=double
```
**Units:** Years
**Min:** 0


Scale parameter of distribution. With the smooth-compact (smooth
function with compact support), step and linear functions, this is the
age at which the parameter has decayed to 0; with the other three
functions, this is the age at which the parameter has decayed to half
its original value. Not used for constant decay (though must be
specified anyway).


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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [description](#elt-description-2) → [efficacyB](#elt-efficacyB)

```xml
<efficacyB
    value=double
  />
```

#### Documentation (element)

Measure of variation in vaccine efficacy


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-initialEfficacy"></a> initialEfficacy
==================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [description](#elt-description-2) → [initialEfficacy](#elt-initialEfficacy)

```xml
<initialEfficacy
    value=double
  />
```

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-continuous-2"></a> Age-based vaccination
=====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [continuous](#elt-continuous-2)

```xml
<continuous
    targetAgeYrs=double
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ begin=int ] DEFAULT VALUE 0
  [ end=int ] DEFAULT VALUE 2147483647
  />
```

#### Documentation (element)
List of ages at which vaccination takes place
(through EPI, post-natal and school-based programmes, etc.).


### Attributes

#### Target age
```xml
targetAgeYrs=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Target age of intervention


#### Proportion covered
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention


#### Cohort only
```xml
cohort=boolean
```
**Units:** Proportion
**Min:** 0
**Max:** 1
**Default value:** false


Restrict distribution to chosen cohort (default: false).


#### First timestep active
```xml
begin=int
```
**Units:** Timesteps
**Min:** 0
**Max:** 2147483647
**Default value:** 0


First timestep (from 0 at the beginning of the intervention period)
this item is active. Defaults to 0.


#### End timestep
```xml
end=int
```
**Units:** Timesteps
**Min:** 0
**Max:** 2147483647
**Default value:** 2147483647


End of the period during which the intervention is active (to be
exact, the first timestep of the intervention period at which the item
becomes inactive). Defaults to 2147483647.



<a name="elt-timed-4"></a> Mass vaccination
===========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [timed](#elt-timed-4)

```xml
<timed
  [ cumulativeWithMaxAge=double ]
  />
```

#### Documentation (element)

List of timed mass vaccinations in the community


### Attributes

#### Cumulative deployment: maximum age
```xml
cumulativeWithMaxAge=double
```
**Units:** Years
**Min:** 0


If present, activate cumulate deployment mode where intervention
is only deployed to individuals not already considered protected
in sufficient quantity to bring the total proportion of people
covered up to level described by "coverage".

Individuals are considered already protected by this intervention
when the age of the last net/dose/etc. received is less than
"maximum age" (this attribute) years old (i.e. when
timeLastDeployment+maximumAge>currentTimeStep).



<a name="elt-IPT"></a> Intermittent preventative treatment
==========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [IPT](#elt-IPT)

```xml
<IPT
  [ name=string ]
  >
IN THIS ORDER:
|   <description ... /> 
| ( <continuous ... /> )*
| ( <timed ... /> )*
</IPT>
```
*   [description](#elt-description-3)
*   [continuous](#elt-continuous-3)
*   [timed](#elt-timed-5)

#### Documentation (element)

Description and deployment of IPT interventions.


### Attributes

#### Name of intervention
```xml
name=string
```
**Units:** string


Name of intervention



<a name="elt-description-3"></a> description
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [IPT](#elt-IPT) → [description](#elt-description-3)

```xml
<description
    iptiEffect=int
  [ name=string ]
  >
IN THIS ORDER:
| ( <infGenotype ... /> )+
</description>
```
*   [infGenotype](#elt-infGenotype)

### Attributes

#### Description of ipti effect
```xml
iptiEffect=int
```
**Units:** List of Elementes

Description of ipti effect

#### IPT name
```xml
name=string
```
**Units:** string

Name of IPT intervention


<a name="elt-infGenotype"></a> infGenotype
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [IPT](#elt-IPT) → [description](#elt-description-3) → [infGenotype](#elt-infGenotype)

```xml
<infGenotype
    name=string
    freq=double
    ACR=double
    proph=int
    tolPeriod=int
    atten=double
  />
```

### Attributes

#### Age specific intervention
```xml
name=string
```
**Units:** string


Name of age specific intervention


#### Frequency
```xml
freq=double
```


Frequency of parasite genotype


#### ACR
```xml
ACR=double
```


Adequate clinical response (proportion)


#### Prophylactic period
```xml
proph=int
```


Prophylactic period


#### Tolerance period
```xml
tolPeriod=int
```


Tolerance period


#### Tolerance period
```xml
atten=double
```


Tolerance period



<a name="elt-continuous-3"></a> Age-based IPT deployment
========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [IPT](#elt-IPT) → [continuous](#elt-continuous-3)

```xml
<continuous
    targetAgeYrs=double
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ begin=int ] DEFAULT VALUE 0
  [ end=int ] DEFAULT VALUE 2147483647
  />
```

#### Documentation (element)
List of ages at which IPTi/IPTc deployment takes place
(through EPI, post-natal and school-based programmes, etc.).


### Attributes

#### Target age
```xml
targetAgeYrs=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Target age of intervention


#### Proportion covered
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention


#### Cohort only
```xml
cohort=boolean
```
**Units:** Proportion
**Min:** 0
**Max:** 1
**Default value:** false


Restrict distribution to chosen cohort (default: false).


#### First timestep active
```xml
begin=int
```
**Units:** Timesteps
**Min:** 0
**Max:** 2147483647
**Default value:** 0


First timestep (from 0 at the beginning of the intervention period)
this item is active. Defaults to 0.


#### End timestep
```xml
end=int
```
**Units:** Timesteps
**Min:** 0
**Max:** 2147483647
**Default value:** 2147483647


End of the period during which the intervention is active (to be
exact, the first timestep of the intervention period at which the item
becomes inactive). Defaults to 2147483647.



<a name="elt-timed-5"></a> Mass IPT administration
==================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [IPT](#elt-IPT) → [timed](#elt-timed-5)

```xml
<timed
  [ cumulativeWithMaxAge=double ]
  />
```

#### Documentation (element)

List of timed IPTi/IPTc distribution


### Attributes

#### Cumulative deployment: maximum age
```xml
cumulativeWithMaxAge=double
```
**Units:** Years
**Min:** 0


If present, activate cumulate deployment mode where intervention
is only deployed to individuals not already considered protected
in sufficient quantity to bring the total proportion of people
covered up to level described by "coverage".

Individuals are considered already protected by this intervention
when the age of the last net/dose/etc. received is less than
"maximum age" (this attribute) years old (i.e. when
timeLastDeployment+maximumAge>currentTimeStep).



<a name="elt-ITN"></a> Bed nets
===============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN)

```xml
<ITN
  [ name=string ]
  >
IN THIS ORDER:
|   <description ... /> 
| ( <continuous ... /> )*
| ( <timed ... /> )*
</ITN>
```
*   [description](#elt-description-4)
*   [continuous](#elt-continuous-4)
*   [timed](#elt-timed-6)

#### Documentation (element)

Description and deployment of bed-net interventions (ITNs, LLINs).


### Attributes

#### Name of intervention
```xml
name=string
```
**Units:** string


Name of intervention



<a name="elt-description-4"></a> description
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4)

```xml
<description>
IN THIS ORDER:
|   <usage ... /> 
|   <holeRate ... /> 
|   <ripRate ... /> 
|   <ripFactor ... /> 
|   <initialInsecticide ... /> 
|   <insecticideDecay ... /> 
|   <attritionOfNets ... /> 
| ( <anophelesParams ... /> )+
</description>
```
*   [usage](#elt-usage)
*   [holeRate](#elt-holeRate)
*   [ripRate](#elt-ripRate)
*   [ripFactor](#elt-ripFactor)
*   [initialInsecticide](#elt-initialInsecticide)
*   [insecticideDecay](#elt-insecticideDecay)
*   [attritionOfNets](#elt-attritionOfNets)
*   [anophelesParams](#elt-anophelesParams)


<a name="elt-usage"></a> Usage level of nets by humans
======================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [usage](#elt-usage)

```xml
<usage
    value=double
  />
```

#### Documentation (element)

The proportion of the time during the night that humans use nets
while indoors (fixed parameter).

At the moment this is constant across humans and deterministic:
relative attractiveness and survival factors are
base*(1-usage*m) + intervention_factor*usage*m
where m is the proportion of time mosquitoes bite while humans are
indoors.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-holeRate"></a> Rate at which holes are made
========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [holeRate](#elt-holeRate)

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

Variates are sampled as: X ~ log N( log(mean)-sigma²/2, sigma² ).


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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [ripRate](#elt-ripRate)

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

Variates are sampled as: X ~ log N( log(mean)-sigma²/2, sigma² ).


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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [ripFactor](#elt-ripFactor)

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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [initialInsecticide](#elt-initialInsecticide)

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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [insecticideDecay](#elt-insecticideDecay)

```xml
<insecticideDecay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
    L=double
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (element)

Decay curve for insecticide content of nets.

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
L=double
```
**Units:** Years
**Min:** 0


Scale parameter of distribution. With the smooth-compact (smooth
function with compact support), step and linear functions, this is the
age at which the parameter has decayed to 0; with the other three
functions, this is the age at which the parameter has decayed to half
its original value. Not used for constant decay (though must be
specified anyway).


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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [attritionOfNets](#elt-attritionOfNets)

```xml
<attritionOfNets
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
    L=double
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```

#### Documentation (element)

Specifies the rate at which nets are disposed of over time.

In the current model, nets are disposed of randomly (no correlation
with state of decay) such that the chance of each net surviving until
age t is the value of this decay function at time t. Equivalently
(where a large number of nets are distributed at the same time), the
proportion of nets remaining in use should match this decay function
over time.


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
L=double
```
**Units:** Years
**Min:** 0


Scale parameter of distribution. With the smooth-compact (smooth
function with compact support), step and linear functions, this is the
age at which the parameter has decayed to 0; with the other three
functions, this is the age at which the parameter has decayed to half
its original value. Not used for constant decay (though must be
specified anyway).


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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [anophelesParams](#elt-anophelesParams)

```xml
<anophelesParams
    mosquito=string
  >
IN THIS ORDER:
|   <deterrency ... /> 
|   <preprandialKillingEffect ... /> 
|   <postprandialKillingEffect ... /> 
</anophelesParams>
```
*   [deterrency](#elt-deterrency)
*   [preprandialKillingEffect](#elt-preprandialKillingEffect)
*   [postprandialKillingEffect](#elt-postprandialKillingEffect)

### Attributes

#### Mosquito species
```xml
mosquito=string
```


Name of the affected anopheles-mosquito species.



<a name="elt-deterrency"></a> Relative attractiveness
=====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [anophelesParams](#elt-anophelesParams) → [deterrency](#elt-deterrency)

```xml
<deterrency
    holeFactor=double
    insecticideFactor=double
    interactionFactor=double
    holeScalingFactor=double
    insecticideScalingFactor=double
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


#### Insecticide factor
```xml
insecticideFactor=double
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

#### Insecticide scaling factor
```xml
insecticideScalingFactor=double
```
**Units:** none
**Min:** 0


<a name="elt-preprandialKillingEffect"></a> Pre-prandial killing effect
=======================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [anophelesParams](#elt-anophelesParams) → [preprandialKillingEffect](#elt-preprandialKillingEffect)

```xml
<preprandialKillingEffect
    baseFactor=double
  />
```

#### Documentation (element)

Effect of net on survival mosquitoes as they seek to bite a human
after choosing that human relative to the same person not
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
**Units:** none


<a name="elt-postprandialKillingEffect"></a> Post-prandial killing effect
=========================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [anophelesParams](#elt-anophelesParams) → [postprandialKillingEffect](#elt-postprandialKillingEffect)

```xml
<postprandialKillingEffect
    baseFactor=double
  />
```

#### Documentation (element)

Effect of net on survival mosquitoes as they seek to escape from
a human host after a blood meal, relative to the same person
not sleeping under a net. Parameterisations should take into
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
**Units:** none


<a name="elt-continuous-4"></a> Age-based bed-net deployment
============================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [continuous](#elt-continuous-4)

```xml
<continuous
    targetAgeYrs=double
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ begin=int ] DEFAULT VALUE 0
  [ end=int ] DEFAULT VALUE 2147483647
  />
```

#### Documentation (element)
List of ages at which bed-net deployment takes place
(through EPI, post-natal and school-based programmes, etc.).


### Attributes

#### Target age
```xml
targetAgeYrs=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Target age of intervention


#### Proportion covered
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention


#### Cohort only
```xml
cohort=boolean
```
**Units:** Proportion
**Min:** 0
**Max:** 1
**Default value:** false


Restrict distribution to chosen cohort (default: false).


#### First timestep active
```xml
begin=int
```
**Units:** Timesteps
**Min:** 0
**Max:** 2147483647
**Default value:** 0


First timestep (from 0 at the beginning of the intervention period)
this item is active. Defaults to 0.


#### End timestep
```xml
end=int
```
**Units:** Timesteps
**Min:** 0
**Max:** 2147483647
**Default value:** 2147483647


End of the period during which the intervention is active (to be
exact, the first timestep of the intervention period at which the item
becomes inactive). Defaults to 2147483647.



<a name="elt-timed-6"></a> Mass ITN deployment
==============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [timed](#elt-timed-6)

```xml
<timed
  [ cumulativeWithMaxAge=double ]
  />
```

#### Documentation (element)

List of timed ITN deployment in the community


### Attributes

#### Cumulative deployment: maximum age
```xml
cumulativeWithMaxAge=double
```
**Units:** Years
**Min:** 0


If present, activate cumulate deployment mode where intervention
is only deployed to individuals not already considered protected
in sufficient quantity to bring the total proportion of people
covered up to level described by "coverage".

Individuals are considered already protected by this intervention
when the age of the last net/dose/etc. received is less than
"maximum age" (this attribute) years old (i.e. when
timeLastDeployment+maximumAge>currentTimeStep).



<a name="elt-IRS"></a> Indoor residual spraying
===============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS)

```xml
<IRS
  [ name=string ]
  >
IN THIS ORDER:
|   <decay ... /> 
| ( <anophelesParams ... /> )+
| ( <timed ... /> )*
</IRS>
```
*   [decay](#elt-decay-2)
*   [anophelesParams](#elt-anophelesParams-2)
*   [timed](#elt-timed-7)

#### Documentation (element)

Description and deployment of indoor insecticide interventions
(IRS, durable wall linings, insecticide-treated-paint, etc.)


### Attributes

#### Name of intervention
```xml
name=string
```
**Units:** string


Name of intervention



<a name="elt-decay-2"></a> decay
================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [decay](#elt-decay-2)

```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
    L=double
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
L=double
```
**Units:** Years
**Min:** 0


Scale parameter of distribution. With the smooth-compact (smooth
function with compact support), step and linear functions, this is the
age at which the parameter has decayed to 0; with the other three
functions, this is the age at which the parameter has decayed to half
its original value. Not used for constant decay (though must be
specified anyway).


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



<a name="elt-anophelesParams-2"></a> anophelesParams
====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2)

```xml
<anophelesParams>
IN THIS ORDER:
|   <deterrency ... /> 
</anophelesParams>
```
*   [deterrency](#elt-deterrency-2)
*   [killingEffect](#elt-killingEffect)

#### Documentation (base type)

Descriptions of initial effectiveness of each of the effects of
interventions. Decay is specified by a separate element (ITNDecay etc.)



<a name="elt-deterrency-2"></a> Deterrency
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [deterrency](#elt-deterrency-2)

```xml
<deterrency
    value=double
  />
```

#### Documentation (element)

One minus this multiplies the host's availability.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-killingEffect"></a> killing effect
===============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [killingEffect](#elt-killingEffect)

```xml
<killingEffect
    value=double
  />
```

#### Documentation (element)

One minus this multiplies the survival rate of resting mosquitoes.


### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-timed-7"></a> Mass IRS deployment
==============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [timed](#elt-timed-7)

```xml
<timed
  [ cumulativeWithMaxAge=double ]
  />
```

#### Documentation (element)

List of timed IRS deployment in the community


### Attributes

#### Cumulative deployment: maximum age
```xml
cumulativeWithMaxAge=double
```
**Units:** Years
**Min:** 0


If present, activate cumulate deployment mode where intervention
is only deployed to individuals not already considered protected
in sufficient quantity to bring the total proportion of people
covered up to level described by "coverage".

Individuals are considered already protected by this intervention
when the age of the last net/dose/etc. received is less than
"maximum age" (this attribute) years old (i.e. when
timeLastDeployment+maximumAge>currentTimeStep).



<a name="elt-vectorDeterrent"></a> Vector deterrents
====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorDeterrent](#elt-vectorDeterrent)

```xml
<vectorDeterrent
  [ name=string ]
  >
IN THIS ORDER:
|   <decay ... /> 
| ( <anophelesParams ... /> )+
| ( <timed ... /> )*
</vectorDeterrent>
```
*   [decay](#elt-decay-3)
*   [anophelesParams](#elt-anophelesParams-3)
*   [timed](#elt-timed-8)

#### Documentation (element)

Description and deployment of interventions affecting only
human-mosquito availability (deterrents).


### Attributes

#### Name of intervention
```xml
name=string
```
**Units:** string


Name of intervention



<a name="elt-decay-3"></a> decay
================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorDeterrent](#elt-vectorDeterrent) → [decay](#elt-decay-3)

```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
    L=double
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
L=double
```
**Units:** Years
**Min:** 0


Scale parameter of distribution. With the smooth-compact (smooth
function with compact support), step and linear functions, this is the
age at which the parameter has decayed to 0; with the other three
functions, this is the age at which the parameter has decayed to half
its original value. Not used for constant decay (though must be
specified anyway).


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



<a name="elt-anophelesParams-3"></a> anophelesParams
====================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorDeterrent](#elt-vectorDeterrent) → [anophelesParams](#elt-anophelesParams-3)

```xml
<anophelesParams
    mosquito=string
  >
IN THIS ORDER:
|   <deterrency ... /> 
</anophelesParams>
```
*   [deterrency](#elt-deterrency-2)

#### Documentation (type)

Descriptions of initial effectiveness of each of the effects of
interventions. Decay is specified by a separate element (ITNDecay etc.)


### Attributes

#### Mosquito species
```xml
mosquito=string
```


Name of the affected anopheles-mosquito species.



<a name="elt-timed-8"></a> Mass deployment
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorDeterrent](#elt-vectorDeterrent) → [timed](#elt-timed-8)

```xml
<timed
  [ cumulativeWithMaxAge=double ]
  />
```

#### Documentation (element)

List of timed mosquito deterrent deployment in the community


### Attributes

#### Cumulative deployment: maximum age
```xml
cumulativeWithMaxAge=double
```
**Units:** Years
**Min:** 0


If present, activate cumulate deployment mode where intervention
is only deployed to individuals not already considered protected
in sufficient quantity to bring the total proportion of people
covered up to level described by "coverage".

Individuals are considered already protected by this intervention
when the age of the last net/dose/etc. received is less than
"maximum age" (this attribute) years old (i.e. when
timeLastDeployment+maximumAge>currentTimeStep).



<a name="elt-cohort"></a> Cohort recruitment
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [cohort](#elt-cohort)

```xml
<cohort
  [ name=string ]
  >
IN THIS ORDER:
| ( <continuous ... /> )*
| ( <timed ... /> )*
</cohort>
```
*   [continuous](#elt-continuous-5)
*   [timed](#elt-timed-9)

#### Documentation (element)

Recruitment of cohort as a pseudo-intervention.


### Attributes

#### Name of intervention
```xml
name=string
```
**Units:** string


Name of intervention



<a name="elt-continuous-5"></a> Age-based cohort recruitment
============================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [cohort](#elt-cohort) → [continuous](#elt-continuous-5)

```xml
<continuous
    targetAgeYrs=double
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ begin=int ] DEFAULT VALUE 0
  [ end=int ] DEFAULT VALUE 2147483647
  />
```

#### Documentation (element)
List of ages at which cohort recruitment takes place.


### Attributes

#### Target age
```xml
targetAgeYrs=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Target age of intervention


#### Proportion covered
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention


#### Cohort only
```xml
cohort=boolean
```
**Units:** Proportion
**Min:** 0
**Max:** 1
**Default value:** false


Restrict distribution to chosen cohort (default: false).


#### First timestep active
```xml
begin=int
```
**Units:** Timesteps
**Min:** 0
**Max:** 2147483647
**Default value:** 0


First timestep (from 0 at the beginning of the intervention period)
this item is active. Defaults to 0.


#### End timestep
```xml
end=int
```
**Units:** Timesteps
**Min:** 0
**Max:** 2147483647
**Default value:** 2147483647


End of the period during which the intervention is active (to be
exact, the first timestep of the intervention period at which the item
becomes inactive). Defaults to 2147483647.



<a name="elt-timed-9"></a> Mass cohort selection
================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [cohort](#elt-cohort) → [timed](#elt-timed-9)

```xml
<timed
  [ cumulativeWithMaxAge=double ]
  />
```

#### Documentation (element)
List of times of mass cohort selection.


### Attributes

#### Cumulative deployment: maximum age
```xml
cumulativeWithMaxAge=double
```
**Units:** Years
**Min:** 0


If present, activate cumulate deployment mode where intervention
is only deployed to individuals not already considered protected
in sufficient quantity to bring the total proportion of people
covered up to level described by "coverage".

Individuals are considered already protected by this intervention
when the age of the last net/dose/etc. received is less than
"maximum age" (this attribute) years old (i.e. when
timeLastDeployment+maximumAge>currentTimeStep).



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
*   [timed](#elt-timed-10)

#### Documentation (element)

Models importation of P. falciparum infections directly into humans
from an external source. This is infections, not inoculations or
EIR being imported.


### Attributes

#### Name of intervention
```xml
name=string
```
**Units:** string


Name of intervention



<a name="elt-timed-10"></a> Rate of importation
===============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections) → [timed](#elt-timed-10)

```xml
<timed
  [ period=int ] DEFAULT VALUE 0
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
period=int
```
**Units:** time-steps
**Min:** 0
**Default value:** 0


If period is 0 (or effectively infinite), the last specified
value remains indefinitely in effect, otherwise the times of
all values specified must be less than the period, and values
are repeated modulo period (timestep period+2 has same value
as timestep 2, etc.).



<a name="elt-rate"></a> rate
============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections) → [timed](#elt-timed-10) → [rate](#elt-rate)

```xml
<rate
    time=int
  />
```

#### Documentation (type)
A time-rate pair.

### Attributes

#### Time
```xml
time=int
```
**Units:** time-steps
**Min:** 0


<a name="elt-immuneSuppression"></a> Immune suppression
=======================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [immuneSuppression](#elt-immuneSuppression)

```xml
<immuneSuppression>
IN THIS ORDER:
| ( <timed ... /> )*
</immuneSuppression>
```
*   [timed](#elt-timed-11)

#### Documentation (element)

Removes all exposure-related immunity gained over time by hosts
without removing infections.

Hypothetical, but potentially useful to simulate scenarios with
unprotected humans.



<a name="elt-timed-11"></a> timed
=================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [immuneSuppression](#elt-immuneSuppression) → [timed](#elt-timed-11)

```xml
<timed
    time=int
  [ maxAge=double ] DEFAULT VALUE 100
  [ minAge=double ] DEFAULT VALUE 0
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  />
```

### Attributes

#### Time
```xml
time=int
```
**Units:** time-steps
**Min:** 0


Time-step at which this intervention occurs, starting
from 0, the first intervention-period time-step.


#### Maximum age of eligible individuals
```xml
maxAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100
**Default value:** 100


Maximum age of eligible individuals (defaults to 100)


#### Minimum age of eligible individuals
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100
**Default value:** 0


Minimum age of eligible individuals (defaults to 0)


#### Coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention


#### Cohort only
```xml
cohort=boolean
```
**Units:** Proportion
**Min:** 0
**Max:** 1
**Default value:** false


Restrict distribution to chosen cohort.



<a name="elt-insertR_0Case"></a> Insert R_0 case
================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [insertR_0Case](#elt-insertR_0Case)

```xml
<insertR_0Case>
IN THIS ORDER:
| ( <timed ... /> )*
</insertR_0Case>
```
*   [timed](#elt-timed-12)

#### Documentation (element)

Used to simulate R_0. First, infections should be eliminated,
immunity removed, and the population given an effective transmission-
blocking vaccine (not done by this intervention). Then this
intervention may be used to: pick one human, infect him, administer
a fully effective Preerythrocytic vaccine and remove
transmission-blocking vaccine effect on this human. Thus only this
one human will be a source of infections in an unprotected population,
and will not reinfected himself.



<a name="elt-timed-12"></a> timed
=================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [insertR_0Case](#elt-insertR_0Case) → [timed](#elt-timed-12)

```xml
<timed
    time=int
  />
```

### Attributes

#### Time
```xml
time=int
```
**Units:** time-steps
**Min:** 0


Time-step at which this intervention occurs, starting
from 0, the first intervention-period time-step.



<a name="elt-uninfectVectors"></a> Uninfect vectors
===================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [uninfectVectors](#elt-uninfectVectors)

```xml
<uninfectVectors>
IN THIS ORDER:
| ( <timed ... /> )*
</uninfectVectors>
```
*   [timed](#elt-timed-13)

#### Documentation (element)

Removes all infections from mosquitoes -- resulting in zero EIR to
humans, until such time that mosquitoes are re-infected and become
infectious. Only effectious in dynamic EIR mode (when changeEIR was
not used).

Hypothetical, but potentially useful to simulate a setting starting
from no infections, but with enough mosquitoes to reach a set
equilibrium of exposure.



<a name="elt-timed-13"></a> timed
=================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [uninfectVectors](#elt-uninfectVectors) → [timed](#elt-timed-13)

```xml
<timed
    time=int
  />
```

### Attributes

#### Time
```xml
time=int
```
**Units:** time-steps
**Min:** 0


Time-step at which this intervention occurs, starting
from 0, the first intervention-period time-step.



<a name="elt-larviciding"></a> Simple larviciding intervention
==============================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [larviciding](#elt-larviciding)

```xml
<larviciding
  [ name=string ]
  >
IN THIS ORDER:
| ( <anopheles ... /> )+
</larviciding>
```
*   [anopheles](#elt-anopheles)

#### Documentation (element)

Simple larviciding intervention description.


### Attributes

#### Name of intervention
```xml
name=string
```
**Units:** string


Name of intervention



<a name="elt-anopheles"></a> anopheles
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [larviciding](#elt-larviciding) → [anopheles](#elt-anopheles)

```xml
<anopheles
    mosquito=string
    effectiveness=double
    duration=int
  />
```

### Attributes

#### Mosquito to be larvicided
```xml
mosquito=string
```


Mosquito to be larvicided


#### Proportionate reduction in emergence
```xml
effectiveness=double
```
**Units:** none
**Min:** 0
**Max:** 1


Proportional reduction in emergence rate


#### Duration of activity
```xml
duration=int
```
**Units:** days
**Min:** 0
**Max:** inf


Number of days for which the intervention is active.



<a name="elt-healthSystem"></a> Health system description
=========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem)

```xml
<healthSystem>
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <EventScheduler ... /> 
| |   <ImmediateOutcomes ... /> 
|   <CFR ... /> 
|   <pSequelaeInpatient ... /> 
</healthSystem>
```
*   [EventScheduler](#elt-EventScheduler)
*   [ImmediateOutcomes](#elt-ImmediateOutcomes)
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
    mode=("2" or "4")
  [ annualEIR=double ]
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

#### Entomology dataset
```xml
name=string
```
**Units:** string


Name of entomology data


#### Transmission simulation mode
```xml
mode=("2" or "4")
```
**Units:** Code


Transmission simulation mode -- enter dynamic mode (4) or forced mode
(2) at start of intervention period. Mode 3 (transient EIR from data
provided as intervention) is set when intervention data is applied, and
is no longer a valid value to specify here.


#### Override annual EIR
```xml
annualEIR=double
```
**Units:** Infectious bites per adult per year


If set, overrides the annual EIR by scaling it to this level.
If ommitted, EIR levels are as specified elsewhere.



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

#### Duration of sporogony (days)
```xml
eipDuration=int
```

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
Parameters of the transmission model.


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
| EXACTLY ONE OF:
| |   <EIR ... /> 
| |   <monthlyEIR ... /> 
|   <mosq ... /> 
| ( <nonHumanHosts ... /> )*
</anopheles>
```
*   [EIR](#elt-EIR)
*   [monthlyEIR](#elt-monthlyEIR)
*   [mosq](#elt-mosq)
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

#### Initial guess of proportion of mosquitoes infected (ρ_O)
```xml
propInfected=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1

Initial guess of the proportion of mosquitoes which are infected, o: O_v(t) = o*N_v(t). Only used as a starting value.

#### Initial guess of proportion of mosquitoes infectious (ρ_S)
```xml
propInfectious=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1

Initial guess of the proportion of mosquitoes which are infectious, s: S_v(t) = s*N_v(t). Used as a starting value and then fit.


<a name="elt-EIR"></a> Fourier approximation to pre-intervention EIR
====================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [EIR](#elt-EIR)

```xml
<EIR
    a0=double
    a1=double
    b1=double
    a2=double
    b2=double
    EIRRotateAngle=double
  />
```

#### Documentation (element)

Description of target entomological inoculation rate as a
Fourier series. This is used to estimate a suitible vector
emergence rate. The annual (target) EIR is thus the exponent
of the fourier series with these parameters, with period
scaled to 365 days.


### Attributes

#### a0 parameter of Fourier approximation to ln(EIR)
```xml
a0=double
```


a0 parameter of Fourier approximation to ln(EIR)


#### a1 parameter of Fourier approximation to ln(EIR)
```xml
a1=double
```


a1 parameter of Fourier approximation to ln(EIR)


#### b1 parameter of Fourier approximation to ln(EIR)
```xml
b1=double
```


b1 parameter of Fourier approximation to ln(EIR)


#### a2 parameter of Fourier approximation to ln(EIR)
```xml
a2=double
```


a2 parameter of Fourier approximation to ln(EIR)


#### b2 parameter of Fourier approximation to ln(EIR)
```xml
b2=double
```


b2 parameter of Fourier approximation to ln(EIR)


#### Rotation angle defining the origin of the Fourier approximation to ln (EIR)
```xml
EIRRotateAngle=double
```
**Units:** radians


Rotation angle defining the origin of the Fourier approximation to ln (EIR)



<a name="elt-monthlyEIR"></a> Monthly values for pre-intervention EIR
=====================================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [monthlyEIR](#elt-monthlyEIR)

```xml
<monthlyEIR
    annualEIR=double
  >
IN THIS ORDER:
| ( <item ... /> ){12,12}
</monthlyEIR>
```
*   [item](#elt-item)

#### Documentation (element)

Description of target entomological inoculation rate as monthly
values plus an annual override (monthly values are scaled to fit
the annual EIR described). This is used to estimate a suitible vector
emergence rate. The annual (target) EIR is derived from a Fourier
series fit to these monthly values (used as a smoothing factor).
List should contain twelve entries: January to December.


### Attributes

#### Annual EIR
```xml
annualEIR=double
```
**Units:** Infectious bites per adult per year
**Min:** 0

Scales the monthly values to give this annual innoculation rate.


<a name="elt-item"></a> Monthly pre-intervention EIR
====================================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [monthlyEIR](#elt-monthlyEIR) → [item](#elt-item)

```xml
<item>
    double
</item>
```

#### Documentation (element)

Inoculations per person per month



<a name="elt-mosq"></a> Vector Species
======================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq)

```xml
<mosq
    mosqRestDuration=int
    extrinsicIncubationPeriod=int
    mosqLaidEggsSameDayProportion=double
    mosqSeekingDuration=double
    mosqSurvivalFeedingCycleProbability=double
    mosqProbBiting=double
    mosqProbFindRestSite=double
    mosqProbResting=double
    mosqProbOvipositing=double
    mosqHumanBloodIndex=double
    minInfectedThreshold=double
  />
```

#### Documentation (element)
Vector species

### Attributes

#### Duration of the resting period of the vector (days)
```xml
mosqRestDuration=int
```

name:Duration of the resting period of the vector (days);

#### Extrinsic incubation period (days)
```xml
extrinsicIncubationPeriod=int
```

name:Extrinsic incubation period (days)

#### Proportion of mosquitoes host seeking on same day as ovipositing
```xml
mosqLaidEggsSameDayProportion=double
```

Proportion of mosquitoes host seeking on same day as ovipositing

#### Duration of the host-seeking period of the vector (days)
```xml
mosqSeekingDuration=double
```

Duration of the host-seeking period of the vector (days)

#### Probability that the mosquito survives the feeding cycle
```xml
mosqSurvivalFeedingCycleProbability=double
```

Probability that the mosquito survives the feeding cycle

#### Probability that the mosquito succesfully bites chosen host
```xml
mosqProbBiting=double
```

Probability that the mosquito succesfully bites chosen host

#### Probability that the mosquito escapes host and finds a resting place after biting
```xml
mosqProbFindRestSite=double
```

Probability that the mosquito escapes host and finds a resting place after biting

#### Probability of mosquito successfully resting after finding a resting site
```xml
mosqProbResting=double
```

Probability of mosquito successfully resting after finding a resting site

#### Probability of a mosquito successfully laying eggs given that it has rested
```xml
mosqProbOvipositing=double
```

Probability of a mosquito successfully laying eggs given that it has rested

#### Human blood index
```xml
mosqHumanBloodIndex=double
```

The proportion of resting mosquitoes which fed on human blood during the last feed.

#### Min infected threshold
```xml
minInfectedThreshold=double
```
**Min:** 0

If less than this many mosquitoes remain infected, transmission is interrupted.


<a name="elt-nonHumanHosts"></a> nonHumanHosts
==============================================
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [nonHumanHosts](#elt-nonHumanHosts)

```xml
<nonHumanHosts
    name=string
    mosqRelativeEntoAvailability=double
    mosqProbBiting=double
    mosqProbFindRestSite=double
    mosqProbResting=double
  />
```

#### Documentation (element)
Non human host parameters, per type of host (must match up with non-species-specific parameters).

### Attributes

#### Identifier for this category of non-human hosts
```xml
name=string
```

Identifier for this category of non-human hosts

#### Relative availability of nonhuman hosts of type i (to other nonhuman hosts)
```xml
mosqRelativeEntoAvailability=double
```

Relative availability of nonhuman hosts of type i (to other nonhuman hosts)

#### Probability of mosquito successfully biting host
```xml
mosqProbBiting=double
```

Probability of mosquito successfully biting host

#### Probability that the mosquito escapes host and finds a resting place after biting
```xml
mosqProbFindRestSite=double
```

Probability that the mosquito escapes host and finds a resting place after biting

#### Probability of mosquito successfully resting after finding a resting site
```xml
mosqProbResting=double
```

Probability of mosquito successfully resting after finding a resting site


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
**Units:** List of elements

Name of this species of non human hosts (must match up with those described per anopheles section) 

#### number
```xml
number=double
```


<a name="elt-pharmacology"></a> Pharmacokinetics and pharmacodynamics
=====================================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology)

```xml
<pharmacology>
IN THIS ORDER:
| ( <drug ... /> )+
</pharmacology>
```
*   [drug](#elt-drug)

#### Documentation (element)

Drug model parameters



<a name="elt-drug"></a> Library of drug parameters
==================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug)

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

#### Documentation (element)

Sequence of drug descriptions forming a library of drug parameters.


### Attributes

#### abbrev
```xml
abbrev=string
```


<a name="elt-PD"></a> PD
========================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PD](#elt-PD)

```xml
<PD>
IN THIS ORDER:
| ( <allele ... /> )+
</PD>
```
*   [allele](#elt-allele)


<a name="elt-allele"></a> PD parameters per allele
==================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele)

```xml
<allele
    name=string
  >
IN THIS ORDER:
|   <initial_frequency ... /> 
|   <max_killing_rate ... /> 
|   <IC50 ... /> 
|   <slope ... /> 
</allele>
```
*   [initial_frequency](#elt-initial_frequency)
*   [max_killing_rate](#elt-max_killing_rate)
*   [IC50](#elt-IC50)
*   [slope](#elt-slope)

#### Documentation (element)

PD parameters per allele, plus initial frequency of each allele.

Note: we assume a one-to-one correspondance of drugs to loci, hence each
drug has an independent set of alleles here.


### Attributes

#### name
```xml
name=string
```


<a name="elt-initial_frequency"></a> Relative frequency
=======================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [initial_frequency](#elt-initial_frequency)

```xml
<initial_frequency>
    double
</initial_frequency>
```

#### Documentation (element)

Frequency, relative to the total frequency of all alleles for this drug/locus.



<a name="elt-max_killing_rate"></a> Maximal parasite killing rate
=================================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [max_killing_rate](#elt-max_killing_rate)

```xml
<max_killing_rate>
    double
</max_killing_rate>
```

#### Documentation (element)

k1 — Maximal parasite killing rate.



<a name="elt-IC50"></a> IC50
============================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [IC50](#elt-IC50)

```xml
<IC50>
    double
</IC50>
```

#### Documentation (element)

Half maximal effect concentration.



<a name="elt-slope"></a> Slope of effect curve
==============================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [slope](#elt-slope)

```xml
<slope>
    double
</slope>
```

#### Documentation (element)

n — Slope of the concentration effect curve



<a name="elt-PK"></a> PK
========================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PK](#elt-PK)

```xml
<PK>
IN THIS ORDER:
|   <negligible_concentration ... /> 
|   <half_life ... /> 
|   <vol_dist ... /> 
</PK>
```
*   [negligible_concentration](#elt-negligible_concentration)
*   [half_life](#elt-half_life)
*   [vol_dist](#elt-vol_dist)


<a name="elt-negligible_concentration"></a> Drug concentration considered negligible
====================================================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PK](#elt-PK) → [negligible_concentration](#elt-negligible_concentration)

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
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PK](#elt-PK) → [half_life](#elt-half_life)

```xml
<half_life>
    double
</half_life>
```

#### Documentation (element)

Used to calculate elimination rate (which is: ln(2) / half_life).



<a name="elt-vol_dist"></a> Volume of Distribution
==================================================
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PK](#elt-PK) → [vol_dist](#elt-vol_dist)

```xml
<vol_dist>
    double
</vol_dist>
```

#### Documentation (element)

Volume of Distribution



<a name="elt-model"></a> Model options and parameters
=====================================================
→ [scenario](#elt-scenario) → [model](#elt-model)

```xml
<model>
IN ANY ORDER:
|   <ModelOptions ... /> 
|   <clinical ... /> 
|   <human ... /> 
|   <parameters ... /> 
</model>
```
*   [ModelOptions](#elt-ModelOptions)
*   [clinical](#elt-clinical)
*   [human](#elt-human)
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
include/util/ModelOptions.h and should also be in the wiki.



<a name="elt-clinical"></a> clinical
====================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical)

```xml
<clinical
    healthSystemMemory=int
  >
IN THIS ORDER:
| [ <NonMalariaFevers ... /> ]
</clinical>
```
*   [NonMalariaFevers](#elt-NonMalariaFevers-2)

#### Documentation (type)

Description of clinical parameters.

This is related to the health-system description, but contains data
which can't be changed as part of an intervention and is not restricted
to treatment.


### Attributes

#### Follow-up period during which recurrence is treated as a failure
```xml
healthSystemMemory=int
```
**Units:** Time steps
**Min:** 1
**Max:** 100


Follow-up period during which a recurrence is
considered to be a treatment failure



<a name="elt-NonMalariaFevers-2"></a> NonMalariaFevers
======================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2)

```xml
<NonMalariaFevers>
IN THIS ORDER:
|   <incidence ... /> 
|   <prNeedTreatmentNMF ... /> 
|   <prNeedTreatmentMF ... /> 
</NonMalariaFevers>
```
*   [incidence](#elt-incidence)
*   [prNeedTreatmentNMF](#elt-prNeedTreatmentNMF)
*   [prNeedTreatmentMF](#elt-prNeedTreatmentMF)

#### Documentation (type)

Description of non-malaria fever incidence. Non-malaria fevers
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
**Units:** none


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

Probability that a non-malaria fever needs treatment with
antibiotics (assuming fever is not induced by malaria, although
concurrent parasites may be present).


### Attributes

#### interpolation
```xml
interpolation=("none" or "linear")
```
**Units:** none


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
**Units:** none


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



<a name="elt-human"></a> human
==============================
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human)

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
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human) → [availabilityToMosquitoes](#elt-availabilityToMosquitoes)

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

By age group data on availability of humans to mosquitoes relative
to an adult.


### Attributes

#### interpolation
```xml
interpolation=("none" or "linear")
```
**Units:** none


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
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human) → [weight](#elt-weight)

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



<a name="elt-parameters"></a> Parameters of the model of epidemiology
=====================================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [parameters](#elt-parameters)

```xml
<parameters
    interval=int
    iseed=int
    latentp=int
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
latentp=int
```
**Units:** Time steps
**Min:** 0
**Max:** 20


pre-erythrocytic latent period, in time steps



<a name="elt-parameter"></a> parameter
======================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [parameters](#elt-parameters) → [parameter](#elt-parameter)

```xml
<parameter
    name=string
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

