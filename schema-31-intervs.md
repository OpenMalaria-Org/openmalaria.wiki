# Generated schema 31 documentation (interventions)
This page is automatically generated from the following schema file: `scenario_31.xsd`.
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions)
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
| [ <vectorPop ... /> ]
</interventions>
```
*  [changeHS](#elt-changeHS)
*  [changeEIR](#elt-changeEIR)
*  [MDA](#elt-MDA)
*  [vaccine](#elt-vaccine)
*  [IPT](#elt-IPT)
*  [ITN](#elt-ITN)
*  [IRS](#elt-IRS)
*  [vectorDeterrent](#elt-vectorDeterrent)
*  [cohort](#elt-cohort)
*  [importedInfections](#elt-importedInfections)
*  [immuneSuppression](#elt-immuneSuppression)
*  [insertR_0Case](#elt-insertR_0Case)
*  [uninfectVectors](#elt-uninfectVectors)
*  [vectorPop](#elt-vectorPop)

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

Name of set of interventions
# <a name="elt-changeHS"></a> Change health system
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [changeHS](#elt-changeHS)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [changeHS](#elt-changeHS) → [timedDeployment](#elt-timedDeployment)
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
*  [EventScheduler](schema-31#elt-EventScheduler)
*  [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes)
*  [CFR](schema-31#elt-CFR-2)
*  [pSequelaeInpatient](schema-31#elt-pSequelaeInpatient)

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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [uncomplicated](#elt-uncomplicated)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [decisions](#elt-decisions)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [decisions](#elt-decisions) → [decision](#elt-decision)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule) → [medicate](#elt-medicate)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [multiplyQty](#elt-multiplyQty)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [delay](#elt-delay)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [selectTimeRange](#elt-selectTimeRange)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [complicated](#elt-complicated)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [maxUCSeekingMemory](#elt-maxUCSeekingMemory)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [uncomplicatedCaseDuration](#elt-uncomplicatedCaseDuration)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [complicatedCaseDuration](#elt-complicatedCaseDuration)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [complicatedRiskDuration](#elt-complicatedRiskDuration)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [dailyPrImmUCTS](#elt-dailyPrImmUCTS)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [prTreatment](#elt-prTreatment)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectNegativeTest](#elt-effectNegativeTest)
```xml
<effectNegativeTest>
    double
</effectNegativeTest>
```
#### Documentation (element)

The effect of a negative malaria diagnostic on the odds ratio of
receiving antibiotics. Symbol: exp(β₁).

# <a name="elt-effectPositiveTest"></a> Effect of a positive test
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectPositiveTest](#elt-effectPositiveTest)
```xml
<effectPositiveTest>
    double
</effectPositiveTest>
```
#### Documentation (element)

The effect of a positive malaria diagnostic on the odds ratio of
receiving antibiotics. Symbol: exp(β₂).

# <a name="elt-effectNeed"></a> Effect of need
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectNeed](#elt-effectNeed)
```xml
<effectNeed>
    double
</effectNeed>
```
#### Documentation (element)

The effect of needing antibiotic treatment on the odds ratio of
receiving antibiotics. Symbol: exp(β₃).

# <a name="elt-effectInformal"></a> Effect of informal provider
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectInformal](#elt-effectInformal)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [CFR](#elt-CFR)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [CFR](schema-31#elt-CFR-2) → [group](#elt-group-3)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [EventScheduler](schema-31#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [TreatmentEfficacy](#elt-TreatmentEfficacy)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [drugRegimen](#elt-drugRegimen)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [CQ](#elt-CQ)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SP](#elt-SP)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [AQ](#elt-AQ)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SPAQ](#elt-SPAQ)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [ACT](#elt-ACT)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [QN](#elt-QN)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [selfTreatment](#elt-selfTreatment)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [compliance](#elt-compliance)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [nonCompliersEffective](#elt-nonCompliersEffective)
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

# <a name="elt-pSeekOfficialCareUncomplicated1"></a> Probability that a patient with uncomplicated disease seeks official care immediately.
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2)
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
→ [scenario](schema-31#elt-scenario) → [healthSystem](schema-31#elt-healthSystem) → [ImmediateOutcomes](schema-31#elt-ImmediateOutcomes) → [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)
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
# <a name="elt-changeEIR"></a> Change transmission levels
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [changeEIR](#elt-changeEIR)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [changeEIR](#elt-changeEIR) → [timedDeployment](#elt-timedDeployment-2)
```xml
<timedDeployment
    eipDuration=int
    time=int
  >
