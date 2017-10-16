# Generated schema 38 documentation (human)
This page is automatically generated from the following schema file: `scenario_38.xsd`.
I recommend against editing it because edits will likely be lost later.

Key:
```
  abc           required (one)
[ def ]         optional (zero or one)
( ghi )*        any number (zero or more)
( jkl )+        at least one
( mno ){2,inf}  two or more occurrences
```
# <a name="elt-multiple"></a> multiple
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [multiple](#elt-multiple)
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
*  [caseType](schema-38-intervs#elt-caseType)
*  [diagnostic](schema-38-intervs#elt-diagnostic-2)
*  [random](schema-38-intervs#elt-random-2)
*  [age](schema-38-intervs#elt-age-3)
*  [treatPKPD](schema-38-intervs#elt-treatPKPD-2)
*  [treatSimple](schema-38-intervs#elt-treatSimple-2)
*  [deploy](schema-38-intervs#elt-deploy-2)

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
# <a name="elt-caseType-2"></a> caseType
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [caseType](#elt-caseType-2)
```xml
<caseType
  [ name=string ]
  >
IN ANY ORDER:
|   <firstLine ... /> 
|   <secondLine ... /> 
</caseType>
```
*  [firstLine](schema-38-intervs#elt-firstLine)
*  [secondLine](schema-38-intervs#elt-secondLine)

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
# <a name="elt-diagnostic"></a> diagnostic
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [diagnostic](#elt-diagnostic)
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
*  [positive](schema-38-intervs#elt-positive)
*  [negative](schema-38-intervs#elt-negative)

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
# <a name="elt-random"></a> random
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [random](#elt-random)
```xml
<random
  [ name=string ]
  >
IN THIS ORDER:
| ( <outcome ... /> )+
</random>
```
*  [outcome](schema-38-intervs#elt-outcome)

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
# <a name="elt-age"></a> age
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [age](#elt-age)
```xml
<age
  [ name=string ]
  >
IN THIS ORDER:
| ( <age ... /> )+
</age>
```
*  [age](schema-38-intervs#elt-age-2)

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
# <a name="elt-noTreatment"></a> noTreatment
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [noTreatment](#elt-noTreatment)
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
# <a name="elt-treatFailure"></a> treatFailure
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [treatFailure](#elt-treatFailure)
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
# <a name="elt-treatPKPD"></a> treatPKPD
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [treatPKPD](#elt-treatPKPD)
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
# <a name="elt-treatSimple"></a> treatSimple
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [treatSimple](#elt-treatSimple)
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
# <a name="elt-deploy"></a> deploy
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree) → [deploy](#elt-deploy)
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
# <a name="elt-human"></a> Human-specific interventions
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2)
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
*  [screen](#elt-screen)
*  [treatSimple](#elt-treatSimple-3)
*  [treatPKPD](#elt-treatPKPD-3)
*  [decisionTree](#elt-decisionTree)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen)
```xml
<screen
    diagnostic=string
  >
IN THIS ORDER:
| ( <positive ... /> )*
| ( <negative ... /> )*
</screen>
```
*  [positive](#elt-positive-2)
*  [negative](#elt-negative-2)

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
# <a name="elt-positive-2"></a> positive
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [positive](#elt-positive-2)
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
# <a name="elt-negative-2"></a> negative
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [negative](#elt-negative-2)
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
# <a name="elt-treatSimple-3"></a> treatSimple
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [treatSimple](#elt-treatSimple-3)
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
# <a name="elt-treatPKPD-3"></a> treatPKPD
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [treatPKPD](#elt-treatPKPD-3)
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
# <a name="elt-decisionTree"></a> decisionTree
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [decisionTree](#elt-decisionTree)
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
*  [multiple](#elt-multiple)
*  [caseType](#elt-caseType-2)
*  [diagnostic](#elt-diagnostic)
*  [random](#elt-random)
*  [age](#elt-age)
*  [noTreatment](#elt-noTreatment)
*  [treatFailure](#elt-treatFailure)
*  [treatPKPD](#elt-treatPKPD)
*  [treatSimple](#elt-treatSimple)
*  [deploy](#elt-deploy)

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
# <a name="elt-PEV"></a> Vaccines
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [decay](#elt-decay-4)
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
# <a name="elt-efficacyB"></a> Variance parameter for vaccine efficacy
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [efficacyB](#elt-efficacyB)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [initialEfficacy](#elt-initialEfficacy)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [BSV](#elt-BSV)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [TBV](#elt-TBV)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [usage](#elt-usage)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [holeRate](#elt-holeRate)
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
# <a name="elt-ripRate"></a> Rate at which holes are enlarged
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [ripRate](#elt-ripRate)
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
# <a name="elt-ripFactor"></a> Rip factor
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [ripFactor](#elt-ripFactor)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [initialInsecticide](#elt-initialInsecticide)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [insecticideDecay](#elt-insecticideDecay)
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
# <a name="elt-attritionOfNets"></a> Attrition of nets
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [attritionOfNets](#elt-attritionOfNets)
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
# <a name="elt-anophelesParams"></a> anophelesParams
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams)
```xml
<anophelesParams
    mosquito=string
  [ propActive=double ] DEFAULT VALUE 1
  >
IN THIS ORDER:
| [ <holeIndexMax ... /> ]
| EXACTLY ONE OF:
| |   <deterrency ... /> 
| |   <twoStageDeterrency ... /> 
| EXACTLY ONE OF:
| |   <preprandialKillingEffect ... /> 
| |   <preprandialKillingEffectLogit ... /> 
| EXACTLY ONE OF:
| |   <postprandialKillingEffect ... /> 
| |   <postprandialKillingEffectLogit ... /> 
| EXACTLY ONE OF:
| | [ <fecundityReduction ... /> ]
| | [ <fecundityReductionLogit ... /> ]
</anophelesParams>
```
*  [holeIndexMax](#elt-holeIndexMax)
*  [deterrency](#elt-deterrency)
*  [twoStageDeterrency](#elt-twoStageDeterrency)
*  [preprandialKillingEffect](#elt-preprandialKillingEffect)
*  [preprandialKillingEffectLogit](#elt-preprandialKillingEffectLogit)
*  [postprandialKillingEffect](#elt-postprandialKillingEffect)
*  [postprandialKillingEffectLogit](#elt-postprandialKillingEffectLogit)
*  [fecundityReduction](#elt-fecundityReduction)
*  [fecundityReductionLogit](#elt-fecundityReductionLogit)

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
# <a name="elt-holeIndexMax"></a> maximum of holed surface area that has an effect (comparable to no net)
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [holeIndexMax](#elt-holeIndexMax)
```xml
<holeIndexMax
    value=double
  />
```
#### Documentation (element)
**Units:** in same unit as holeIndex


Used by logit attacking and killing models only, holeIndexMax
is a user defined maximum hole index (typically, the total surface area of a net).

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-deterrency"></a> Relative attractiveness
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [deterrency](#elt-deterrency)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency)
```xml
<twoStageDeterrency>
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <entering ... /> 
| |   <enteringLogit ... /> 
| EXACTLY ONE OF:
| |   <attacking ... /> 
| |   <attackingLogit ... /> 
</twoStageDeterrency>
```
*  [entering](#elt-entering)
*  [enteringLogit](#elt-enteringLogit)
*  [attacking](#elt-attacking)
*  [attackingLogit](#elt-attackingLogit)

#### Documentation (element)
**Units:** dimensionless


Effect of net on attractiveness of humans to mosquitoes relative to
an unprotected adult human. Parameterisations should take into
account that mosquitoes do not always bite indoors.

This deterrency model multiplies human attractiveness by
pEnt×pAtt.

# <a name="elt-entering"></a> Deterrency: entering
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [entering](#elt-entering)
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

# <a name="elt-enteringLogit"></a> Deterrency: entering (logit model)
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [enteringLogit](#elt-enteringLogit)
```xml
<enteringLogit
    baseFactor=double
    insecticideFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless


pEnt represents the relative probability of entering due to insecticide
in the hut:
pEnt = exp(logit.pEnt) / (exp(logit.pEnt) + 1)
logit.pEnt = B + P * p
where B is the basefactor (without net); P is insecticide factor, and
p = log(insecticideContent+1).
Without a net, probability of entering a house is
pEnt0 = exp(logit.pEnt0) / (exp(logit.pEnt0) + 1)
logit.pEnt0 = B
Entering of mosquitoes is adjusted via multiplication by pEnt / pEnt0.
To keep this in the range [0,1], we (normally) require that
pEnt ≤ pEnt0
and thus P ≤ 0 and give a warning if this is not fulfilled.

### Attributes
#### Base factor
```xml
baseFactor=double
```
**Units:** none


See parent element documentation
#### Insecticide factor
```xml
insecticideFactor=double
```
**Units:** none


See parent element documentation
# <a name="elt-attacking"></a> Deterrency: attacking
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [attacking](#elt-attacking)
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


pAtt represents the relative probability of attacking a human after
entering a house due to ITNs (i.e. of feeding/dying vs. flying off):
pAtt = B + H×h + P×p + I×h×p
where B is the base (without net) probability; H, P and I are the hole,
insecticide and interaction factors respectively,
h=exp(-holeIndex × holeScalingFactor)
and
p=1 - exp(-insecticideContent × insecticideScalingFactor).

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

# <a name="elt-attackingLogit"></a> Deterrency: attacking (logit model)
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [attackingLogit](#elt-attackingLogit)
```xml
<attackingLogit
    baseFactor=double
    insecticideFactor=double
    holeFactor=double
    interactionFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless


pAtt represents the relative probability of attacking a human
after entering a house due to ITNs (i.e. of feeding/dying vs.
flying off):
pAtt = exp(logit.pAtt) / (exp(logit.pAtt) + 1)
logit.pAtt = B + H×min(h, hMax) + P×p + I×min(h, hMax)×p
where B is the base factor (without net); H, P and
I are the hole, insecticide and interaction factors
respectively, and:
h = log(holeIndex + 1)
p = log(insecticideContent + 1)
Without a net, probability of attacking a human
after entering a house is
pAtt0 = exp(logit.pAtt0) / (exp(logit.pAtt0) + 1)
logit.pAtt0 = B + H×hMax
where hMax=log(holeIndexMax + 1) and holeIndexMax is a user defined
maximum hole index (typically, the total surface area of a net).
Attacking of mosquitoes is adjusted via multiplication by pAtt / pAtt0.
This may be larger and smaller than 1 (but will not be negative).
By definition (through the logit transformation) pAtt0 > 0.  

### Attributes
#### Base factor
```xml
baseFactor=double
```
**Units:** dimensionless


Logit of the probability (e.g. of death, of entry, of attacking) without intervention.
#### Insecticide factor
```xml
insecticideFactor=double
```
**Units:** none


Coefficient of log(insecticide content+1) in a generalized linear model with logit link
function.
#### Hole factor
```xml
holeFactor=double
```
**Units:** none


Coefficient of log(total holed surface area (in cm2) +1) in a generalized linear model
with logit link function.
#### Interaction factor
```xml
interactionFactor=double
```
**Units:** none


Coefficient of the interaction term of log(total holed surface area (in cm2) +1) with
log(insecticide content+1) in a generalized linear model with logit link function.
# <a name="elt-preprandialKillingEffect"></a> Pre-prandial killing effect
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [preprandialKillingEffect](#elt-preprandialKillingEffect)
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

# <a name="elt-preprandialKillingEffectLogit"></a> Pre-prandial killing effect (logit)
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [preprandialKillingEffectLogit](#elt-preprandialKillingEffectLogit)
```xml
<preprandialKillingEffectLogit
    baseFactor=double
    insecticideFactor=double
    holeFactor=double
    interactionFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


Effect of net on survival mosquitoes as they seek to bite a human
after choosing that human, relative to the same person not
sleeping under a net.                 
Killing proportion is calculated as 
K=exp(logit.K)/(exp(logit.K)+1)
logit.K = B + H×min(h,hMax) + P×p + I×min(h,hMax)×p
where B is the basefactor (without net),
H, P and I are the hole, insecticide and interaction factors
respectively, h=log(holeIndex+1) and
p=log(insecticideContent+1).
Without a net, the killing proportion
K0=exp(logit.K0)/(exp(logit.K0)+1)
logit.K0 = B + H×hMax
where hMax=log(holeIndexMax+1) and holeIndexMax is a user defined maximum hole index (typically, the total surface area of a net).
Survival of mosquitoes is adjusted via multiplication by (1−K) / (1−K0).
To keep this in the range [0,1], we require that K ≥ K0. We enforce that P ≥ 0 (It would not make sense biologically if P were negative) and P+I*hMax ≥ 0 and H ≤ 0 and holeIndex ≤ holeIndexMax and give a warning if these conditions are not fulfilled.

### Attributes
#### Base factor
```xml
baseFactor=double
```
**Units:** dimensionless


Logit of the probability (e.g. of death, of entry, of attacking) without intervention.
#### Insecticide factor
```xml
insecticideFactor=double
```
**Units:** none


Coefficient of log(insecticide content+1) in a generalized linear model with logit link
function.
#### Hole factor
```xml
holeFactor=double
```
**Units:** none


Coefficient of log(total holed surface area (in cm2) +1) in a generalized linear model
with logit link function.
#### Interaction factor
```xml
interactionFactor=double
```
**Units:** none


Coefficient of the interaction term of log(total holed surface area (in cm2) +1) with
log(insecticide content+1) in a generalized linear model with logit link function.
# <a name="elt-postprandialKillingEffect"></a> Post-prandial killing effect
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [postprandialKillingEffect](#elt-postprandialKillingEffect)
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

# <a name="elt-postprandialKillingEffectLogit"></a> Post-prandial killing effect (logit)
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [postprandialKillingEffectLogit](#elt-postprandialKillingEffectLogit)
```xml
<postprandialKillingEffectLogit
    baseFactor=double
    insecticideFactor=double
    holeFactor=double
    interactionFactor=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


Effect of net on survival mosquitoes as they seek to escape from
a human host and rest after a blood meal, relative to the same
person not sleeping under a net.
Killing proportion is calculated as 
K=exp(logit.K)/(exp(logit.K)+1)
logit.K = B + H×min(h,hMax) + P×p + I×min(h,hMax)×p
where B is the basefactor (without net),
H, P and I are the hole, insecticide and interaction factors
respectively, h=log(holeIndex+1) and
p=log(insecticideContent+1).
Without a net, the killing proportion
K0=exp(logit.K0)/(exp(logit.K0)+1)
logit.K0 = B + H×hMax
where hMax=log(holeIndexMax+1) and holeIndexMax is a user defined maximum hole index (typically, the total surface area of a net).
Survival of mosquitoes is adjusted via multiplication by (1−K) / (1−K0).
To keep this in the range [0,1], we require that K ≥ K0. We enforce that P ≥ 0 (It would not make sense biologically if P were negative) and P+I*hMax ≥ 0 and H ≤ 0 and holeIndex ≤ holeIndexMax and give a warning if these conditions are not fulfilled.

### Attributes
#### Base factor
```xml
baseFactor=double
```
**Units:** dimensionless


Logit of the probability (e.g. of death, of entry, of attacking) without intervention.
#### Insecticide factor
```xml
insecticideFactor=double
```
**Units:** none


Coefficient of log(insecticide content+1) in a generalized linear model with logit link
function.
#### Hole factor
```xml
holeFactor=double
```
**Units:** none


Coefficient of log(total holed surface area (in cm2) +1) in a generalized linear model
with logit link function.
#### Interaction factor
```xml
interactionFactor=double
```
**Units:** none


Coefficient of the interaction term of log(total holed surface area (in cm2) +1) with
log(insecticide content+1) in a generalized linear model with logit link function.
# <a name="elt-fecundityReduction"></a> Fecundity reduction
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [fecundityReduction](#elt-fecundityReduction)
```xml
<fecundityReduction
    insecticideFactor=double
    insecticideScalingFactor=double
    holeFactor=double
    interactionFactor=double
    holeScalingFactor=double
    baseFactor=double
  />
```
#### Documentation (element)

Effect of net on fertility of mosquitoes who survive feeding
on a protected human, relative to an unprotected human.

Fertility (number of eggs laid) is multiplied by (1-K) / (1-B),
similar to killing effects. This is not allowed to be greater than 1.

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

# <a name="elt-fecundityReductionLogit"></a> Fecundity reduction (logit)
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [fecundityReductionLogit](#elt-fecundityReductionLogit)
```xml
<fecundityReductionLogit
    baseFactor=double
    insecticideFactor=double
    holeFactor=double
    interactionFactor=double
  />
```
#### Documentation (element)

Effect of net on fertility of mosquitoes who survive feeding
on a protected human, relative to an unprotected human.

Fertility (number of eggs laid) is multiplied by (1-K) / (1-K0),
similar to killing effects. This is not allowed to be greater than 1.

### Attributes
#### Base factor
```xml
baseFactor=double
```
**Units:** dimensionless


Logit of the probability (e.g. of death, of entry, of attacking) without intervention.
#### Insecticide factor
```xml
insecticideFactor=double
```
**Units:** none


Coefficient of log(insecticide content+1) in a generalized linear model with logit link
function.
#### Hole factor
```xml
holeFactor=double
```
**Units:** none


Coefficient of log(total holed surface area (in cm2) +1) in a generalized linear model
with logit link function.
#### Interaction factor
```xml
interactionFactor=double
```
**Units:** none


Coefficient of the interaction term of log(total holed surface area (in cm2) +1) with
log(insecticide content+1) in a generalized linear model with logit link function.
# <a name="elt-IRS"></a> Indoor residual spraying
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS)
```xml
<IRS>
IN THIS ORDER:
| [ <usage ... /> ]
|   <initialInsecticide ... /> 
|   <insecticideDecay ... /> 
| ( <anophelesParams ... /> )+
</IRS>
```
*  [usage](#elt-usage-2)
*  [initialInsecticide](#elt-initialInsecticide-2)
*  [insecticideDecay](#elt-insecticideDecay-2)
*  [anophelesParams](#elt-anophelesParams-2)

#### Documentation (element)

Description of indoor residual spraying interventions.

#### Documentation (type)

Description of effect for the more complex and probably more realistic
Briet model: IRS has three effects, whos strength is calculated as a
function of surviving insecticide content.

# <a name="elt-usage-2"></a> Proportion of Indoor residual spraying (IRS) interventions
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [usage](#elt-usage-2)
```xml
<usage
    value=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


Usage of Indoor residual spraying (IRS) interventions, from 0 to 1.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-initialInsecticide-2"></a> Initial insecticide
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [initialInsecticide](#elt-initialInsecticide-2)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [insecticideDecay](#elt-insecticideDecay-2)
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
# <a name="elt-anophelesParams-2"></a> Per-mosquito species parameters
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2)
```xml
<anophelesParams
    mosquito=string
  [ propActive=double ] DEFAULT VALUE 1
  >
IN THIS ORDER:
|   <deterrency ... /> 
|   <preprandialKillingEffect ... /> 
|   <postprandialKillingEffect ... /> 
| [ <fecundityReduction ... /> ]
</anophelesParams>
```
*  [deterrency](#elt-deterrency-2)
*  [preprandialKillingEffect](#elt-preprandialKillingEffect-2)
*  [postprandialKillingEffect](#elt-postprandialKillingEffect-2)
*  [fecundityReduction](#elt-fecundityReduction-2)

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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [deterrency](#elt-deterrency-2)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [preprandialKillingEffect](#elt-preprandialKillingEffect-2)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [postprandialKillingEffect](#elt-postprandialKillingEffect-2)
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

# <a name="elt-fecundityReduction-2"></a> Fecundity reduction
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [fecundityReduction](#elt-fecundityReduction-2)
```xml
<fecundityReduction
    insecticideFactor=double
    insecticideScalingFactor=double
    baseFactor=double
  />
```
#### Documentation (element)

Effect of IRS on fertility mosquitoes after successfully feeding on
a human host, relative to an unproteced human. Parameterisations should take
into account that mosquitoes do not always bite indoors.

First, we calculate K = B + P×p where B is the
base (without protection) probability of death, and P is the
insecticide factor,
p=1−exp(-insecticideContent×insecticideScalingFactor).

Fecundity is multiplied by (1−K) / (1−B). It is not allowed to be greater than 1.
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI)
```xml
<GVI>
IN THIS ORDER:
| [ <usage ... /> ]
|   <decay ... /> 
| ( <anophelesParams ... /> )+
</GVI>
```
*  [usage](#elt-usage-3)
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

# <a name="elt-usage-3"></a> Proportion of generic vector interventions
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [usage](#elt-usage-3)
```xml
<usage
    value=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


Usage of Generic vector interventions, from 0 to 1.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-decay-5"></a> Decay
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [decay](#elt-decay-5)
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
# <a name="elt-anophelesParams-3"></a> Per-mosquito species parameters
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3)
```xml
<anophelesParams
    mosquito=string
  [ propActive=double ] DEFAULT VALUE 1
  >
IN THIS ORDER:
| [ <deterrency ... /> ]
| [ <preprandialKillingEffect ... /> ]
| [ <postprandialKillingEffect ... /> ]
| [ <fecundityReduction ... /> ]
</anophelesParams>
```
*  [deterrency](#elt-deterrency-3)
*  [preprandialKillingEffect](#elt-preprandialKillingEffect-3)
*  [postprandialKillingEffect](#elt-postprandialKillingEffect-3)
*  [fecundityReduction](#elt-fecundityReduction-3)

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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [deterrency](#elt-deterrency-3)
```xml
<deterrency
    value=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


Effect of intervention on attractiveness of humans to mosquitoes relative to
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [preprandialKillingEffect](#elt-preprandialKillingEffect-3)
```xml
<preprandialKillingEffect
    value=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


Effect of intervention on survival of mosquitoes as they seek to bite a human
after choosing that human, relative to the same person not
protected by the intervention. Parameterisations should take into account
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [postprandialKillingEffect](#elt-postprandialKillingEffect-3)
```xml
<postprandialKillingEffect
    value=double
  />
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0
**Max:** 1


Effect of intervention on survival of mosquitoes as they seek to escape from
a human host and rest after a blood meal, relative to the same
person not protected by the intervention. Parameterisations should take
into account that mosquitoes do not always bite indoors.

Killing proportion is this factor multiplied by survival of effect.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-fecundityReduction-3"></a> Fecundity reduction effect
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [fecundityReduction](#elt-fecundityReduction-3)
```xml
<fecundityReduction
    value=double
  />
```
#### Documentation (element)
**Min:** 0


Effect of intervention on fertility mosquitoes after successfully feeding on
a human host, relative to an unproteced human. Parameterisations should take
into account that mosquitoes do not always bite indoors.

Fertility is multiplied by 1 - (fecundityReduction * decay).

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-recruitmentOnly"></a> Recruitment only
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [recruitmentOnly](#elt-recruitmentOnly)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [clearImmunity](#elt-clearImmunity)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [subPopRemoval](#elt-subPopRemoval)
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
# <a name="elt-deployment"></a> Deployment
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment)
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
*  [component](#elt-component-3)
*  [condition](#elt-condition)
*  [continuous](#elt-continuous-2)
*  [timed](#elt-timed-4)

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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [component](#elt-component-3)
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
# <a name="elt-condition"></a> Condition
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [condition](#elt-condition)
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

Minimum value. If specified, the measured variable must be greater than 
or equal to this value for the condition to be satisfied.
#### Maximum value
```xml
maxValue=double
```

Maximum value. If specified, the measured variable must be less than or
equal to this value for the condition to be satisfied.
#### Initial state
```xml
initialState=boolean
```

Whether this condition is considered true or false before updated by a survey.
# <a name="elt-continuous-2"></a> Age-based (continuous) deployment
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2)
```xml
<continuous>
IN THIS ORDER:
| [ <restrictToSubPop ... /> ]
| ( <deploy ... /> )+
</continuous>
```
*  [restrictToSubPop](#elt-restrictToSubPop)
*  [deploy](#elt-deploy-6)

#### Documentation (element)
List of ages at which deployment takes place
(through EPI, post-natal and school-based programmes, etc.).

A sub-population restriction may be added as a property of the
list of continuous deployments.

# <a name="elt-restrictToSubPop"></a> restrictToSubPop
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2) → [restrictToSubPop](#elt-restrictToSubPop)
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
# <a name="elt-deploy-6"></a> deploy
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2) → [deploy](#elt-deploy-6)
```xml
<deploy
    coverage=double
  [ vaccMinPrevDoses=int ]
  [ vaccMaxCumDoses=int ]
    targetAgeYrs=double
  [ begin=string ]
  [ end=string ]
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
# <a name="elt-timed-4"></a> Mass (timed) deployment
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-4)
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
*  [deploy](#elt-deploy-7)

#### Documentation (element)

List of timed deployments of the intervention (that is, of
deployment campaigns).

Cumulative deployment mode can be specified for all deployments in a timed list.
To allow multiple cumulative deployment descriptions, the entire timed list
may be repeated.

# <a name="elt-restrictToSubPop-2"></a> restrictToSubPop
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-4) → [restrictToSubPop](#elt-restrictToSubPop-2)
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
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-4) → [cumulativeCoverage](#elt-cumulativeCoverage)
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
# <a name="elt-deploy-7"></a> deploy
→ [scenario](schema-38#elt-scenario) → [interventions](schema-38-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-4) → [deploy](#elt-deploy-7)
```xml
<deploy
    coverage=double
  [ vaccMinPrevDoses=int ]
  [ vaccMaxCumDoses=int ]
    time=string
  [ maxAge=double ]
  [ minAge=double ] DEFAULT VALUE 0
  [ repeatStep=string ]
  [ repeatEnd=string ]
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
# <a name="elt-human-2"></a> human
→ [scenario](schema-38#elt-scenario) → [model](schema-38#elt-model) → [human](#elt-human-2)
```xml
<human>
IN THIS ORDER:
|   <availabilityToMosquitoes ... /> 
| [ <weight ... /> ]
</human>
```
*  [availabilityToMosquitoes](#elt-availabilityToMosquitoes)
*  [weight](#elt-weight)

#### Documentation (type)

Parameters of host models.

# <a name="elt-availabilityToMosquitoes"></a> Availability to mosquitoes
→ [scenario](schema-38#elt-scenario) → [model](schema-38#elt-model) → [human](#elt-human-2) → [availabilityToMosquitoes](#elt-availabilityToMosquitoes)
```xml
<availabilityToMosquitoes
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</availabilityToMosquitoes>
```
*  [group](schema-38-intervs#elt-group-3)

#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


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
# <a name="elt-weight"></a> Weight
→ [scenario](schema-38#elt-scenario) → [model](schema-38#elt-model) → [human](#elt-human-2) → [weight](#elt-weight)
```xml
<weight
  [ interpolation=("none" or "linear") ]
    multStdDev=double
  >
IN THIS ORDER:
| ( <group ... /> )+
</weight>
```
*  [group](schema-38-intervs#elt-group-3)

#### Documentation (element)
**Units:** kg
**Min:** 0


By age group data on human weight (mass).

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
