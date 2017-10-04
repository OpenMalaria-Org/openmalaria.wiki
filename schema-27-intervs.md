# Generated schema 27 documentation (interventions)
This page is automatically generated from the following schema file: `scenario_27.xsd`.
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
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions)
```xml
<interventions
    name=string
  >
IN THIS ORDER:
|   <descriptions ... /> 
| [ <continuous ... /> ]
| [ <timed ... /> ]
</interventions>
```
*  [descriptions](#elt-descriptions)
*  [continuous](#elt-continuous-2)
*  [timed](#elt-timed)

#### Documentation (element)
**Units:** List of elements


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


Name of age specific intervention
# <a name="elt-descriptions"></a> descriptions
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions)
```xml
<descriptions>
IN THIS ORDER:
| [ <MDADescription ... /> ]
| ( <vaccineDescription ... /> ){0,3}
| [ <iptiDescription ... /> ]
| [ <ITNDecay ... /> ]
| [ <IRSDecay ... /> ]
| [ <VADecay ... /> ]
| ( <anopheles ... /> )*
</descriptions>
```
*  [MDADescription](#elt-MDADescription)
*  [vaccineDescription](#elt-vaccineDescription)
*  [iptiDescription](#elt-iptiDescription)
*  [ITNDecay](#elt-ITNDecay)
*  [IRSDecay](#elt-IRSDecay)
*  [VADecay](#elt-VADecay)
*  [anopheles](#elt-anopheles)

#### Documentation (element)
Descriptions applying across all uses of an intervention.
# <a name="elt-MDADescription"></a> Description of MDA
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [MDADescription](#elt-MDADescription)
```xml
<MDADescription>
IN THIS ORDER:
|   <decisions ... /> 
|   <treatments ... /> 
</MDADescription>
```
*  [decisions](#elt-decisions)
*  [treatments](#elt-treatments)

#### Documentation (element)

Description of treatment type used by mass treatment option
of one-day case management model. Can be used to describe
one-size-fits-all mass drug dosing, age-based mass drug dosing
and screen-and-treat. Number of treatments given can be
reported by the nMDAs option.

#### Documentation (type)
**Units:** List of elements


A set of decisions and a set of treatments.

# <a name="elt-decisions"></a> decisions
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [MDADescription](#elt-MDADescription) → [decisions](#elt-decisions)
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
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [MDADescription](#elt-MDADescription) → [decisions](#elt-decisions) → [decision](#elt-decision)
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
# <a name="elt-treatments"></a> treatments
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [MDADescription](#elt-MDADescription) → [treatments](#elt-treatments)
```xml
<treatments>
IN THIS ORDER:
| ( <treatment ... /> )*
</treatments>
```
*  [treatment](#elt-treatment)

#### Documentation (type)
**Units:** string


A list of drug treatment tables. Each should have a name corresponding to
one of the "drug" decision's values.

# <a name="elt-treatment"></a> treatment
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [MDADescription](#elt-MDADescription) → [treatments](#elt-treatments) → [treatment](#elt-treatment)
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
**Units:** List of elements


A description of a base treatment schedule along with modifiers to handle
delays, quality variations, etc.

### Attributes
#### Treatment administered
```xml
name=string
```
**Units:** string


Name corresponding to one of the drug decision's output values.
# <a name="elt-schedule"></a> schedule
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [MDADescription](#elt-MDADescription) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule)
```xml
<schedule>
IN THIS ORDER:
| ( <medicate ... /> )*
</schedule>
```
*  [medicate](#elt-medicate)

#### Documentation (type)
**Units:** List of elements


The base (unmodified) schedule of drugs administered for this treatment.

# <a name="elt-medicate"></a> medicate
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [MDADescription](#elt-MDADescription) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [schedule](#elt-schedule) → [medicate](#elt-medicate)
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
# <a name="elt-modifier"></a> modifier
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [MDADescription](#elt-MDADescription) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier)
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
#### decision
```xml
decision=string
```
**Units:** string


Specifies the decision that this modifier acts on.
# <a name="elt-multiplyQty"></a> Active ingredient multipliers
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [MDADescription](#elt-MDADescription) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [multiplyQty](#elt-multiplyQty)
```xml
<multiplyQty
    value=string
    effect=string
  [ affectsCost=boolean ]
  />
```
#### Documentation (element)
**Units:** Comma separated list of values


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
# <a name="elt-delay"></a> Active ingredient delays
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [MDADescription](#elt-MDADescription) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [delay](#elt-delay)
```xml
<delay
    value=string
    effect=string
  [ affectsCost=boolean ]
  />
```
#### Documentation (element)
**Units:** Comma separated list of values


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
# <a name="elt-selectTimeRange"></a> Active ingredient time-ranges
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [MDADescription](#elt-MDADescription) → [treatments](#elt-treatments) → [treatment](#elt-treatment) → [modifier](#elt-modifier) → [selectTimeRange](#elt-selectTimeRange)
```xml
<selectTimeRange
    value=string
    effect=string
  [ affectsCost=boolean ]
  />
```
#### Documentation (element)
**Units:** Comma separated list of values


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
# <a name="elt-vaccineDescription"></a> vaccineDescription
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [vaccineDescription](#elt-vaccineDescription)
```xml
<vaccineDescription
    vaccineType=("PEV" or "BSV" or "TBV")
  >
IN THIS ORDER:
|   <decay ... /> 
|   <efficacyB ... /> 
| ( <initialEfficacy ... /> )+
</vaccineDescription>
```
*  [decay](#elt-decay)
*  [efficacyB](#elt-efficacyB)
*  [initialEfficacy](#elt-initialEfficacy)

### Attributes
#### Type of vaccine
```xml
vaccineType=("PEV" or "BSV" or "TBV")
```
**Units:** Code


Type of vaccine
# <a name="elt-decay"></a> Decay of effect
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [vaccineDescription](#elt-vaccineDescription) → [decay](#elt-decay)
```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
    L=double
  [ k=double ] DEFAULT VALUE 1.0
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
#### σ (sigma)
```xml
sigma=double
```
**Units:** none
**Min:** 0

**Default value:** 0

If non-zero, heterogeneity of decay is introduced via a variate sampled
from the log-normal distribution with mu zero (i.e. median is 1) and
this sigma. Age is then divided by this variate before being passed to
the decay function.
# <a name="elt-efficacyB"></a> Variance parameter for vaccine efficacy
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [vaccineDescription](#elt-vaccineDescription) → [efficacyB](#elt-efficacyB)
```xml
<efficacyB
    value=double
  />
```
#### Documentation (element)
**Units:** Positive real
**Min:** 0.001
**Max:** 1.00E+06


Measure of variation in vaccine efficacy

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-initialEfficacy"></a> initialEfficacy
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [vaccineDescription](#elt-vaccineDescription) → [initialEfficacy](#elt-initialEfficacy)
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
# <a name="elt-iptiDescription"></a> iptiDescription
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [iptiDescription](#elt-iptiDescription)
```xml
<iptiDescription
    iptiEffect=int
  >
IN THIS ORDER:
| ( <infGenotype ... /> )+
</iptiDescription>
```
*  [infGenotype](#elt-infGenotype)

### Attributes
#### Description of ipti effect
```xml
iptiEffect=int
```
**Units:** List of Elementes


Description of ipti effect
# <a name="elt-infGenotype"></a> infGenotype
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [iptiDescription](#elt-iptiDescription) → [infGenotype](#elt-infGenotype)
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
# <a name="elt-ITNDecay"></a> ITNDecay
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [ITNDecay](#elt-ITNDecay)
```xml
<ITNDecay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
    L=double
  [ k=double ] DEFAULT VALUE 1.0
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
#### σ (sigma)
```xml
sigma=double
```
**Units:** none
**Min:** 0

**Default value:** 0

If non-zero, heterogeneity of decay is introduced via a variate sampled
from the log-normal distribution with mu zero (i.e. median is 1) and
this sigma. Age is then divided by this variate before being passed to
the decay function.
# <a name="elt-IRSDecay"></a> IRSDecay
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [IRSDecay](#elt-IRSDecay)
```xml
<IRSDecay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
    L=double
  [ k=double ] DEFAULT VALUE 1.0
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
#### σ (sigma)
```xml
sigma=double
```
**Units:** none
**Min:** 0

**Default value:** 0

If non-zero, heterogeneity of decay is introduced via a variate sampled
from the log-normal distribution with mu zero (i.e. median is 1) and
this sigma. Age is then divided by this variate before being passed to
the decay function.
# <a name="elt-VADecay"></a> VADecay
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [VADecay](#elt-VADecay)
```xml
<VADecay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
    L=double
  [ k=double ] DEFAULT VALUE 1.0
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
#### σ (sigma)
```xml
sigma=double
```
**Units:** none
**Min:** 0

**Default value:** 0

If non-zero, heterogeneity of decay is introduced via a variate sampled
from the log-normal distribution with mu zero (i.e. median is 1) and
this sigma. Age is then divided by this variate before being passed to
the decay function.
# <a name="elt-anopheles"></a> anopheles
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [anopheles](#elt-anopheles)
```xml
<anopheles
    mosquito=string
  >
IN THIS ORDER:
| [ <ITNDescription ... /> ]
| [ <IRSDescription ... /> ]
| [ <VADescription ... /> ]
</anopheles>
```
*  [ITNDescription](#elt-ITNDescription)
*  [IRSDescription](#elt-IRSDescription)
*  [VADescription](#elt-VADescription)

### Attributes
#### Entomological effects of interventions
```xml
mosquito=string
```

Description of the entomological effects of interventions
# <a name="elt-ITNDescription"></a> ITNDescription
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription)
```xml
<ITNDescription>
IN THIS ORDER:
|   <deterrency ... /> 
</ITNDescription>
```
*  [deterrency](#elt-deterrency)
*  [preprandialKillingEffect](#elt-preprandialKillingEffect)
*  [postprandialKillingEffect](#elt-postprandialKillingEffect)

#### Documentation (base type)
**Units:** None
**Min:** 0
**Max:** 1


Descriptions of initial effectiveness of each of the effects of
interventions. Decay is specified by a separate element (ITNDecay etc.)

# <a name="elt-deterrency"></a> Deterrency
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription) → [deterrency](#elt-deterrency)
```xml
<deterrency
    value=double
  />
```
#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


One minus this multiplies the host's availability.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-preprandialKillingEffect"></a> Pre-prandial killing effect
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription) → [preprandialKillingEffect](#elt-preprandialKillingEffect)
```xml
<preprandialKillingEffect
    value=double
  />
```
#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


One minus this multiplies the survival rate of mosquitoes attempting to bite a host.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-postprandialKillingEffect"></a> Post-prandial killing effect
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription) → [postprandialKillingEffect](#elt-postprandialKillingEffect)
```xml
<postprandialKillingEffect
    value=double
  />
```
#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


One minus this multiplies the survival rate of mosquitoes attempting to escape after biting a host.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-IRSDescription"></a> IRSDescription
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [anopheles](#elt-anopheles) → [IRSDescription](#elt-IRSDescription)
```xml
<IRSDescription>
IN THIS ORDER:
|   <deterrency ... /> 
</IRSDescription>
```
*  [deterrency](#elt-deterrency)
*  [killingEffect](#elt-killingEffect)

#### Documentation (base type)
**Units:** None
**Min:** 0
**Max:** 1


Descriptions of initial effectiveness of each of the effects of
interventions. Decay is specified by a separate element (ITNDecay etc.)

# <a name="elt-killingEffect"></a> killing effect
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [anopheles](#elt-anopheles) → [IRSDescription](#elt-IRSDescription) → [killingEffect](#elt-killingEffect)
```xml
<killingEffect
    value=double
  />
```
#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


One minus this multiplies the survival rate of resting mosquitoes.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-VADescription"></a> VADescription
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [descriptions](#elt-descriptions) → [anopheles](#elt-anopheles) → [VADescription](#elt-VADescription)
```xml
<VADescription
    name=string
  >
IN THIS ORDER:
|   <deterrency ... /> 
</VADescription>
```
*  [deterrency](#elt-deterrency)

#### Documentation (type)
**Units:** None
**Min:** 0
**Max:** 1


Descriptions of initial effectiveness of each of the effects of
interventions. Decay is specified by a separate element (ITNDecay etc.)

### Attributes
#### Name of intervention
```xml
name=string
```
**Units:** string


Name of intervention
# <a name="elt-continuous-2"></a> Continuously applied interventions
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous-2)
```xml
<continuous>
IN THIS ORDER:
| ( <vaccine ... /> )*
| ( <ITN ... /> )*
| ( <ipti ... /> )*
| ( <cohort ... /> )*
</continuous>
```
*  [vaccine](#elt-vaccine)
*  [ITN](#elt-ITN)
*  [ipti](#elt-ipti)
*  [cohort](#elt-cohort)

#### Documentation (element)
Continuously applied interventions
#### Documentation (type)
Interventions to be deployed continuously
# <a name="elt-vaccine"></a> List of age groups for vaccination
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous-2) → [vaccine](#elt-vaccine)
```xml
<vaccine
    targetAgeYrs=double
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ begin=int ] DEFAULT VALUE 0
  [ end=int ] DEFAULT VALUE 2147483647
  />
```
#### Documentation (element)
**Units:** List of elements

List of age groups for vaccination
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
# <a name="elt-ITN"></a> Description of ITN deployment
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous-2) → [ITN](#elt-ITN)
```xml
<ITN
    targetAgeYrs=double
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ begin=int ] DEFAULT VALUE 0
  [ end=int ] DEFAULT VALUE 2147483647
  />
```
#### Documentation (element)
**Units:** List of elements

Description of ITN deployment in the community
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
# <a name="elt-ipti"></a> List of age groups for IPTi
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous-2) → [ipti](#elt-ipti)
```xml
<ipti
    targetAgeYrs=double
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ begin=int ] DEFAULT VALUE 0
  [ end=int ] DEFAULT VALUE 2147483647
  />
```
#### Documentation (element)
**Units:** List of elements


List of age groups for IPTi distribution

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
# <a name="elt-cohort"></a> Continuous cohort selection
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous-2) → [cohort](#elt-cohort)
```xml
<cohort
    targetAgeYrs=double
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ begin=int ] DEFAULT VALUE 0
  [ end=int ] DEFAULT VALUE 2147483647
  />
```
#### Documentation (element)
**Units:** List of elements


Description of continuous selection of individuals for a cohort study.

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
# <a name="elt-timed"></a> Timed interventions
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed)
```xml
<timed>
IN THIS ORDER:
| ( <intervention ... /> )+
</timed>
```
*  [intervention](#elt-intervention)

#### Documentation (element)
**Units:** List of elements

List of timed interventions
#### Documentation (type)
**Units:** List of elements


List of timed interventions

# <a name="elt-intervention"></a> intervention
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention)
```xml
<intervention
    time=int
  >
IN THIS ORDER:
| [ <changeHS ... /> ]
| [ <changeEIR ... /> ]
| [ <importedInfectionsPerThousandHosts ... /> ]
| [ <MDA ... /> ]
| [ <vaccinate ... /> ]
| [ <ITN ... /> ]
| [ <IRS ... /> ]
| [ <VectorAvailability ... /> ]
| [ <ipti ... /> ]
| [ <immuneSuppression ... /> ]
| [ <insertR_0Case ... /> ]
| [ <uninfectVectors ... /> ]
| [ <larviciding ... /> ]
| [ <cohort ... /> ]
</intervention>
```
*  [changeHS](#elt-changeHS)
*  [changeEIR](#elt-changeEIR)
*  [importedInfectionsPerThousandHosts](#elt-importedInfectionsPerThousandHosts)
*  [MDA](#elt-MDA)
*  [vaccinate](#elt-vaccinate)
*  [ITN](#elt-ITN-2)
*  [IRS](#elt-IRS)
*  [VectorAvailability](#elt-VectorAvailability)
*  [ipti](#elt-ipti-2)
*  [immuneSuppression](#elt-immuneSuppression)
*  [insertR_0Case](#elt-insertR_0Case)
*  [uninfectVectors](#elt-uninfectVectors)
*  [larviciding](#elt-larviciding)
*  [cohort](#elt-cohort-2)

### Attributes
#### Time step of intervention
```xml
time=int
```
**Units:** Number
**Min:** 1
**Max:** 10000


Time step of intervention
# <a name="elt-changeHS"></a> changeHS
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [changeHS](#elt-changeHS)
```xml
<changeHS>
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <EventScheduler ... /> 
| |   <ImmediateOutcomes ... /> 
|   <CFR ... /> 
|   <pSequelaeInpatient ... /> 
</changeHS>
```
*  [EventScheduler](schema-27#elt-EventScheduler)
*  [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes)
*  [CFR](schema-27#elt-CFR-2)
*  [pSequelaeInpatient](schema-27#elt-pSequelaeInpatient)

#### Documentation (type)
**Units:** List of elements


Description of case management system, used to specify the initial model
or a replacement (an intervention). Encompasses case management
data and some other data required to derive case outcomes.

Contains a sub-element describing the particular health-system in use.
Health system data is here defined as data used to decide on a treatment
strategy, given a case requiring treatment.

# <a name="elt-uncomplicated"></a> uncomplicated
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [uncomplicated](#elt-uncomplicated)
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
**Units:** List of elements


A set of decisions and a set of treatments.

# <a name="elt-complicated"></a> complicated
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [complicated](#elt-complicated)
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
**Units:** List of elements


A set of decisions and a set of treatments.

# <a name="elt-ClinicalOutcomes"></a> ClinicalOutcomes
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes)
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
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [maxUCSeekingMemory](#elt-maxUCSeekingMemory)
```xml
<maxUCSeekingMemory>
    int
</maxUCSeekingMemory>
```
#### Documentation (element)
**Units:** days
**Min:** 0
**Max:** unbounded


Maximum number of timesteps (including first of case) an individual will
remember they are sick before resetting.

# <a name="elt-uncomplicatedCaseDuration"></a> Uncomplicated case duration
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [uncomplicatedCaseDuration](#elt-uncomplicatedCaseDuration)
```xml
<uncomplicatedCaseDuration>
    int
</uncomplicatedCaseDuration>
```
#### Documentation (element)
**Units:** days
**Min:** 1
**Max:** unbounded


Fixed length of an uncomplicated case of malarial/non-malarial
sickness (from treatment seeking until return to life-as-usual).
Usually 3.

# <a name="elt-complicatedCaseDuration"></a> Complicated case duration
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [complicatedCaseDuration](#elt-complicatedCaseDuration)
```xml
<complicatedCaseDuration>
    int
</complicatedCaseDuration>
```
#### Documentation (element)
**Units:** days
**Min:** 1
**Max:** unbounded


Fixed length of a complicated/severe case of malaria
(from treatment seeking until return to life-as-usual).

# <a name="elt-complicatedRiskDuration"></a> Complicated risk duration
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [complicatedRiskDuration](#elt-complicatedRiskDuration)
```xml
<complicatedRiskDuration>
    int
</complicatedRiskDuration>
```
#### Documentation (element)
**Units:** days
**Min:** 1
**Max:** unbounded


Number of days for which humans are at risk of death during a severe
or complicated case of malaria. Cannot be greater than the duration
of a complicated case or less than 1 day.

# <a name="elt-dailyPrImmUCTS"></a> Daily probability of immediate treatment seeking for uncomplicated cases
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [dailyPrImmUCTS](#elt-dailyPrImmUCTS)
```xml
<dailyPrImmUCTS>
    double
</dailyPrImmUCTS>
```
#### Documentation (element)
**Units:** none
**Min:** 0
**Max:** 1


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

# <a name="elt-NonMalariaFevers"></a> NonMalariaFevers
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers)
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
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [prTreatment](#elt-prTreatment)
```xml
<prTreatment>
    double
</prTreatment>
```
#### Documentation (element)
**Units:** none
**Min:** 0
**Max:** 1


Probability of a non-malaria fever being treated with an antibiotic
given that no malaria diagnostic was used but independent of need.
Symbol: P₀.

# <a name="elt-effectNegativeTest"></a> Effect of a negative test
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectNegativeTest](#elt-effectNegativeTest)
```xml
<effectNegativeTest>
    double
</effectNegativeTest>
```
#### Documentation (element)

The effect of a negative malaria diagnostic on the odds ratio of
receiving antibiotics. Symbol: exp(β₁).

# <a name="elt-effectPositiveTest"></a> Effect of a positive test
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectPositiveTest](#elt-effectPositiveTest)
```xml
<effectPositiveTest>
    double
</effectPositiveTest>
```
#### Documentation (element)

The effect of a positive malaria diagnostic on the odds ratio of
receiving antibiotics. Symbol: exp(β₂).

# <a name="elt-effectNeed"></a> Effect of need
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectNeed](#elt-effectNeed)
```xml
<effectNeed>
    double
</effectNeed>
```
#### Documentation (element)

The effect of needing antibiotic treatment on the odds ratio of
receiving antibiotics. Symbol: exp(β₃).

# <a name="elt-effectInformal"></a> Effect of informal provider
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectInformal](#elt-effectInformal)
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
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [CFR](#elt-CFR)
```xml
<CFR
  [ interpolation=("none" or "linear") ] DEFAULT VALUE linear
  >
IN THIS ORDER:
| ( <group ... /> )+
</CFR>
```
*  [group](#elt-group-3)

#### Documentation (element)
**Units:** none
**Min:** 0
**Max:** 1


Base case fatality rate for non-malaria fevers (probability of
death from a fever requiring antibiotic treatment given that no
antibiotic treatment is received, per age-group).

### Attributes
#### interpolation
```xml
interpolation=("none" or "linear")
```
**Units:** none

**Default value:** linear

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
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [CFR](schema-27#elt-CFR-2) → [group](#elt-group-3)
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
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [EventScheduler](schema-27#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [TreatmentEfficacy](#elt-TreatmentEfficacy)
```xml
<TreatmentEfficacy>
    double
</TreatmentEfficacy>
```
#### Documentation (element)
**Units:** none
**Min:** 0
**Max:** 1


Probability that treatment would prevent a death (i.e. CFR is
multiplied by one minus this when treatment occurs).

# <a name="elt-drugRegimen"></a> Description of drug regimen
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [drugRegimen](#elt-drugRegimen)
```xml
<drugRegimen
    firstLine=string
    secondLine=string
    inpatient=string
  />
```
#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-initialACR"></a> Initial cure rate
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR)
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
**Units:** Proportion
**Min:** 0
**Max:** 1


Initial cure rate

# <a name="elt-CQ"></a> Chloroquine
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [CQ](#elt-CQ)
```xml
<CQ
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements

Chloroquine
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-SP"></a> Sulphadoxine-pyrimethamine
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SP](#elt-SP)
```xml
<SP
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements


Sulphadoxine-pyrimethamine

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-AQ"></a> Amodiaquine
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [AQ](#elt-AQ)
```xml
<AQ
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements

Amodiaquine
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-SPAQ"></a> Sulphadoxine-pyrimethamine/Amodiaquine
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SPAQ](#elt-SPAQ)
```xml
<SPAQ
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements


Sulphadoxine-pyrimethamine/Amodiaquine

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-ACT"></a> ACT
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [ACT](#elt-ACT)
```xml
<ACT
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements


Artemisinine combination therapy

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-QN"></a> QN
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [QN](#elt-QN)
```xml
<QN
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements

Quinine
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-selfTreatment"></a> selfTreatment
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [selfTreatment](#elt-selfTreatment)
```xml
<selfTreatment
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion
**Min:** 0
**Max:** 1


Probability of self-treatment

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-compliance"></a> Adherence to treatment
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [compliance](#elt-compliance)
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
**Units:** Proportion
**Min:** 0
**Max:** 1


Adherence to treatment

# <a name="elt-nonCompliersEffective"></a> Effectiveness of treatment in non-adherent patients
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [nonCompliersEffective](#elt-nonCompliersEffective)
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
**Units:** Proportion
**Min:** 0
**Max:** 1


Effectiveness of treatment of non compliers

# <a name="elt-pSeekOfficialCareUncomplicated1"></a> Probability that a patient with uncomplicated disease seeks official care immediately
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1)
```xml
<pSeekOfficialCareUncomplicated1
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion
**Min:** 0
**Max:** 1


Probability that a patient with newly incident
uncomplicated disease seeks official care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSelfTreatUncomplicated"></a> Probability that a patient with uncomplicated disease self-treats
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)
```xml
<pSelfTreatUncomplicated
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion
**Min:** 0
**Max:** 1


Probability that a patient with uncomplicated
disease self-treats

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSeekOfficialCareUncomplicated2"></a> Probability that a recurring patient seeks official care
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2)
```xml
<pSeekOfficialCareUncomplicated2
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion
**Min:** 0
**Max:** 1


Probability that a patient with recurrence of
uncomplicated disease seeks official care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSeekOfficialCareSevere"></a> Probability that a patient with severe disease obtains appropriate care
→ [scenario](schema-27#elt-scenario) → [healthSystem](schema-27#elt-healthSystem) → [ImmediateOutcomes](schema-27#elt-ImmediateOutcomes) → [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)
```xml
<pSeekOfficialCareSevere
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion
**Min:** 0
**Max:** 1


Probability that a patient with severe disease
obtains appropriate care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-changeEIR"></a> Replacement transmission setting (vector control not enabled)
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [changeEIR](#elt-changeEIR)
```xml
<changeEIR
    eipDuration=int
  >
IN THIS ORDER:
| ( <EIRDaily ... /> )+
</changeEIR>
```
*  [EIRDaily](schema-27#elt-EIRDaily)

#### Documentation (element)
**Units:** List of elements


New description of transmission setting for models without vector control interventions
(included for backward compatibility)

### Attributes
#### Duration of sporogony (days)
```xml
eipDuration=int
```

The duration of sporogony in days
# <a name="elt-importedInfectionsPerThousandHosts"></a> Import infections
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [importedInfectionsPerThousandHosts](#elt-importedInfectionsPerThousandHosts)
```xml
<importedInfectionsPerThousandHosts>
    double
</importedInfectionsPerThousandHosts>
```
#### Documentation (element)
**Units:** Number per 1000 hosts
**Min:** 0


Import infections (as if a mosquito bites a human). Imported via a
Bernoulli trial per host.

# <a name="elt-MDA"></a> Mass Drug Administration
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [MDA](#elt-MDA)
```xml
<MDA
  [ maxAge=double ] DEFAULT VALUE 100
  [ minAge=double ] DEFAULT VALUE 0
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  />
```
#### Documentation (element)
**Units:** List of elements


Description of mass drug deployment in the community.

### Attributes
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
# <a name="elt-vaccinate"></a> Vaccination
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [vaccinate](#elt-vaccinate)
```xml
<vaccinate
  [ maxAge=double ] DEFAULT VALUE 100
  [ minAge=double ] DEFAULT VALUE 0
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ cumulativeWithMaxAge=double ]
  />
```
#### Documentation (element)
**Units:** List of elements


Description of vaccine deployment in the
community

### Attributes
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
# <a name="elt-ITN-2"></a> ITN deployment
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [ITN](#elt-ITN-2)
```xml
<ITN
  [ maxAge=double ] DEFAULT VALUE 100
  [ minAge=double ] DEFAULT VALUE 0
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ cumulativeWithMaxAge=double ]
  />
```
#### Documentation (element)
**Units:** List of elements


Description of ITN deployment in the community

### Attributes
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
# <a name="elt-IRS"></a> IRS deployment
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [IRS](#elt-IRS)
```xml
<IRS
  [ maxAge=double ] DEFAULT VALUE 100
  [ minAge=double ] DEFAULT VALUE 0
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ cumulativeWithMaxAge=double ]
  />
```
#### Documentation (element)
**Units:** List of elements


Description of IRS deployment in the community

### Attributes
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
# <a name="elt-VectorAvailability"></a> Mosquito deterrent
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [VectorAvailability](#elt-VectorAvailability)
```xml
<VectorAvailability
  [ maxAge=double ] DEFAULT VALUE 100
  [ minAge=double ] DEFAULT VALUE 0
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ cumulativeWithMaxAge=double ]
  />
```
#### Documentation (element)
**Units:** List of elements


Description of a mosquito deterrent deployment in the community

### Attributes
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
# <a name="elt-ipti-2"></a> IPTi deployment
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [ipti](#elt-ipti-2)
```xml
<ipti
  [ maxAge=double ] DEFAULT VALUE 100
  [ minAge=double ] DEFAULT VALUE 0
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ cumulativeWithMaxAge=double ]
  />
```
#### Documentation (element)
**Units:** List of elements


List of age groups for IPTi distribution

### Attributes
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
# <a name="elt-immuneSuppression"></a> Immune suppression deployment
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [immuneSuppression](#elt-immuneSuppression)
```xml
<immuneSuppression
  [ maxAge=double ] DEFAULT VALUE 100
  [ minAge=double ] DEFAULT VALUE 0
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  />
```
#### Documentation (element)
**Units:** List of elements


Removes all exposure-related immunity gained over time by hosts
without removing infections.

Hypothetical, but potentially useful to simulate scenarios with
unprotected humans.

### Attributes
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
# <a name="elt-insertR_0Case"></a> Insert R_0 case
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [insertR_0Case](#elt-insertR_0Case)
```xml
<insertR_0Case/>
```
#### Documentation (element)
**Units:** List of elements


Used to simulate R_0. First, infections should be eliminated,
immunity removed, and the population given an effective transmission-
blocking vaccine (not done by this intervention). Then this
intervention may be used to: pick one human, infect him, administer
a fully effective Preerythrocytic vaccine and remove
transmission-blocking vaccine effect on this human. Thus only this
one human will be a source of infections in an unprotected population,
and will not reinfected himself.

# <a name="elt-uninfectVectors"></a> Uninfect vectors
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [uninfectVectors](#elt-uninfectVectors)
```xml
<uninfectVectors/>
```
#### Documentation (element)
**Units:** List of elements


Removes all infections from mosquitoes -- resulting in zero EIR to
humans, until such time that mosquitoes are re-infected and become
infectious. Only effectious in dynamic EIR mode (when changeEIR was
not used).

Hypothetical, but potentially useful to simulate a setting starting
from no infections, but with enough mosquitoes to reach a set
equilibrium of exposure.

# <a name="elt-larviciding"></a> Simple larviciding intervention
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [larviciding](#elt-larviciding)
```xml
<larviciding>
IN THIS ORDER:
| ( <anopheles ... /> )+
</larviciding>
```
*  [anopheles](#elt-anopheles-2)

#### Documentation (element)
**Units:** List of elements


Simple larviciding intervention description.

# <a name="elt-anopheles-2"></a> anopheles
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [larviciding](#elt-larviciding) → [anopheles](#elt-anopheles-2)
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
# <a name="elt-cohort-2"></a> Mass Cohort Selection
→ [scenario](schema-27#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [cohort](#elt-cohort-2)
```xml
<cohort
  [ maxAge=double ] DEFAULT VALUE 100
  [ minAge=double ] DEFAULT VALUE 0
    coverage=double
  [ cohort=boolean ] DEFAULT VALUE false
  [ cumulativeWithMaxAge=double ]
  />
```
#### Documentation (element)
**Units:** List of elements


Description of mass cohort selection.

### Attributes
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