IN THIS ORDER:
| ( <EIRDaily ... /> )+
</timedDeployment>
```
*  [EIRDaily](schema-31#elt-EIRDaily)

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
# <a name="elt-MDA"></a> Mass drug administration
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA)
```xml
<MDA
  [ name=string ]
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| | [ <diagnostic ... /> ]
| | [ <description ... /> ]
| [ <timed ... /> ]
</MDA>
```
*  [diagnostic](#elt-diagnostic)
*  [description](#elt-description)
*  [timed](#elt-timed)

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

Name of intervention
# <a name="elt-diagnostic"></a> Diagnostic (5-day)
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [diagnostic](#elt-diagnostic)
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

Description of diagnostic used by mass treatment option
of five-day case management model — may be used to model
MDA without diagnostic or MSAT.

Drugs are administered whenever the test outcome is positive.

# <a name="elt-deterministic"></a> Deterministic detection
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [diagnostic](#elt-diagnostic) → [deterministic](#elt-deterministic)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [diagnostic](#elt-diagnostic) → [stochastic](#elt-stochastic)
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
# <a name="elt-description"></a> Diagnostic and treatment (1-day)
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [description](#elt-description)
```xml
<description
  [ name=string ]
  >
IN THIS ORDER:
|   <decisions ... /> 
|   <treatments ... /> 
</description>
```
*  [decisions](#elt-decisions)
*  [treatments](#elt-treatments)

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

Name of set of interventions
# <a name="elt-timed"></a> Mass administration
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [timed](#elt-timed)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*  [deploy](#elt-deploy)

#### Documentation (element)

List of timed deployments of mass-drug-administration.

# <a name="elt-deploy"></a> deploy
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [MDA](#elt-MDA) → [timed](#elt-timed) → [deploy](#elt-deploy)
```xml
<deploy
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
**Units:** dimensionless
**Min:** 0
**Max:** 1


Coverage of intervention
#### Cohort only
```xml
cohort=boolean
```
**Units:** dimensionless
**Min:** 0
**Max:** 1

**Default value:** false

