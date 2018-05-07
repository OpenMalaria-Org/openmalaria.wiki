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
*  [human](#elt-human)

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
*  [decisions](#elt-decisions)
*  [treatments](#elt-treatments)

#### Documentation (type)

A set of decisions and a set of treatments.

# <a name="elt-decisions"></a> decisions
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [decisions](#elt-decisions)
```xml
<decisions>
IN THIS ORDER:
| ( <decision ... /> )*
</decisions>
```
*  [decision](#elt-decision)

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

# <a name="elt-decision"></a> decision
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [decisions](#elt-decisions) → [decision](#elt-decision)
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
# <a name="elt-treatments"></a> treatments
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments)
```xml
<treatments>
IN THIS ORDER:
| ( <treatment ... /> )*
</treatments>
```
*  [treatment](#elt-treatment)

#### Documentation (type)

A list of drug treatment tables. Each should have a name corresponding to
one of the "drug" decision's values.

# <a name="elt-treatment"></a> treatment
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment)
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
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule)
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
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule) → [medicate](#elt-medicate)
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
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier)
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
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [multiplyQty](#elt-multiplyQty)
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
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [delay](#elt-delay)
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
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [selectTimeRange](#elt-selectTimeRange)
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
*  [decisions](#elt-decisions)
*  [treatments](#elt-treatments)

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
*  [deploy](#elt-deploy)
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
# <a name="elt-deploy"></a> deploy
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [positive](#elt-positive) → [deploy](#elt-deploy)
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
*  [component](#elt-component)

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
# <a name="elt-component"></a> component
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [positive](#elt-positive) → [deploy](#elt-deploy) → [component](#elt-component)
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
*  [deploy](#elt-deploy)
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
*  [deploy](#elt-deploy)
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
*  [deploy](#elt-deploy)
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
*  [deploy](#elt-deploy)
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
*  [deploy](#elt-deploy)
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
# <a name="elt-human"></a> Human-specific interventions
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human)
```xml
<human>
IN THIS ORDER:
| ( <component ... /> )+
| ( <deployment ... /> )*
</human>
```
*  [component](#elt-component-2)
*  [deployment](#elt-deployment)

#### Documentation (element)

Encapsulates all interventions whose effects are specific to the
human host: any interventions where target humans may be selected
via population-coverage, age limits and sub-population membership.

# <a name="elt-component-2"></a> Component
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2)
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
*  [screen](#elt-screen)
*  [MDA](#elt-MDA)
*  [MDA1D](#elt-MDA1D)
*  [PEV](#elt-PEV)
*  [BSV](#elt-BSV)
*  [TBV](#elt-TBV)
*  [ITN](#elt-ITN)
*  [IRS](#elt-IRS)
*  [GVI](#elt-GVI)
*  [recruitmentOnly](#elt-recruitmentOnly)
*  [clearImmunity](#elt-clearImmunity)
*  [subPopRemoval](#elt-subPopRemoval)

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
# <a name="elt-screen"></a> screen
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen)
```xml
<screen>
IN THIS ORDER:
|   <diagnostic ... /> 
|   <positive ... /> 
|   <negative ... /> 
</screen>
```
*  [diagnostic](#elt-diagnostic)
*  [positive](#elt-positive)
*  [negative](#elt-negative)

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

# <a name="elt-diagnostic"></a> Diagnostic
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [diagnostic](#elt-diagnostic)
```xml
<diagnostic>
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <deterministic ... /> 
| |   <stochastic ... /> 
</diagnostic>
```
*  [deterministic](#elt-deterministic)
*  [stochastic](#elt-stochastic)

#### Documentation (element)

Description of the diagnostic test used by the screening.

# <a name="elt-deterministic"></a> Deterministic detection
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [diagnostic](#elt-diagnostic) → [deterministic](#elt-deterministic)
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
# <a name="elt-stochastic"></a> Non-deterministic detection
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [diagnostic](#elt-diagnostic) → [stochastic](#elt-stochastic)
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
# <a name="elt-positive"></a> positive
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [positive](#elt-positive)
```xml
<positive>
IN THIS ORDER:
| ( <deploy ... /> )*
</positive>
```
*  [deploy](#elt-deploy)

#### Documentation (type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.

# <a name="elt-negative"></a> negative
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [negative](#elt-negative)
```xml
<negative>
IN THIS ORDER:
| ( <deploy ... /> )*
</negative>
```
*  [deploy](#elt-deploy)

#### Documentation (type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.

# <a name="elt-MDA"></a> MDA
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA](#elt-MDA)
```xml
<MDA>
IN THIS ORDER:
|   <effects ... /> 
</MDA>
```
*  [effects](#elt-effects)

#### Documentation (type)

Description of treatment deployed as an intervention (treatment is
usually a simple model of a drug's action, thus when deployed on mass
or via screening this becomes part of a mass drug administration (MDA)
or mass screen-and-treat (MSAT) intervention. For historical reasons
this is called "MDA" in the XML, not "treatment".

For the 1-day timestep models, a more detailed model of drug action and
more flexible model of deployment decisions are available; see [MDA1D](#elt-MDA1D).

The model of action of this intervention is to select one option from a
list of treatment options (randomly when multiple are available) then
carry out the treatment option's actions (which may be to do nothing).

# <a name="elt-effects"></a> Treatment options
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA](#elt-MDA) → [effects](#elt-effects)
```xml
<effects>
IN THIS ORDER:
| ( <option ... /> )+
</effects>
```
*  [option](#elt-option-2)

#### Documentation (element)

A list of treatment options. When treatment is to be given,
one option will be selected randomly (according to the
"pSelection" probability of selection parameters given), and
the actions of that option enacted.

Multiple options are intended to allow simulation of drug
failure and varying patient adherence. An option may do
nothing.

# <a name="elt-option-2"></a> option
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA](#elt-MDA) → [effects](#elt-effects) → [option](#elt-option-2)
```xml
<option
  [ name=string ]
    pSelection=double
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</option>
```
*  [deploy](#elt-deploy)
*  [clearInfections](#elt-clearInfections)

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
#### Name
```xml
name=string
```

Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).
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
# <a name="elt-MDA1D"></a> Mass drug administration (with decision tree and drug PK/PD model)
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D)
```xml
<MDA1D>
IN THIS ORDER:
|   <decisions ... /> 
|   <treatments ... /> 
</MDA1D>
```
*  [decisions](#elt-decisions)
*  [treatments](#elt-treatments)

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

# <a name="elt-PEV"></a> Vaccines
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV)
```xml
<PEV>
IN THIS ORDER:
|   <decay ... /> 
|   <efficacyB ... /> 
| ( <initialEfficacy ... /> )+
</PEV>
```
*  [decay](#elt-decay-4)
*  [efficacyB](#elt-efficacyB)
*  [initialEfficacy](#elt-initialEfficacy)

#### Documentation (element)

Pre-erythrocytic vaccine (PEV): prevents a proportion of infections
from commencing.

#### Documentation (type)
Description of a vaccine's effect
# <a name="elt-decay-4"></a> Decay of effect
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [decay](#elt-decay-4)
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
# <a name="elt-efficacyB"></a> Variance parameter for vaccine efficacy
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [efficacyB](#elt-efficacyB)
```xml
<efficacyB
    value=double
  />
```
#### Documentation (element)
**Units:** Positive real
**Min:** 0.001
**Max:** 1.00E+06


Measure of variation in vaccine efficacy: efficacy is sampled from
a beta distribution with efficacyB its beta parameter and its alpha
parameter fixed such that the mean is that given by initialEfficacy.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-initialEfficacy"></a> Initial mean efficacy
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [initialEfficacy](#elt-initialEfficacy)
```xml
<initialEfficacy
    value=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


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
# <a name="elt-BSV"></a> Vaccines
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [BSV](#elt-BSV)
```xml
<BSV>
IN THIS ORDER:
|   <decay ... /> 
|   <efficacyB ... /> 
| ( <initialEfficacy ... /> )+
</BSV>
```
*  [decay](#elt-decay-4)
*  [efficacyB](#elt-efficacyB)
*  [initialEfficacy](#elt-initialEfficacy)

#### Documentation (element)

Blood-stage vaccine (BSV): acts as a killing factor on blood-stage
parasites. Exact action depends on the within host model.

#### Documentation (type)
Description of a vaccine's effect
# <a name="elt-TBV"></a> Vaccines
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [TBV](#elt-TBV)
```xml
<TBV>
IN THIS ORDER:
|   <decay ... /> 
|   <efficacyB ... /> 
| ( <initialEfficacy ... /> )+
</TBV>
```
*  [decay](#elt-decay-4)
*  [efficacyB](#elt-efficacyB)
*  [initialEfficacy](#elt-initialEfficacy)

#### Documentation (element)

Transmission-blocking vaccine (TBV): one minus this scales the
probability of transmission to mosquitoes

#### Documentation (type)
Description of a vaccine's effect
# <a name="elt-ITN"></a> Bed nets
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN)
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
*  [usage](#elt-usage)
*  [holeRate](#elt-holeRate)
*  [ripRate](#elt-ripRate)
*  [ripFactor](#elt-ripFactor)
*  [initialInsecticide](#elt-initialInsecticide)
*  [insecticideDecay](#elt-insecticideDecay)
*  [attritionOfNets](#elt-attritionOfNets)
*  [anophelesParams](#elt-anophelesParams)

#### Documentation (element)

Description of bed-net interventions (ITNs, LLINs).

# <a name="elt-usage"></a> Proportion of time nets are used by humans
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [usage](#elt-usage)
```xml
<usage
    value=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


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
# <a name="elt-holeRate"></a> Rate at which holes are made
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [holeRate](#elt-holeRate)
```xml
<holeRate
    mean=double
    sigma=double
  />
```
#### Documentation (element)
**Units:** Holes per annum
**Min:** 0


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
# <a name="elt-ripRate"></a> Rate at which holes are enlarged
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [ripRate](#elt-ripRate)
```xml
<ripRate
    mean=double
    sigma=double
  />
```
#### Documentation (element)
**Units:** Rips per existing hole per annum
**Min:** 0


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
# <a name="elt-ripFactor"></a> Rip factor
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [ripFactor](#elt-ripFactor)
```xml
<ripFactor
    value=double
  />
```
#### Documentation (element)
**Units:** none
**Min:** 0


This factor expresses how important rips are in increasing the hole.

The hole index of a net is h + F×x where h and x are the total numbers
of holes and rips respectively and F is the rip factor.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-initialInsecticide"></a> Initial insecticide
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [initialInsecticide](#elt-initialInsecticide)
```xml
<initialInsecticide
    mu=double
    sigma=double
  />
```
#### Documentation (element)
**Units:** mg/m²
**Min:** 0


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
# <a name="elt-insecticideDecay"></a> Decay of insecticide
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [insecticideDecay](#elt-insecticideDecay)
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
**Units:** none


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
# <a name="elt-attritionOfNets"></a> Attrition of nets
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [attritionOfNets](#elt-attritionOfNets)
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
**Units:** dimensionless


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
# <a name="elt-anophelesParams"></a> anophelesParams
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams)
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
*  [deterrency](#elt-deterrency)
*  [twoStageDeterrency](#elt-twoStageDeterrency)
*  [preprandialKillingEffect](#elt-preprandialKillingEffect)
*  [postprandialKillingEffect](#elt-postprandialKillingEffect)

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
# <a name="elt-deterrency"></a> Relative attractiveness
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [deterrency](#elt-deterrency)
```xml
<deterrency
    insecticideFactor=double
    insecticideScalingFactor=double
    holeFactor=double
    interactionFactor=double
    holeScalingFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


Effect of net on attractiveness of humans to mosquitoes relative to
an unprotected adult human. Parameterisations should take into
account that mosquitoes do not always bite indoors.

Attractiveness of the human is multiplied by
exp(log(H)×h + log(P)×p + log(I)×h×p
where H, P and I are the hole, insecticide and interaction factors
respectively, h=exp(-holeIndex×holeScalingFactor) and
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

# <a name="elt-twoStageDeterrency"></a> Relative attractiveness
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency)
```xml
<twoStageDeterrency>
IN ANY ORDER:
|   <entering ... /> 
|   <attacking ... /> 
</twoStageDeterrency>
```
*  [entering](#elt-entering)
*  [attacking](#elt-attacking)

#### Documentation (element)
**Units:** dimensionless


Effect of net on attractiveness of humans to mosquitoes relative to
an unprotected adult human. Parameterisations should take into
account that mosquitoes do not always bite indoors.

This deterrency model multiplies human attractiveness by
pEnt×pAtt divided by a base factor to normalise the output to
1 when there are no nets.

# <a name="elt-entering"></a> RA (entering)
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [entering](#elt-entering)
```xml
<entering
    insecticideFactor=double
    insecticideScalingFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless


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

# <a name="elt-attacking"></a> RA (attacking)
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [attacking](#elt-attacking)
```xml
<attacking
    insecticideFactor=double
    insecticideScalingFactor=double
    holeFactor=double
    interactionFactor=double
    holeScalingFactor=double
    baseFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless


pAtt represents the relative probability of attacking a human
after entering a house due to ITNs (i.e. of feeding/dying vs.
flying off): pAtt = B + H×h + P×p + I×h×p
where B is the base (without net) probability; H, P and
I are the hole, insecticide and interaction factors
respectively, h=exp(-holeIndex×holeScalingFactor) and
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

#### Probability of mosquito death without intervention
```xml
baseFactor=double
```
**Units:** dimensionless

# <a name="elt-preprandialKillingEffect"></a> Pre-prandial killing effect
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [preprandialKillingEffect](#elt-preprandialKillingEffect)
```xml
<preprandialKillingEffect
    insecticideFactor=double
    insecticideScalingFactor=double
    holeFactor=double
    interactionFactor=double
    holeScalingFactor=double
    baseFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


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

#### Probability of mosquito death without intervention
```xml
baseFactor=double
```
**Units:** dimensionless

# <a name="elt-postprandialKillingEffect"></a> Post-prandial killing effect
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [postprandialKillingEffect](#elt-postprandialKillingEffect)
```xml
<postprandialKillingEffect
    insecticideFactor=double
    insecticideScalingFactor=double
    holeFactor=double
    interactionFactor=double
    holeScalingFactor=double
    baseFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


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

#### Probability of mosquito death without intervention
```xml
baseFactor=double
```
**Units:** dimensionless

# <a name="elt-IRS"></a> Indoor residual spraying
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS)
```xml
<IRS>
IN THIS ORDER:
|   <initialInsecticide ... /> 
|   <insecticideDecay ... /> 
| ( <anophelesParams ... /> )+
</IRS>
```
*  [initialInsecticide](#elt-initialInsecticide-2)
*  [insecticideDecay](#elt-insecticideDecay-2)
*  [anophelesParams](#elt-anophelesParams-2)

#### Documentation (element)

Description of indoor residual spraying interventions.

#### Documentation (type)

Description of effect for the more complex and probably more realistic
Briet model: IRS has three effects, whos strength is calculated as a
function of surviving insecticide content.

# <a name="elt-initialInsecticide-2"></a> Initial insecticide
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [initialInsecticide](#elt-initialInsecticide-2)
```xml
<initialInsecticide
    mu=double
    sigma=double
  />
```
#### Documentation (element)
**Units:** μg/cm²
**Min:** 0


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
# <a name="elt-insecticideDecay-2"></a> Decay of insecticide
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [insecticideDecay](#elt-insecticideDecay-2)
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
**Units:** none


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
# <a name="elt-anophelesParams-2"></a> Per-mosquito species parameters
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2)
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
*  [deterrency](#elt-deterrency-2)
*  [preprandialKillingEffect](#elt-preprandialKillingEffect-2)
*  [postprandialKillingEffect](#elt-postprandialKillingEffect-2)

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
# <a name="elt-deterrency-2"></a> Relative attractiveness
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [deterrency](#elt-deterrency-2)
```xml
<deterrency
    insecticideFactor=double
    insecticideScalingFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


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

# <a name="elt-preprandialKillingEffect-2"></a> Pre-prandial killing effect
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [preprandialKillingEffect](#elt-preprandialKillingEffect-2)
```xml
<preprandialKillingEffect
    insecticideFactor=double
    insecticideScalingFactor=double
    baseFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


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

#### Probability of mosquito death without intervention
```xml
baseFactor=double
```
**Units:** dimensionless

# <a name="elt-postprandialKillingEffect-2"></a> Post-prandial killing effect
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [postprandialKillingEffect](#elt-postprandialKillingEffect-2)
```xml
<postprandialKillingEffect
    insecticideFactor=double
    insecticideScalingFactor=double
    baseFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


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

#### Probability of mosquito death without intervention
```xml
baseFactor=double
```
**Units:** dimensionless

# <a name="elt-GVI"></a> Generic vector intervention
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI)
```xml
<GVI>
IN THIS ORDER:
|   <decay ... /> 
| ( <anophelesParams ... /> )+
</GVI>
```
*  [decay](#elt-decay-5)
*  [anophelesParams](#elt-anophelesParams-3)

#### Documentation (element)

Low-level description of intervention effects on vectors (i.e.
mosquitoes). Can be used to describe simple ITN or IRS
interventions (though more complex models are available for these
interventions) or other interventions such as mosquito repellant
or ivermectin.

Note that all actions of this intervention component will decay
according to a single decay function. If independant decay is
wanted, a separate component can be used for each action.

# <a name="elt-decay-5"></a> Decay
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [decay](#elt-decay-5)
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
# <a name="elt-anophelesParams-3"></a> Per-mosquito species parameters
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3)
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
*  [deterrency](#elt-deterrency-3)
*  [preprandialKillingEffect](#elt-preprandialKillingEffect-3)
*  [postprandialKillingEffect](#elt-postprandialKillingEffect-3)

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
# <a name="elt-deterrency-3"></a> Relative attractiveness
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [deterrency](#elt-deterrency-3)
```xml
<deterrency
    value=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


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
# <a name="elt-preprandialKillingEffect-3"></a> Pre-prandial killing effect
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [preprandialKillingEffect](#elt-preprandialKillingEffect-3)
```xml
<preprandialKillingEffect
    value=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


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
# <a name="elt-postprandialKillingEffect-3"></a> Post-prandial killing effect
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [postprandialKillingEffect](#elt-postprandialKillingEffect-3)
```xml
<postprandialKillingEffect
    value=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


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
# <a name="elt-recruitmentOnly"></a> Recruitment only
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [recruitmentOnly](#elt-recruitmentOnly)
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

# <a name="elt-clearImmunity"></a> Clear Immunity
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [clearImmunity](#elt-clearImmunity)
```xml
<clearImmunity/>
```
#### Documentation (element)

Removes all exposure-related immunitsy gained over time by hosts
without removing infections (or affecting the ability to gain
immunity through exposure).

Hypothetical, but potentially useful to simulate scenarios with
unprotected humans.

# <a name="elt-subPopRemoval"></a> subPopRemoval
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [subPopRemoval](#elt-subPopRemoval)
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
# <a name="elt-deployment"></a> Deployment
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment)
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
*  [component](#elt-component-3)
*  [continuous](#elt-continuous-2)
*  [timed](#elt-timed-3)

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
# <a name="elt-component-3"></a> component
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [component](#elt-component-3)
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
# <a name="elt-continuous-2"></a> Age-based (continuous) deployment
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2)
```xml
<continuous>
IN THIS ORDER:
| [ <restrictToSubPop ... /> ]
| ( <deploy ... /> )+
</continuous>
```
*  [restrictToSubPop](#elt-restrictToSubPop)
*  [deploy](#elt-deploy-3)

#### Documentation (element)
List of ages at which deployment takes place
(through EPI, post-natal and school-based programmes, etc.).

A sub-population restriction may be added as a property of the
list of continuous deployments.

# <a name="elt-restrictToSubPop"></a> restrictToSubPop
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2) → [restrictToSubPop](#elt-restrictToSubPop)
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
# <a name="elt-deploy-3"></a> deploy
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2) → [deploy](#elt-deploy-3)
```xml
<deploy
    coverage=double
  [ vaccMinPrevDoses=int ]
  [ vaccMaxCumDoses=int ]
    targetAgeYrs=double
  [ begin=int ] DEFAULT VALUE 0
  [ end=int ] DEFAULT VALUE 2147483647
  />
```
### Attributes
#### Coverage
```xml
coverage=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1


Proportion of otherwise eligible individuals who will receive this
deployment.
#### Vaccine min previous doses
```xml
vaccMinPrevDoses=int
```
**Units:** inoculations
**Min:** 0


Applies to vaccines only: vaccine doses are only deployed by this
deployment if the previous number of doses (for the component
deployed) is at least this number.
For example, if this is the second deployment opportunity for this
vaccine and this value is 1, then this deployment cannot deploy the
vaccine to individuals who did not receive the first deployment.
#### Vaccine max cumulative doses
```xml
vaccMaxCumDoses=int
```
**Units:** inoculations
**Min:** 0


Applies to vaccines only: vaccine doses are only deployed by this
deployment if the previous number of doses (for the component
deployed) is less than this number.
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
# <a name="elt-timed-3"></a> Mass (timed) deployment
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3)
```xml
<timed>
IN THIS ORDER:
| [ <restrictToSubPop ... /> ]
| [ <cumulativeCoverage ... /> ]
| ( <deploy ... /> )+
</timed>
```
*  [restrictToSubPop](#elt-restrictToSubPop-2)
*  [cumulativeCoverage](#elt-cumulativeCoverage)
*  [deploy](#elt-deploy-4)

#### Documentation (element)

List of timed deployments of the intervention (that is, of
deployment campaigns).

Cumulative deployment mode can be specified for all deployments in a timed list.
To allow multiple cumulative deployment descriptions, the entire timed list
may be repeated.

# <a name="elt-restrictToSubPop-2"></a> restrictToSubPop
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3) → [restrictToSubPop](#elt-restrictToSubPop-2)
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
# <a name="elt-cumulativeCoverage"></a> Cumulative coverage
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3) → [cumulativeCoverage](#elt-cumulativeCoverage)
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
# <a name="elt-deploy-4"></a> deploy
→ [scenario](schema-32#elt-scenario) → [interventions](#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3) → [deploy](#elt-deploy-4)
```xml
<deploy
    coverage=double
  [ vaccMinPrevDoses=int ]
  [ vaccMaxCumDoses=int ]
    time=int
  [ maxAge=double ]
  [ minAge=double ] DEFAULT VALUE 0
  />
```
### Attributes
#### Coverage
```xml
coverage=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1


Proportion of otherwise eligible individuals who will receive this
deployment.
#### Vaccine min previous doses
```xml
vaccMinPrevDoses=int
```
**Units:** inoculations
**Min:** 0


Applies to vaccines only: vaccine doses are only deployed by this
deployment if the previous number of doses (for the component
deployed) is at least this number.
For example, if this is the second deployment opportunity for this
vaccine and this value is 1, then this deployment cannot deploy the
vaccine to individuals who did not receive the first deployment.
#### Vaccine max cumulative doses
```xml
vaccMaxCumDoses=int
```
**Units:** inoculations
**Min:** 0


Applies to vaccines only: vaccine doses are only deployed by this
deployment if the previous number of doses (for the component
deployed) is less than this number.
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
