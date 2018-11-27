# Generated schema 32 documentation (interventions)
This page is automatically generated from the following schema file: `scenario_32.xsd`.
I recommend against editing it because edits will likely be lost later.

Key:
```
  abc           required (one)
[ def ]         optional (zero or one)
( ghi )*        any number (zero or more)
( jkl )+        at least one
( mno ){2,inf}  two or more occurrences
```
# <a name="elt-interventions"></a> Preventative interventions
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions)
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
*  [changeHS](#elt-changeHS)
*  [changeEIR](#elt-changeEIR)
*  [importedInfections](#elt-importedInfections)
*  [insertR_0Case](#elt-insertR_0Case)
*  [uninfectVectors](#elt-uninfectVectors)
*  [vectorPop](#elt-vectorPop)
*  [human](schema-32-human#elt-human)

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
# <a name="elt-changeHS"></a> Change health system
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [changeHS](#elt-changeHS)
```xml
<changeHS
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</changeHS>
```
*  [timedDeployment](#elt-timedDeployment)

#### Documentation (element)

Changes to the health system

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-timedDeployment"></a> timedDeployment
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [changeHS](#elt-changeHS) → [timedDeployment](#elt-timedDeployment)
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
*  [EventScheduler](schema-32#elt-EventScheduler)
*  [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes)
*  [CFR](schema-32#elt-CFR-2)
*  [pSequelaeInpatient](schema-32#elt-pSequelaeInpatient)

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
# <a name="elt-uncomplicated"></a> uncomplicated
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [uncomplicated](#elt-uncomplicated)
```xml
<uncomplicated>
IN THIS ORDER:
|   <decisions ... /> 
|   <treatments ... /> 
</uncomplicated>
```
*  [decisions](schema-32-human#elt-decisions)
*  [treatments](schema-32-human#elt-treatments)

#### Documentation (type)

A set of decisions and a set of treatments.

# <a name="elt-decision"></a> decision
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](schema-32-human#elt-human) → [component](schema-32-human#elt-component-2) → [MDA1D](schema-32-human#elt-MDA1D) → [decisions](schema-32-human#elt-decisions) → [decision](#elt-decision)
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
# <a name="elt-treatment"></a> treatment
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](schema-32-human#elt-human) → [component](schema-32-human#elt-component-2) → [MDA1D](schema-32-human#elt-MDA1D) → [treatments](schema-32-human#elt-treatments) → [treatment](#elt-treatment)
```xml
<treatment
    name=string
  >
IN THIS ORDER:
|   <schedule ... /> 
| ( <modifier ... /> )*
</treatment>
```
*  [schedule](#elt-schedule)
*  [modifier](#elt-modifier)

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
# <a name="elt-schedule"></a> schedule
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](schema-32-human#elt-human) → [component](schema-32-human#elt-component-2) → [MDA1D](schema-32-human#elt-MDA1D) → [treatments](schema-32-human#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule)
```xml
<schedule>
IN THIS ORDER:
| ( <medicate ... /> )*
</schedule>
```
*  [medicate](#elt-medicate)

#### Documentation (type)

The base (unmodified)schedule of drugs administered for this treatment.

# <a name="elt-medicate"></a> medicate
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](schema-32-human#elt-human) → [component](schema-32-human#elt-component-2) → [MDA1D](schema-32-human#elt-MDA1D) → [treatments](schema-32-human#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule) → [medicate](#elt-medicate)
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
# <a name="elt-modifier"></a> modifier
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](schema-32-human#elt-human) → [component](schema-32-human#elt-component-2) → [MDA1D](schema-32-human#elt-MDA1D) → [treatments](schema-32-human#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier)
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
*  [multiplyQty](#elt-multiplyQty)
*  [delay](#elt-delay)
*  [selectTimeRange](#elt-selectTimeRange)

#### Documentation (type)
**Units:** Choice of elements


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
# <a name="elt-multiplyQty"></a> Active ingredient multipliers
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](schema-32-human#elt-human) → [component](schema-32-human#elt-component-2) → [MDA1D](schema-32-human#elt-MDA1D) → [treatments](schema-32-human#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [multiplyQty](#elt-multiplyQty)
```xml
<multiplyQty
    value=string
    effect=string
  [ affectsCost=boolean ]
  />
```
#### Documentation (element)
**Units:** Comma-separated list of values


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
# <a name="elt-delay"></a> Active ingredient delays
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](schema-32-human#elt-human) → [component](schema-32-human#elt-component-2) → [MDA1D](schema-32-human#elt-MDA1D) → [treatments](schema-32-human#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [delay](#elt-delay)
```xml
<delay
    value=string
    effect=string
  [ affectsCost=boolean ]
  />
```
#### Documentation (element)
**Units:** Comma-separated list of values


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
# <a name="elt-selectTimeRange"></a> Active ingredient time-ranges
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](schema-32-human#elt-human) → [component](schema-32-human#elt-component-2) → [MDA1D](schema-32-human#elt-MDA1D) → [treatments](schema-32-human#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [selectTimeRange](#elt-selectTimeRange)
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
# <a name="elt-complicated"></a> complicated
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [complicated](#elt-complicated)
```xml
<complicated>
IN THIS ORDER:
|   <decisions ... /> 
|   <treatments ... /> 
</complicated>
```
*  [decisions](schema-32-human#elt-decisions)
*  [treatments](schema-32-human#elt-treatments)

#### Documentation (type)

A set of decisions and a set of treatments.

# <a name="elt-ClinicalOutcomes"></a> ClinicalOutcomes
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes)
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
*  [maxUCSeekingMemory](#elt-maxUCSeekingMemory)
*  [uncomplicatedCaseDuration](#elt-uncomplicatedCaseDuration)
*  [complicatedCaseDuration](#elt-complicatedCaseDuration)
*  [complicatedRiskDuration](#elt-complicatedRiskDuration)
*  [dailyPrImmUCTS](#elt-dailyPrImmUCTS)

#### Documentation (type)

Description of base parameters of the clinical model.

# <a name="elt-maxUCSeekingMemory"></a> Max UC treatment-seeking memory
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [maxUCSeekingMemory](#elt-maxUCSeekingMemory)
```xml
<maxUCSeekingMemory>
    int
</maxUCSeekingMemory>
```
#### Documentation (element)
**Units:** Days
**Min:** 0
**Max:** unbounded


Maximum number of timesteps (including first day of case) that an individual with an uncomplicated case of
malaria will remember he/she was sick before resetting. 

# <a name="elt-uncomplicatedCaseDuration"></a> Uncomplicated case duration
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [uncomplicatedCaseDuration](#elt-uncomplicatedCaseDuration)
```xml
<uncomplicatedCaseDuration>
    int
</uncomplicatedCaseDuration>
```
#### Documentation (element)
**Units:** Days
**Min:** 1
**Max:** unbounded


Fixed length of an uncomplicated case of malarial or non-malarial
sickness (from treatment seeking until return to life-as-usual).
Usually 3.

# <a name="elt-complicatedCaseDuration"></a> Complicated case duration
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [complicatedCaseDuration](#elt-complicatedCaseDuration)
```xml
<complicatedCaseDuration>
    int
</complicatedCaseDuration>
```
#### Documentation (element)
**Units:** Days
**Min:** 1
**Max:** unbounded


Fixed length of a complicated or severe case of malaria
(from treatment seeking until return to life-as-usual).

# <a name="elt-complicatedRiskDuration"></a> Complicated risk duration
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [complicatedRiskDuration](#elt-complicatedRiskDuration)
```xml
<complicatedRiskDuration>
    int
</complicatedRiskDuration>
```
#### Documentation (element)
**Units:** Days
**Min:** 1
**Max:** unbounded


Number of days for which humans are at risk of death during a severe
or complicated case of malaria. Cannot be greater than the duration
of a complicated case or less than 1 day.

# <a name="elt-dailyPrImmUCTS"></a> Daily probability of immediate treatment seeking for uncomplicated cases
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [dailyPrImmUCTS](#elt-dailyPrImmUCTS)
```xml
<dailyPrImmUCTS>
    double
</dailyPrImmUCTS>
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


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

# <a name="elt-NonMalariaFevers"></a> NonMalariaFevers
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers)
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
*  [prTreatment](#elt-prTreatment)
*  [effectNegativeTest](#elt-effectNegativeTest)
*  [effectPositiveTest](#elt-effectPositiveTest)
*  [effectNeed](#elt-effectNeed)
*  [effectInformal](#elt-effectInformal)
*  [CFR](#elt-CFR)
*  [TreatmentEfficacy](#elt-TreatmentEfficacy)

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

# <a name="elt-prTreatment"></a> P(treatment|no diagnostic)
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [prTreatment](#elt-prTreatment)
```xml
<prTreatment>
    double
</prTreatment>
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability of a non-malaria fever being treated with an antibiotic
given that no malaria diagnostic was used but independent of need.
Symbol: P₀.

# <a name="elt-effectNegativeTest"></a> Effect of a negative test
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectNegativeTest](#elt-effectNegativeTest)
```xml
<effectNegativeTest>
    double
</effectNegativeTest>
```
#### Documentation (element)

The effect of a negative malaria diagnostic on the odds ratio of
receiving antibiotics. Symbol: exp(β₁).

# <a name="elt-effectPositiveTest"></a> Effect of a positive test
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectPositiveTest](#elt-effectPositiveTest)
```xml
<effectPositiveTest>
    double
</effectPositiveTest>
```
#### Documentation (element)

The effect of a positive malaria diagnostic on the odds ratio of
receiving antibiotics. Symbol: exp(β₂).

# <a name="elt-effectNeed"></a> Effect of need
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectNeed](#elt-effectNeed)
```xml
<effectNeed>
    double
</effectNeed>
```
#### Documentation (element)

The effect of needing antibiotic treatment on the odds ratio of
receiving antibiotics. Symbol: exp(β₃).

# <a name="elt-effectInformal"></a> Effect of informal provider
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectInformal](#elt-effectInformal)
```xml
<effectInformal>
    double
</effectInformal>
```
#### Documentation (element)

The effect of seeking treatment from an informal provider (i.e.
a provider untrained in NMF diagnosis) on the odds ratio of
receiving antibiotics. Symbol: exp(β₄)

# <a name="elt-CFR"></a> Case fatality rate
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [CFR](#elt-CFR)
```xml
<CFR
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</CFR>
```
*  [group](#elt-group-3)

#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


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
# <a name="elt-group-3"></a> age group
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [CFR](schema-32#elt-CFR-2) → [group](#elt-group-3)
```xml
<group
    value=double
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
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
#### Lower bound
```xml
lowerbound=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Lower bound of age group
# <a name="elt-TreatmentEfficacy"></a> Treatment efficacy
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [EventScheduler](schema-32#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [TreatmentEfficacy](#elt-TreatmentEfficacy)
```xml
<TreatmentEfficacy>
    double
</TreatmentEfficacy>
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that treatment would prevent a death (i.e. CFR is
multiplied by one minus this when treatment occurs).

# <a name="elt-drugRegimen"></a> Description of drug regimen
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [drugRegimen](#elt-drugRegimen)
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
# <a name="elt-initialACR"></a> Initial cure rate
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR)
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
*  [CQ](#elt-CQ)
*  [SP](#elt-SP)
*  [AQ](#elt-AQ)
*  [SPAQ](#elt-SPAQ)
*  [ACT](#elt-ACT)
*  [QN](#elt-QN)
*  [selfTreatment](#elt-selfTreatment)

#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Initial cure rate

# <a name="elt-CQ"></a> Chloroquine
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [CQ](#elt-CQ)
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
# <a name="elt-SP"></a> Sulphadoxine-pyrimethamine
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SP](#elt-SP)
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
# <a name="elt-AQ"></a> Amodiaquine
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [AQ](#elt-AQ)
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
# <a name="elt-SPAQ"></a> Sulphadoxine-pyrimethamine/Amodiaquine
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SPAQ](#elt-SPAQ)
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
# <a name="elt-ACT"></a> Artemisinine combination therapy
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [ACT](#elt-ACT)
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
# <a name="elt-QN"></a> QN
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [QN](#elt-QN)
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
# <a name="elt-selfTreatment"></a> selfTreatment
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [selfTreatment](#elt-selfTreatment)
```xml
<selfTreatment
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0
**Max:** 1name:P(self-treat)


Probability of self-treatment

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-compliance"></a> Adherence to treatment
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [compliance](#elt-compliance)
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
*  [CQ](#elt-CQ)
*  [SP](#elt-SP)
*  [AQ](#elt-AQ)
*  [SPAQ](#elt-SPAQ)
*  [ACT](#elt-ACT)
*  [QN](#elt-QN)
*  [selfTreatment](#elt-selfTreatment)

#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Adherence to treatment

# <a name="elt-nonCompliersEffective"></a> Effectiveness of treatment in non-adherent patients
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [nonCompliersEffective](#elt-nonCompliersEffective)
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
*  [CQ](#elt-CQ)
*  [SP](#elt-SP)
*  [AQ](#elt-AQ)
*  [SPAQ](#elt-SPAQ)
*  [ACT](#elt-ACT)
*  [QN](#elt-QN)
*  [selfTreatment](#elt-selfTreatment)

#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Effectiveness of treatment for non-compliant patients

# <a name="elt-treatmentActions"></a> treatmentActions
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions)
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
*  [CQ](#elt-CQ-2)
*  [SP](#elt-SP-2)
*  [AQ](#elt-AQ-2)
*  [SPAQ](#elt-SPAQ-2)
*  [ACT](#elt-ACT-2)
*  [QN](#elt-QN-2)

# <a name="elt-CQ-2"></a> CQ
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [CQ](#elt-CQ-2)
```xml
<CQ
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</CQ>
```
*  [deploy](schema-32-human#elt-deploy)
*  [clearInfections](#elt-clearInfections)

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
# <a name="elt-component"></a> component
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](schema-32-human#elt-human) → [component](schema-32-human#elt-component-2) → [screen](schema-32-human#elt-screen) → [positive](schema-32-human#elt-positive) → [deploy](schema-32-human#elt-deploy) → [component](#elt-component)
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
# <a name="elt-clearInfections"></a> Prophylactic treatment
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [CQ](#elt-CQ-2) → [clearInfections](#elt-clearInfections)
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
# <a name="elt-SP-2"></a> SP
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [SP](#elt-SP-2)
```xml
<SP
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</SP>
```
*  [deploy](schema-32-human#elt-deploy)
*  [clearInfections](#elt-clearInfections)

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
# <a name="elt-AQ-2"></a> AQ
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [AQ](#elt-AQ-2)
```xml
<AQ
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</AQ>
```
*  [deploy](schema-32-human#elt-deploy)
*  [clearInfections](#elt-clearInfections)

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
# <a name="elt-SPAQ-2"></a> SPAQ
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [SPAQ](#elt-SPAQ-2)
```xml
<SPAQ
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</SPAQ>
```
*  [deploy](schema-32-human#elt-deploy)
*  [clearInfections](#elt-clearInfections)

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
# <a name="elt-ACT-2"></a> ACT
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [ACT](#elt-ACT-2)
```xml
<ACT
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</ACT>
```
*  [deploy](schema-32-human#elt-deploy)
*  [clearInfections](#elt-clearInfections)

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
# <a name="elt-QN-2"></a> QN
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [QN](#elt-QN-2)
```xml
<QN
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</QN>
```
*  [deploy](schema-32-human#elt-deploy)
*  [clearInfections](#elt-clearInfections)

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
# <a name="elt-pSeekOfficialCareUncomplicated1"></a> Probability that a patient with uncomplicated disease seeks official care immediately.
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1)
```xml
<pSeekOfficialCareUncomplicated1
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with newly incident
uncomplicated disease seeks official care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSelfTreatUncomplicated"></a> Probability that a patient with uncomplicated disease will self-treat.
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)
```xml
<pSelfTreatUncomplicated
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with uncomplicated
disease will self-treat

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSeekOfficialCareUncomplicated2"></a> Probability that a recurring patient seeks official care
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2)
```xml
<pSeekOfficialCareUncomplicated2
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with recurrence of
uncomplicated disease seeks official care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSeekOfficialCareSevere"></a> Probability that a patient with severe disease obtains appropriate care
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)
```xml
<pSeekOfficialCareSevere
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with severe disease
obtains appropriate care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-primaquine"></a> primaquine
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [primaquine](#elt-primaquine)
```xml
<primaquine>
IN ANY ORDER:
|   <pHumanCannotReceive ... /> 
|   <pUseUncomplicated ... /> 
|   <effectivenessOnUse ... /> 
</primaquine>
```
*  [pHumanCannotReceive](#elt-pHumanCannotReceive)
*  [pUseUncomplicated](#elt-pUseUncomplicated)
*  [effectivenessOnUse](#elt-effectivenessOnUse)

# <a name="elt-pHumanCannotReceive"></a> pHumanCannotReceive
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [primaquine](#elt-primaquine) → [pHumanCannotReceive](#elt-pHumanCannotReceive)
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
# <a name="elt-pUseUncomplicated"></a> pUseUncomplicated
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [primaquine](#elt-primaquine) → [pUseUncomplicated](#elt-pUseUncomplicated)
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
# <a name="elt-effectivenessOnUse"></a> effectivenessOnUse
→ [scenario](schema-32#elt-scenario) → [healthSystem](schema-32#elt-healthSystem) → [ImmediateOutcomes](schema-32#elt-ImmediateOutcomes) → [primaquine](#elt-primaquine) → [effectivenessOnUse](#elt-effectivenessOnUse)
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
# <a name="elt-changeEIR"></a> Change transmission levels
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [changeEIR](#elt-changeEIR)
```xml
<changeEIR
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</changeEIR>
```
*  [timedDeployment](#elt-timedDeployment-2)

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
# <a name="elt-timedDeployment-2"></a> timedDeployment
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [changeEIR](#elt-changeEIR) → [timedDeployment](#elt-timedDeployment-2)
```xml
<timedDeployment
    eipDuration=int
    time=int
  >
IN THIS ORDER:
| ( <EIRDaily ... /> )+
</timedDeployment>
```
*  [EIRDaily](schema-32#elt-EIRDaily)

#### Documentation (type)

Replacement transmission levels. Disables feedback of
human infectiousness to mosquitoes on further mosquito
to human transmission. Must last until end of simulation.

### Attributes
#### Duration of sporogony
```xml
eipDuration=int
```
**Units:** Days


The duration of sporogony in days
#### Time
```xml
time=int
```
**Units:** time-steps
**Min:** 0


Time-step at which this replacement occurs, starting
from 0, the first intervention-period time-step.
# <a name="elt-importedInfections"></a> Imported infections
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections)
```xml
<importedInfections
  [ name=string ]
  >
IN THIS ORDER:
|   <timed ... /> 
</importedInfections>
```
*  [timed](#elt-timed)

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
# <a name="elt-timed"></a> Rate of importation
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections) → [timed](#elt-timed)
```xml
<timed
  [ period=int ] DEFAULT VALUE 0
  >
IN THIS ORDER:
| ( <rate ... /> )+
</timed>
```
*  [rate](#elt-rate)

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
# <a name="elt-rate"></a> rate
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections) → [timed](#elt-timed) → [rate](#elt-rate)
```xml
<rate
    value=double
    time=int
  />
```
#### Documentation (type)
**Units:** Imported cases per thousand people per year

A time-rate pair.
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
#### Time
```xml
time=int
```
**Units:** time-steps
**Min:** 0

# <a name="elt-insertR_0Case"></a> Insert R_0 case
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [insertR_0Case](#elt-insertR_0Case)
```xml
<insertR_0Case
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</insertR_0Case>
```
*  [timedDeployment](#elt-timedDeployment-3)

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
# <a name="elt-timedDeployment-3"></a> timedDeployment
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [insertR_0Case](#elt-insertR_0Case) → [timedDeployment](#elt-timedDeployment-3)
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
# <a name="elt-uninfectVectors"></a> Uninfect vectors
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [uninfectVectors](#elt-uninfectVectors)
```xml
<uninfectVectors
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</uninfectVectors>
```
*  [timedDeployment](#elt-timedDeployment-4)

#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-timedDeployment-4"></a> timedDeployment
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [uninfectVectors](#elt-uninfectVectors) → [timedDeployment](#elt-timedDeployment-4)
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
# <a name="elt-vectorPop"></a> Vector population intervention
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop)
```xml
<vectorPop>
IN THIS ORDER:
| ( <intervention ... /> )+
</vectorPop>
```
*  [intervention](#elt-intervention)

#### Documentation (element)
**Units:** List of elements

A list of parameterisations of generic vector host-inspecific interventions.
# <a name="elt-intervention"></a> intervention
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention)
```xml
<intervention
    name=string
  >
IN THIS ORDER:
|   <description ... /> 
| [ <timed ... /> ]
</intervention>
```
*  [description](#elt-description)
*  [timed](#elt-timed-2)

#### Documentation (type)
**Units:** List of elements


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
# <a name="elt-description"></a> description
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description)
```xml
<description>
IN THIS ORDER:
| ( <anopheles ... /> )+
</description>
```
*  [anopheles](#elt-anopheles)

# <a name="elt-anopheles"></a> anopheles
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles)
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
*  [seekingDeathRateIncrease](#elt-seekingDeathRateIncrease)
*  [probDeathOvipositing](#elt-probDeathOvipositing)
*  [emergenceReduction](#elt-emergenceReduction)

#### Documentation (type)
**Units:** dimensionless
**Min:** 0
**Max:** 1


Descriptions of the effects of vector interventions with per-species effects.

### Attributes
#### Species/subspecies/variant name
```xml
mosquito=string
```

Name of the species/subspecies/variant.
# <a name="elt-seekingDeathRateIncrease"></a> Proportional increase in deaths while host searching
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [seekingDeathRateIncrease](#elt-seekingDeathRateIncrease)
```xml
<seekingDeathRateIncrease
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</seekingDeathRateIncrease>
```
*  [decay](#elt-decay)

#### Documentation (element)
**Units:** dimensionless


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

# <a name="elt-decay"></a> decay
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [seekingDeathRateIncrease](#elt-seekingDeathRateIncrease) → [decay](#elt-decay)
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
# <a name="elt-probDeathOvipositing"></a> Proportion ovipositing mosquitoes killed
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [probDeathOvipositing](#elt-probDeathOvipositing)
```xml
<probDeathOvipositing
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</probDeathOvipositing>
```
*  [decay](#elt-decay-2)

#### Documentation (element)
**Units:** dimensionless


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

# <a name="elt-decay-2"></a> decay
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [probDeathOvipositing](#elt-probDeathOvipositing) → [decay](#elt-decay-2)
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
# <a name="elt-emergenceReduction"></a> Proportion of emerging pupa killed
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [emergenceReduction](#elt-emergenceReduction)
```xml
<emergenceReduction
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</emergenceReduction>
```
*  [decay](#elt-decay-3)

#### Documentation (element)
**Units:** dimensionless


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

# <a name="elt-decay-3"></a> decay
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [emergenceReduction](#elt-emergenceReduction) → [decay](#elt-decay-3)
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
# <a name="elt-timed-2"></a> Vector population intervention deployment
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [timed](#elt-timed-2)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*  [deploy](#elt-deploy-2)

#### Documentation (element)

List of timed vector population intervention deployment

# <a name="elt-deploy-2"></a> deploy
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [timed](#elt-timed-2) → [deploy](#elt-deploy-2)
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
