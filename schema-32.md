Generated schema 32 documentation
=================================
This page is automatically generated from the following schema file: `scenario_32.xsd`.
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
    xmlns:om="http://openmalaria.org/schema/scenario_32"
    xsi:schemaLocation="http://openmalaria.org/schema/scenario_32 scenario_32.xsd"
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


Name of intervention


#### Work unit identifier
```xml
wuID=int
```
**Units:** Number
**Min:** 1
**Max:** 100000000


Work unit ID. Only used to validate checkpointing, to prevent checkpoint cheats.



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

#### Name of monitoring information
```xml
name=string
```


Name of monitoring data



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
Reported data is either from a point-time survey (immediate data) or is collected 
over the previous year(data from previous timesteps-per-year period).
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
| [ <human ... /> ]
</interventions>
```
*   [changeHS](#elt-changeHS)
*   [changeEIR](#elt-changeEIR)
*   [importedInfections](#elt-importedInfections)
*   [insertR_0Case](#elt-insertR_0Case)
*   [uninfectVectors](#elt-uninfectVectors)
*   [vectorPop](#elt-vectorPop)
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
    time=int
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <EventScheduler ... /> 
| |   <ImmediateOutcomes ... /> 
|   <CFR ... /> 
|   <pSequelaeInpatient ... /> 
</timedDeployment>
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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [decisions](#elt-decisions)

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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [decisions](#elt-decisions) → [decision](#elt-decision)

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

A decision describes rules for choosing between a set of values.

Lexically, it can contain symbols matching "[_\.a-zA-Z0-9]+", round brackets: (),
braces: {} and colons. Whitespace is ignored except to separate symbols.

Syntactically, it must match one TREE, where SYMBOL is a symbol described above.
(Here, "x|y" means x or y, "x+" means x occurs once or more, brackets show grouping.)
TREE := BRANCH_SET | OUTCOME
BRANCH_SET := BRANCH+
BRANCH := DECISION '(' VALUE ')' ( ':' OUTCOME | '{' TREE '}' )
OUTCOME, DECISION, VALUE := SYMBOL

For each BRANCH_SET each BRANCH must result in the same DECISION. The
DECISION must be one of the dependencies mentioned in "depends". This
may be:
* another decision, in which case the VALUE immediately following in
brackets must correspond to one of its output values. The BRANCH_SET immediately
containing this BRANCH must represent each output value of the same decision
exactly once, and no parent BRANCH_SET may be for the same DECISION.
* "p": this entry indicates a probabilistic decision. Where the value is a
probability, the sum of all values for the BRANCH_SET must be 1 and the decision
must be associated directly with OUTCOMEs (not sub-TREEs).
* "age": this entry indicates an age-test. The VALUE must have the form "a-b",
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
the current decision can be evaluated. May be empty. Each decision must be hard-coded or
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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments)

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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment)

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

A description of a base treatment schedule that includes modifiers to handle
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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule)

```xml
<schedule>
IN THIS ORDER:
| ( <medicate ... /> )*
</schedule>
```
*   [medicate](#elt-medicate)

#### Documentation (type)

The base (unmodified)schedule of drugs administered for this treatment.



<a name="elt-medicate"></a> medicate
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule) → [medicate](#elt-medicate)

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


Abbreviated name of drug compound


#### drug dose
```xml
mg=double
```
**Units:** mg

Quantity of drug compound

#### Time of administration
```xml
hour=double
```
**Units:** Hours
**Min:** 0


Number of hours past start of timestep this drug dose is administered
at (first dose should be at hour 0).


#### Duration of administration
```xml
duration=double
```
**Units:** Hours
**Min:** 0


If this attribute is given, use IV administration instead of orally.

Specifies the number of hours during which the dose is administered.



<a name="elt-modifier"></a> modifier
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier)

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

#### Decision
```xml
decision=string
```
**Units:** string


Specifies the decision that this modifier acts on.



<a name="elt-multiplyQty"></a> Active ingredient multipliers
============================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [multiplyQty](#elt-multiplyQty)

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
the "drugs" attribute. For example, with drugs="A,B" and content="0.5,1" the quantity of drug A is
halved while that of B is unchanged.


### Attributes

#### Value of decision
```xml
value=string
```


Specifies a value of the decision to act on.


#### List of drugs affected
```xml
effect=string
```


Comma-separated list of the effect the modifier has on each drug, in
the form DRUG1(EFFECT1),DRUG2(EFFECT2), etc.


#### Affects cost?
```xml
affectsCost=boolean
```
**Units:** None


Does this affect the cost? If false, the effective drug usage (w.r.t.
cost)is unaffected by this modifier; if true it is. Defaults to true
(if omitted).

Is meaningless for delays.



<a name="elt-delay"></a> Active ingredient delays
=================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [delay](#elt-delay)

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

#### Value of decision
```xml
value=string
```


Specifies a value of the decision to act on.


#### List of drugs affected
```xml
effect=string
```


Comma-separated list of the effect the modifier has on each drug, in
the form DRUG1(EFFECT1),DRUG2(EFFECT2), etc.


#### Affects cost?
```xml
affectsCost=boolean
```
**Units:** None


Does this affect the cost? If false, the effective drug usage (w.r.t.
cost)is unaffected by this modifier; if true it is. Defaults to true
(if omitted).

Is meaningless for delays.



<a name="elt-selectTimeRange"></a> Active ingredient time-ranges
================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [selectTimeRange](#elt-selectTimeRange)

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

#### Value of decision
```xml
value=string
```


Specifies a value of the decision to act on.


#### List of drugs affected
```xml
effect=string
```


Comma-separated list of the effect the modifier has on each drug, in
the form DRUG1(EFFECT1),DRUG2(EFFECT2), etc.


#### Affects cost?
```xml
affectsCost=boolean
```
**Units:** None


Does this affect the cost? If false, the effective drug usage (w.r.t.
cost)is unaffected by this modifier; if true it is. Defaults to true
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
    name=string
  [ useDiagnosticUC=boolean ] DEFAULT VALUE false
  >
IN THIS ORDER:
|   <drugRegimen ... /> 
|   <initialACR ... /> 
|   <compliance ... /> 
|   <nonCompliersEffective ... /> 
|   <treatmentActions ... /> 
|   <pSeekOfficialCareUncomplicated1 ... /> 
|   <pSelfTreatUncomplicated ... /> 
|   <pSeekOfficialCareUncomplicated2 ... /> 
|   <pSeekOfficialCareSevere ... /> 
| [ <primaquine ... /> ]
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
*   [primaquine](#elt-primaquine)

#### Documentation (type)

Description of "immediate outcomes" health system:
Tediosi et al case management model (Case management as
described in AJTMH 75 (suppl 2) pp90-103).


### Attributes

#### Case Management model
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


<a name="elt-ACT"></a> Artemisinine combination therapy
=======================================================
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
*   [deploy](#elt-deploy)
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



<a name="elt-deploy"></a> deploy
================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [positive](#elt-positive) → [deploy](#elt-deploy)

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


Maximum age of eligible humans (defaults to no limit)


#### Minimum age of eligible humans
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Default value:** 0


Minimum age of eligible humans (defaults to 0)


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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [positive](#elt-positive) → [deploy](#elt-deploy) → [component](#elt-component)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [CQ](#elt-CQ-2) → [clearInfections](#elt-clearInfections)

```xml
<clearInfections
    timesteps=int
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
timesteps=int
```
**Units:** Timesteps
**Min:** -1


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
*   [deploy](#elt-deploy)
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
*   [deploy](#elt-deploy)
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
*   [deploy](#elt-deploy)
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
*   [deploy](#elt-deploy)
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
*   [deploy](#elt-deploy)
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

Probability that a patient with uncomplicated
disease will self-treat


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


<a name="elt-primaquine"></a> primaquine
========================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [primaquine](#elt-primaquine)

```xml
<primaquine>
IN ANY ORDER:
|   <pHumanCannotReceive ... /> 
|   <pUseUncomplicated ... /> 
|   <effectivenessOnUse ... /> 
</primaquine>
```
*   [pHumanCannotReceive](#elt-pHumanCannotReceive)
*   [pUseUncomplicated](#elt-pUseUncomplicated)
*   [effectivenessOnUse](#elt-effectivenessOnUse)


<a name="elt-pHumanCannotReceive"></a> pHumanCannotReceive
==========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [primaquine](#elt-primaquine) → [pHumanCannotReceive](#elt-pHumanCannotReceive)

```xml
<pHumanCannotReceive
    value=double
  />