Restrict distribution to chosen cohort.
# <a name="elt-vaccine"></a> Vaccines
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine)
```xml
<vaccine
  [ name=string ]
  >
IN THIS ORDER:
| ( <description ... /> ){0,3}
| [ <continuous ... /> ]
| [ <timed ... /> ]
</vaccine>
```
*  [description](#elt-description-2)
*  [continuous](#elt-continuous-2)
*  [timed](#elt-timed-2)

#### Documentation (element)

Description and deployment of vaccine interventions.

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-description-2"></a> description
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [description](#elt-description-2)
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
*  [decay](#elt-decay)
*  [efficacyB](#elt-efficacyB)
*  [initialEfficacy](#elt-initialEfficacy)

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

Name of vaccine
# <a name="elt-decay"></a> Decay of effect
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [description](#elt-description-2) → [decay](#elt-decay)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [description](#elt-description-2) → [efficacyB](#elt-efficacyB)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [description](#elt-description-2) → [initialEfficacy](#elt-initialEfficacy)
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
# <a name="elt-continuous-2"></a> Age-based vaccination
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [continuous](#elt-continuous-2)
```xml
<continuous>
IN THIS ORDER:
| ( <deploy ... /> )+
</continuous>
```
*  [deploy](#elt-deploy-2)

#### Documentation (element)
List of ages at which vaccination takes place
(through EPI, post-natal and school-based programmes, etc.).

# <a name="elt-deploy-2"></a> deploy
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [continuous](#elt-continuous-2) → [deploy](#elt-deploy-2)
```xml
<deploy
    targetAgeYrs=double
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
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
#### Proportion covered
```xml
coverage=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1


Coverage of intervention
#### Cohort only
```xml
cohort=boolean
```
**Units:** dimensionless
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
# <a name="elt-timed-2"></a> Mass vaccination
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [timed](#elt-timed-2)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*  [deploy](#elt-deploy-3)

#### Documentation (element)

List of timed mass vaccinations in the communitsy

# <a name="elt-deploy-3"></a> deploy
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vaccine](#elt-vaccine) → [timed](#elt-timed-2) → [deploy](#elt-deploy-3)
```xml
<deploy
    time=int
  [ maxAge=double ] DEFAULT VALUE 100
  [ minAge=double ] DEFAULT VALUE 0
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ cumulativeWithMaxAge=double ]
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
**Units:** dimensionless
**Min:** 0
**Max:** 1


Coverage of intervention
#### Cohort only
```xml
cohort=boolean
```
**Units:** dimensionless
**Min:** 0
**Max:** 1

**Default value:** false

Restrict distribution to chosen cohort.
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
# <a name="elt-IPT"></a> Intermittent preventative treatment
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IPT](#elt-IPT)
```xml
<IPT
  [ name=string ]
  >
IN THIS ORDER:
|   <description ... /> 
| [ <continuous ... /> ]
| [ <timed ... /> ]
</IPT>
```
*  [description](#elt-description-3)
*  [continuous](#elt-continuous-3)
*  [timed](#elt-timed-3)

#### Documentation (element)

Description and deployment of IPT interventions.

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-description-3"></a> description
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IPT](#elt-IPT) → [description](#elt-description-3)
```xml
<description
    iptiEffect=int
  [ name=string ]
  >
IN THIS ORDER:
| ( <infGenotype ... /> )+
</description>
```
*  [infGenotype](#elt-infGenotype)

### Attributes
#### Description of ipti effect
```xml
iptiEffect=int
```

Description of ipti effect
#### IPT name
```xml
name=string
```

Name of IPT intervention
# <a name="elt-infGenotype"></a> infGenotype
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IPT](#elt-IPT) → [description](#elt-description-3) → [infGenotype](#elt-infGenotype)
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

Name of age specific intervention
#### Frequency
```xml
freq=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1


Frequency of parasite genotype as a proportion (total of all genotypes
must add to 1).
#### ACR
```xml
ACR=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1


Adequate clinical response (probability of effective cure)
#### Prophylactic period
```xml
proph=int
```
**Units:** time-step


Prophylactic period
#### Tolerance period
```xml
tolPeriod=int
```
**Units:** time steps


Tolerance period
#### Tolerance period
```xml
atten=double
```
**Units:** dimensionless
**Min:** 1
**Max:** inf


Attenuation factor (i.e. divisor for density during period of effect)
# <a name="elt-continuous-3"></a> Age-based IPT deployment
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IPT](#elt-IPT) → [continuous](#elt-continuous-3)
```xml
<continuous>
IN THIS ORDER:
| ( <deploy ... /> )+
</continuous>
```
*  [deploy](#elt-deploy-2)

#### Documentation (element)
List of ages at which IPTi/IPTc deployment takes place
(through EPI, post-natal and school-based programmes, etc.).

# <a name="elt-timed-3"></a> Mass IPT administration
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IPT](#elt-IPT) → [timed](#elt-timed-3)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*  [deploy](#elt-deploy-3)

#### Documentation (element)

List of timed IPTi/IPTc distribution

# <a name="elt-ITN"></a> Bed nets
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN)
```xml
<ITN
  [ name=string ]
  >
IN THIS ORDER:
|   <description ... /> 
| [ <continuous ... /> ]
| [ <timed ... /> ]
</ITN>
```
*  [description](#elt-description-4)
*  [continuous](#elt-continuous-4)
*  [timed](#elt-timed-4)

#### Documentation (element)

Description and deployment of bed-net interventions (ITNs, LLINs).

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-description-4"></a> description
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4)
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
*  [usage](#elt-usage)
*  [holeRate](#elt-holeRate)
*  [ripRate](#elt-ripRate)
*  [ripFactor](#elt-ripFactor)
*  [initialInsecticide](#elt-initialInsecticide)
*  [insecticideDecay](#elt-insecticideDecay)
*  [attritionOfNets](#elt-attritionOfNets)
*  [anophelesParams](#elt-anophelesParams)

# <a name="elt-usage"></a> Proportion of time nets are used by humans
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [usage](#elt-usage)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [holeRate](#elt-holeRate)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [ripRate](#elt-ripRate)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [ripFactor](#elt-ripFactor)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [initialInsecticide](#elt-initialInsecticide)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [insecticideDecay](#elt-insecticideDecay)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [attritionOfNets](#elt-attritionOfNets)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [anophelesParams](#elt-anophelesParams)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [anophelesParams](#elt-anophelesParams) → [deterrency](#elt-deterrency)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [entering](#elt-entering)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [attacking](#elt-attacking)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [anophelesParams](#elt-anophelesParams) → [preprandialKillingEffect](#elt-preprandialKillingEffect)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [description](#elt-description-4) → [anophelesParams](#elt-anophelesParams) → [postprandialKillingEffect](#elt-postprandialKillingEffect)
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

# <a name="elt-continuous-4"></a> Age-based bed-net deployment
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [continuous](#elt-continuous-4)
```xml
<continuous>
IN THIS ORDER:
| ( <deploy ... /> )+
</continuous>
```
*  [deploy](#elt-deploy-2)

#### Documentation (element)
List of ages at which bed-net deployment takes place
(through EPI, post-natal and school-based programmes, etc.).

# <a name="elt-timed-4"></a> Mass ITN deployment
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [ITN](#elt-ITN) → [timed](#elt-timed-4)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*  [deploy](#elt-deploy-3)

#### Documentation (element)

List of timed ITN deployment in the communitsy

# <a name="elt-IRS"></a> Indoor residual spraying
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS)
```xml
<IRS
  [ name=string ]
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <description ... /> 
| |   <description_v2 ... /> 
| [ <timed ... /> ]
</IRS>
```
*  [description](#elt-description-5)
*  [description_v2](#elt-description_v2)
*  [timed](#elt-timed-5)

#### Documentation (element)

Description and deployment of indoor insecticide interventions
(IRS, durable wall linings, insecticide-treated-paint, etc.)

User must choose between using <description> (the old
model, where effect decays directly) and <description_v2> (the
new model where effect decays indirectly based on decay of insecticide).

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-description-5"></a> description
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description](#elt-description-5)
```xml
<description>
IN THIS ORDER:
|   <decay ... /> 
| ( <anophelesParams ... /> )+
</description>
```
*  [decay](#elt-decay-2)
*  [anophelesParams](#elt-anophelesParams-2)

#### Documentation (type)

Description of effect for the simple model: IRS has three effects, whos
strength is calculated as the product of an input parameter and
"survival of effect", which is given by a decay function.

# <a name="elt-decay-2"></a> Decay
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description](#elt-description-5) → [decay](#elt-decay-2)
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

Description of decay of IRS. Documentation: see DecayFunction type or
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
# <a name="elt-anophelesParams-2"></a> Per-mosquito species parameters
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description](#elt-description-5) → [anophelesParams](#elt-anophelesParams-2)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description](#elt-description-5) → [anophelesParams](#elt-anophelesParams-2) → [deterrency](#elt-deterrency-2)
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
# <a name="elt-preprandialKillingEffect-2"></a> Pre-prandial killing effect
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description](#elt-description-5) → [anophelesParams](#elt-anophelesParams-2) → [preprandialKillingEffect](#elt-preprandialKillingEffect-2)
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
# <a name="elt-postprandialKillingEffect-2"></a> Post-prandial killing effect
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description](#elt-description-5) → [anophelesParams](#elt-anophelesParams-2) → [postprandialKillingEffect](#elt-postprandialKillingEffect-2)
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
# <a name="elt-description_v2"></a> description_v2
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description_v2](#elt-description_v2)
```xml
<description_v2>
IN THIS ORDER:
|   <initialInsecticide ... /> 
|   <insecticideDecay ... /> 
| ( <anophelesParams ... /> )+
</description_v2>
```
*  [initialInsecticide](#elt-initialInsecticide-2)
*  [insecticideDecay](#elt-insecticideDecay-2)
*  [anophelesParams](#elt-anophelesParams-3)

#### Documentation (type)

Description of effect for the more complex and probably more realistic
Briet model: IRS has three effects, whos strength is calculated as a
function of surviving insecticide content.

# <a name="elt-initialInsecticide-2"></a> Initial insecticide
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description_v2](#elt-description_v2) → [initialInsecticide](#elt-initialInsecticide-2)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description_v2](#elt-description_v2) → [insecticideDecay](#elt-insecticideDecay-2)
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
# <a name="elt-anophelesParams-3"></a> Per-mosquito species parameters
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description_v2](#elt-description_v2) → [anophelesParams](#elt-anophelesParams-3)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description_v2](#elt-description_v2) → [anophelesParams](#elt-anophelesParams-3) → [deterrency](#elt-deterrency-3)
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

# <a name="elt-preprandialKillingEffect-3"></a> Pre-prandial killing effect
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description_v2](#elt-description_v2) → [anophelesParams](#elt-anophelesParams-3) → [preprandialKillingEffect](#elt-preprandialKillingEffect-3)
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

# <a name="elt-postprandialKillingEffect-3"></a> Post-prandial killing effect
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [description_v2](#elt-description_v2) → [anophelesParams](#elt-anophelesParams-3) → [postprandialKillingEffect](#elt-postprandialKillingEffect-3)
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

# <a name="elt-timed-5"></a> Mass IRS deployment
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [IRS](#elt-IRS) → [timed](#elt-timed-5)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*  [deploy](#elt-deploy-3)

#### Documentation (element)

List of timed IRS deployment in the communitsy

# <a name="elt-vectorDeterrent"></a> Vector deterrents
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorDeterrent](#elt-vectorDeterrent)
```xml
<vectorDeterrent
  [ name=string ]
  >
IN THIS ORDER:
|   <decay ... /> 
| ( <anophelesParams ... /> )+
| [ <timed ... /> ]
</vectorDeterrent>
```
*  [decay](#elt-decay-3)
*  [anophelesParams](#elt-anophelesParams-4)
*  [timed](#elt-timed-6)

#### Documentation (element)

Description and deployment of interventions affecting only
human-mosquito availability (deterrents).

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-decay-3"></a> Decay
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorDeterrent](#elt-vectorDeterrent) → [decay](#elt-decay-3)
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

Description of decay of vector deterrent. Documentation: see DecayFunction type or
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
# <a name="elt-anophelesParams-4"></a> anophelesParams
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorDeterrent](#elt-vectorDeterrent) → [anophelesParams](#elt-anophelesParams-4)
```xml
<anophelesParams
    mosquito=string
  >
IN THIS ORDER:
|   <deterrency ... /> 
</anophelesParams>
```
*  [deterrency](#elt-deterrency-4)

#### Documentation (type)
**Units:** dimensionless
**Min:** 0
**Max:** 1


Descriptions of initial effectiveness of each of the effects of
interventions. Decay is specified by a separate element (ITNDecay etc.)

### Attributes
#### Mosquito species
```xml
mosquito=string
```

Name of the affected anopheles-mosquito species.
# <a name="elt-deterrency-4"></a> Deterrency
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorDeterrent](#elt-vectorDeterrent) → [anophelesParams](#elt-anophelesParams-4) → [deterrency](#elt-deterrency-4)
```xml
<deterrency
    value=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


One minus this multiplies the host's availability.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-timed-6"></a> Mass deployment
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorDeterrent](#elt-vectorDeterrent) → [timed](#elt-timed-6)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*  [deploy](#elt-deploy-3)

#### Documentation (element)

List of timed mosquito deterrent deployment in the communitsy

# <a name="elt-cohort"></a> Cohort recruitment
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [cohort](#elt-cohort)
```xml
<cohort
  [ name=string ]
  >
IN THIS ORDER:
| [ <continuous ... /> ]
| [ <timed ... /> ]
</cohort>
```
*  [continuous](#elt-continuous-5)
*  [timed](#elt-timed-7)

#### Documentation (element)

Recruitment of cohort as a pseudo-intervention.

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-continuous-5"></a> Age-based cohort recruitment
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [cohort](#elt-cohort) → [continuous](#elt-continuous-5)
```xml
<continuous>
IN THIS ORDER:
| ( <deploy ... /> )+
</continuous>
```
*  [deploy](#elt-deploy-2)

#### Documentation (element)
List of ages at which cohort recruitment takes place.

# <a name="elt-timed-7"></a> Mass cohort selection
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [cohort](#elt-cohort) → [timed](#elt-timed-7)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*  [deploy](#elt-deploy-3)

#### Documentation (element)
List of times of mass cohort selection.

# <a name="elt-importedInfections"></a> Imported infections
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections)
```xml
<importedInfections
  [ name=string ]
  >
IN THIS ORDER:
|   <timed ... /> 
</importedInfections>
```
*  [timed](#elt-timed-8)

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
# <a name="elt-timed-8"></a> Rate of importation
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections) → [timed](#elt-timed-8)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections) → [timed](#elt-timed-8) → [rate](#elt-rate)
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

# <a name="elt-immuneSuppression"></a> Immune suppression
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [immuneSuppression](#elt-immuneSuppression)
```xml
<immuneSuppression>
IN THIS ORDER:
| [ <timed ... /> ]
</immuneSuppression>
```
*  [timed](#elt-timed-9)

#### Documentation (element)

Removes all exposure-related immunitsy gained over time by hosts
without removing infections.

Hypothetical, but potentially useful to simulate scenarios with
unprotected humans.

# <a name="elt-timed-9"></a> timed
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [immuneSuppression](#elt-immuneSuppression) → [timed](#elt-timed-9)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*  [deploy](#elt-deploy)

# <a name="elt-insertR_0Case"></a> Insert R_0 case
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [insertR_0Case](#elt-insertR_0Case)
```xml
<insertR_0Case>
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</insertR_0Case>
```
*  [timedDeployment](#elt-timedDeployment-3)

#### Documentation (element)

Used to simulate R_0. First, infections should be eliminated,
immunitsy removed, and the population given an effective transmission-
blocking vaccine (not done by this intervention). Then this
intervention may be used to: pick one human, infect him, administer
a fully effective Preerythrocytic vaccine and remove
transmission-blocking vaccine effect on this human. Thus only this
one human will be a source of infections in an unprotected population,
and will not reinfected himself.

# <a name="elt-timedDeployment-3"></a> timedDeployment
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [insertR_0Case](#elt-insertR_0Case) → [timedDeployment](#elt-timedDeployment-3)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [uninfectVectors](#elt-uninfectVectors)
```xml
<uninfectVectors>
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</uninfectVectors>
```
*  [timedDeployment](#elt-timedDeployment-4)

#### Documentation (element)
**Units:** List of elements


Removes all infections from mosquitoes -- resulting in zero EIR to
humans, until such time that mosquitoes are re-infected and become
infectious. Only effectious in dynamic EIR mode (when changeEIR was
not used).

Hypothetical, but potentially useful to simulate a setting starting
from no infections, but with enough mosquitoes to reach a set
equilibrium of exposure.

# <a name="elt-timedDeployment-4"></a> timedDeployment
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [uninfectVectors](#elt-uninfectVectors) → [timedDeployment](#elt-timedDeployment-4)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention)
```xml
<intervention
    name=string
  >
IN THIS ORDER:
|   <description ... /> 
| [ <timed ... /> ]
</intervention>
```
*  [description](#elt-description-6)
*  [timed](#elt-timed-10)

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
# <a name="elt-description-6"></a> description
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description-6)
```xml
<description>
IN THIS ORDER:
| ( <anopheles ... /> )+
</description>
```
*  [anopheles](#elt-anopheles)

# <a name="elt-anopheles"></a> anopheles
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description-6) → [anopheles](#elt-anopheles)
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


Descriptions of initial effectiveness of the effects of
vector population interventions.

### Attributes
#### Mosquito species
```xml
mosquito=string
```

Name of the affected anopheles-mosquito species.
# <a name="elt-seekingDeathRateIncrease"></a> Proportional increase in deaths while host searching
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description-6) → [anopheles](#elt-anopheles) → [seekingDeathRateIncrease](#elt-seekingDeathRateIncrease)
```xml
<seekingDeathRateIncrease
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</seekingDeathRateIncrease>
```
*  [decay](#elt-decay-4)

#### Documentation (element)
**Units:** dimensionless


Describe an effect on the increase in the death rate while host
seeking (mu_vA) due to this intervention.

Enter the rate increase (i.e. if rate increases to 120% of normal, give 0.2).

### Attributes
#### Initial proportion increase
```xml
initial=double
```
**Units:** dimensionless
**Min:** 0
**Max:** inf

# <a name="elt-decay-4"></a> decay
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description-6) → [anopheles](#elt-anopheles) → [seekingDeathRateIncrease](#elt-seekingDeathRateIncrease) → [decay](#elt-decay-4)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description-6) → [anopheles](#elt-anopheles) → [probDeathOvipositing](#elt-probDeathOvipositing)
```xml
<probDeathOvipositing
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</probDeathOvipositing>
```
*  [decay](#elt-decay-5)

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

# <a name="elt-decay-5"></a> decay
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description-6) → [anopheles](#elt-anopheles) → [probDeathOvipositing](#elt-probDeathOvipositing) → [decay](#elt-decay-5)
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
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description-6) → [anopheles](#elt-anopheles) → [emergenceReduction](#elt-emergenceReduction)
```xml
<emergenceReduction
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</emergenceReduction>
```
*  [decay](#elt-decay-6)

#### Documentation (element)
**Units:** dimensionless


Describe an effect on emergence of pupa into adults: this value is the
proportion of emerging pupa which are killed by this intervention.

This can be used as a crude way of modelling larviciding.

### Attributes
#### Initial proportion reduction
```xml
initial=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1

# <a name="elt-decay-6"></a> decay
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description-6) → [anopheles](#elt-anopheles) → [emergenceReduction](#elt-emergenceReduction) → [decay](#elt-decay-6)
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
# <a name="elt-timed-10"></a> Vector population intervention deployment
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [timed](#elt-timed-10)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*  [deploy](#elt-deploy-4)

#### Documentation (element)

List of timed vector population intervention deployment

# <a name="elt-deploy-4"></a> deploy
→ [scenario](schema-31#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [timed](#elt-timed-10) → [deploy](#elt-deploy-4)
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