```

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-pUseUncomplicated"></a> pUseUncomplicated
======================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [primaquine](#elt-primaquine) → [pUseUncomplicated](#elt-pUseUncomplicated)

```xml
<pUseUncomplicated
    value=double
  />
```

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


<a name="elt-effectivenessOnUse"></a> effectivenessOnUse
========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [primaquine](#elt-primaquine) → [effectivenessOnUse](#elt-effectivenessOnUse)

```xml
<effectivenessOnUse
    value=double
  />
```

### Attributes

#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.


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
    time=int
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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections) → [timed](#elt-timed) → [rate](#elt-rate)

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



<a name="elt-timed-2"></a> Vector population intervention deployment
====================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [timed](#elt-timed-2)

```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*   [deploy](#elt-deploy-2)

#### Documentation (element)

List of timed vector population intervention deployment



<a name="elt-deploy-2"></a> deploy
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [timed](#elt-timed-2) → [deploy](#elt-deploy-2)

```xml
<deploy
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
| |   <MDA ... /> 
| |   <MDA1D ... /> 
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
*   [MDA](#elt-MDA)
*   [MDA1D](#elt-MDA1D)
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
<screen>
IN THIS ORDER:
|   <diagnostic ... /> 
|   <positive ... /> 
|   <negative ... /> 
</screen>
```
*   [diagnostic](#elt-diagnostic)
*   [positive](#elt-positive)
*   [negative](#elt-negative)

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



<a name="elt-diagnostic"></a> Diagnostic
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [diagnostic](#elt-diagnostic)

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

Description of the diagnostic test used by the screening.



<a name="elt-deterministic"></a> Deterministic detection
========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [diagnostic](#elt-diagnostic) → [deterministic](#elt-deterministic)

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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [diagnostic](#elt-diagnostic) → [stochastic](#elt-stochastic)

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



<a name="elt-positive"></a> positive
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [positive](#elt-positive)

```xml
<positive>
IN THIS ORDER:
| ( <deploy ... /> )*
</positive>
```
*   [deploy](#elt-deploy)

#### Documentation (type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.



<a name="elt-negative"></a> negative
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [negative](#elt-negative)

```xml
<negative>
IN THIS ORDER:
| ( <deploy ... /> )*
</negative>
```
*   [deploy](#elt-deploy)

#### Documentation (type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.



<a name="elt-MDA"></a> MDA
==========================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA](#elt-MDA)

```xml
<MDA>
IN THIS ORDER:
|   <effects ... /> 
</MDA>
```
*   [effects](#elt-effects)

#### Documentation (type)

Description of treatment deployed as an intervention (treatment is
usually a simple model of a drug's action, thus when deployed on mass
or via screening this becomes part of a mass drug administration (MDA)
or mass screen-and-treat (MSAT) intervention. For historical reasons
this is called "MDA" in the XML, not "treatment".

For the 1-day timestep models, a more detailed model of drug action and
more flexible model of deployment decisions are available; see MDA1D.

The model of action of this intervention is to select one option from a
list of treatment options (randomly when multiple are available) then
carry out the treatment option's actions (which may be to do nothing).



<a name="elt-effects"></a> Treatment options
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA](#elt-MDA) → [effects](#elt-effects)

```xml
<effects>
IN THIS ORDER:
| ( <option ... /> )+
</effects>
```
*   [option](#elt-option-2)

#### Documentation (element)

A list of treatment options. When treatment is to be given,
one option will be selected randomly (according to the
"pSelection" probability of selection parameters given), and
the actions of that option enacted.

Multiple options are intended to allow simulation of drug
failure and varying patient adherence. An option may do
nothing.



<a name="elt-option-2"></a> option
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA](#elt-MDA) → [effects](#elt-effects) → [option](#elt-option-2)

```xml
<option
    pSelection=double
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</option>
```
*   [deploy](#elt-deploy)
*   [clearInfections](#elt-clearInfections)

#### Documentation (base type)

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

#### Probability of selection
```xml
pSelection=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1


The probability of selection of this treatment
option. The sum of probabilities of all options
in the list should be 1.



<a name="elt-MDA1D"></a> Mass drug administration (with decision tree and drug PK/PD model)
===========================================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D)

```xml
<MDA1D>
IN THIS ORDER:
|   <decisions ... /> 
|   <treatments ... /> 
</MDA1D>
```
*   [decisions](#elt-decisions)
*   [treatments](#elt-treatments)

#### Documentation (element)

Description of a MDA/MSAT intervention (Mass Screen and Treat is
just Mass Drug Administration with a diagnostic).

This MDA/MSAT model piggy-backs the 1-day timestep case management
and drug models, and thus is only available when using a 1-day
timestep.

Description of treatment type used by mass treatment option of
one-day case management model. Can be used to describe
one-size-fits-all mass drug dosing, age-based mass drug dosing and
screen-and-treat. Number of treatments given can be reported by
the nMDAs option.


#### Documentation (type)

A set of decisions and a set of treatments.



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
    L=double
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
|   <usage ... /> 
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
    L=double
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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [attritionOfNets](#elt-attritionOfNets)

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
|   <initialInsecticide ... /> 
|   <insecticideDecay ... /> 
| ( <anophelesParams ... /> )+
</IRS>
```
*   [initialInsecticide](#elt-initialInsecticide-2)
*   [insecticideDecay](#elt-insecticideDecay-2)
*   [anophelesParams](#elt-anophelesParams-2)

#### Documentation (element)

Description of indoor residual spraying interventions.


#### Documentation (type)

Description of effect for the more complex and probably more realistic
Briet model: IRS has three effects, whos strength is calculated as a
function of surviving insecticide content.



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
    L=double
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
|   <decay ... /> 
| ( <anophelesParams ... /> )+
</GVI>
```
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



<a name="elt-decay-5"></a> Decay
================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [decay](#elt-decay-5)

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



<a name="elt-deployment"></a> Deployment
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment)

```xml
<deployment
  [ name=string ]
  >
IN THIS ORDER:
| ( <component ... /> )+
| ( <continuous ... /> )*
| ( <timed ... /> )*
</deployment>
```
*   [component](#elt-component-3)
*   [continuous](#elt-continuous-2)
*   [timed](#elt-timed-3)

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
*   [deploy](#elt-deploy-3)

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


<a name="elt-deploy-3"></a> deploy
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2) → [deploy](#elt-deploy-3)

```xml
<deploy
    targetAgeYrs=double
  [ begin=int ] DEFAULT VALUE 0
  [ end=int ] DEFAULT VALUE 2147483647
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


Target age of intervention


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



<a name="elt-timed-3"></a> Mass (timed) deployment
==================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3)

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
*   [deploy](#elt-deploy-4)

#### Documentation (element)

List of timed deployments of the intervention (that is, of
deployment campaigns).

Cumulative deployment mode can be specified for all deployments in a timed list.
To allow multiple cumulative deployment descriptions, the entire timed list
may be repeated.



<a name="elt-restrictToSubPop-2"></a> restrictToSubPop
======================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3) → [restrictToSubPop](#elt-restrictToSubPop-2)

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
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3) → [cumulativeCoverage](#elt-cumulativeCoverage)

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



<a name="elt-deploy-4"></a> deploy
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3) → [deploy](#elt-deploy-4)

```xml
<deploy
    time=int
  [ maxAge=double ]
  [ minAge=double ] DEFAULT VALUE 0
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


Maximum age of eligible individuals (defaults to no limit)


#### Minimum age of eligible individuals
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Default value:** 0


Minimum age of eligible individuals (defaults to 0)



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

Description of clinical parameters that are related to the health-system description, but which contain data
that cannot be changed as part of an intervention and that are not restricted to treatment.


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
|   <numberHypnozoites ... /> 
|   <hypnozoiteReleaseDelayDays ... /> 
|   <bloodStageProtectionLatency ... /> 
|   <bloodStageLengthDays ... /> 
|   <pEventPrimary ... /> 
|   <pEventSecondary ... /> 
|   <pEventIsSevere ... /> 
</vivax>
```
*   [probBloodStageInfectiousToMosq](#elt-probBloodStageInfectiousToMosq)
*   [numberHypnozoites](#elt-numberHypnozoites)
*   [hypnozoiteReleaseDelayDays](#elt-hypnozoiteReleaseDelayDays)
*   [bloodStageProtectionLatency](#elt-bloodStageProtectionLatency)
*   [bloodStageLengthDays](#elt-bloodStageLengthDays)
*   [pEventPrimary](#elt-pEventPrimary)
*   [pEventSecondary](#elt-pEventSecondary)
*   [pEventIsSevere](#elt-pEventIsSevere)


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


<a name="elt-numberHypnozoites"></a> numberHypnozoites
======================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [numberHypnozoites](#elt-numberHypnozoites)

```xml
<numberHypnozoites
    max=int
    base=double
  />
```

### Attributes

#### max
```xml
max=int
```

#### base
```xml
base=double
```


<a name="elt-hypnozoiteReleaseDelayDays"></a> hypnozoiteReleaseDelayDays
========================================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [hypnozoiteReleaseDelayDays](#elt-hypnozoiteReleaseDelayDays)

```xml
<hypnozoiteReleaseDelayDays
    min=double
    mu=double
    sigma=double
  />
```

### Attributes

#### min
```xml
min=double
```

#### mu
```xml
mu=double
```

#### sigma
```xml
sigma=double
```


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


<a name="elt-pEventPrimary"></a> pEventPrimary
==============================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [pEventPrimary](#elt-pEventPrimary)

```xml
<pEventPrimary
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


<a name="elt-pEventSecondary"></a> pEventSecondary
==================================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [pEventSecondary](#elt-pEventSecondary)

```xml
<pEventSecondary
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
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [pEventIsSevere](#elt-pEventIsSevere)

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

