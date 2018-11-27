# Generated schema 32 documentation (human)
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
# <a name="elt-decisions"></a> decisions
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [decisions](#elt-decisions)
```xml
<decisions>
IN THIS ORDER:
| ( <decision ... /> )*
</decisions>
```
*  [decision](schema-32-intervs#elt-decision)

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

# <a name="elt-treatments"></a> treatments
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D) → [treatments](#elt-treatments)
```xml
<treatments>
IN THIS ORDER:
| ( <treatment ... /> )*
</treatments>
```
*  [treatment](schema-32-intervs#elt-treatment)

#### Documentation (type)

A list of drug treatment tables. Each should have a name corresponding to
one of the "drug" decision's values.

# <a name="elt-deploy"></a> deploy
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [positive](#elt-positive) → [deploy](#elt-deploy)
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
*  [component](schema-32-intervs#elt-component)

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
# <a name="elt-human"></a> Human-specific interventions
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [diagnostic](#elt-diagnostic)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [diagnostic](#elt-diagnostic) → [deterministic](#elt-deterministic)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [diagnostic](#elt-diagnostic) → [stochastic](#elt-stochastic)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [positive](#elt-positive)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [screen](#elt-screen) → [negative](#elt-negative)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA](#elt-MDA)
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
more flexible model of deployment decisions are available; see MDA1D.

The model of action of this intervention is to select one option from a
list of treatment options (randomly when multiple are available) then
carry out the treatment option's actions (which may be to do nothing).

# <a name="elt-effects"></a> Treatment options
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA](#elt-MDA) → [effects](#elt-effects)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA](#elt-MDA) → [effects](#elt-effects) → [option](#elt-option-2)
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
*  [clearInfections](schema-32-intervs#elt-clearInfections)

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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [MDA1D](#elt-MDA1D)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [decay](#elt-decay-4)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [efficacyB](#elt-efficacyB)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [PEV](#elt-PEV) → [initialEfficacy](#elt-initialEfficacy)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [BSV](#elt-BSV)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [TBV](#elt-TBV)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [usage](#elt-usage)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [holeRate](#elt-holeRate)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [ripRate](#elt-ripRate)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [ripFactor](#elt-ripFactor)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [initialInsecticide](#elt-initialInsecticide)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [insecticideDecay](#elt-insecticideDecay)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [attritionOfNets](#elt-attritionOfNets)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [deterrency](#elt-deterrency)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [entering](#elt-entering)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [twoStageDeterrency](#elt-twoStageDeterrency) → [attacking](#elt-attacking)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [preprandialKillingEffect](#elt-preprandialKillingEffect)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [ITN](#elt-ITN) → [anophelesParams](#elt-anophelesParams) → [postprandialKillingEffect](#elt-postprandialKillingEffect)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [initialInsecticide](#elt-initialInsecticide-2)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [insecticideDecay](#elt-insecticideDecay-2)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [deterrency](#elt-deterrency-2)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [preprandialKillingEffect](#elt-preprandialKillingEffect-2)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [IRS](#elt-IRS) → [anophelesParams](#elt-anophelesParams-2) → [postprandialKillingEffect](#elt-postprandialKillingEffect-2)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [decay](#elt-decay-5)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [deterrency](#elt-deterrency-3)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [preprandialKillingEffect](#elt-preprandialKillingEffect-3)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [GVI](#elt-GVI) → [anophelesParams](#elt-anophelesParams-3) → [postprandialKillingEffect](#elt-postprandialKillingEffect-3)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [recruitmentOnly](#elt-recruitmentOnly)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [clearImmunity](#elt-clearImmunity)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [component](#elt-component-2) → [subPopRemoval](#elt-subPopRemoval)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [component](#elt-component-3)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2) → [restrictToSubPop](#elt-restrictToSubPop)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [continuous](#elt-continuous-2) → [deploy](#elt-deploy-3)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3) → [restrictToSubPop](#elt-restrictToSubPop-2)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3) → [cumulativeCoverage](#elt-cumulativeCoverage)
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
→ [scenario](schema-32#elt-scenario) → [interventions](schema-32-intervs#elt-interventions) → [human](#elt-human) → [deployment](#elt-deployment) → [timed](#elt-timed-3) → [deploy](#elt-deploy-4)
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
# <a name="elt-human-2"></a> human
→ [scenario](schema-32#elt-scenario) → [model](schema-32#elt-model) → [human](#elt-human-2)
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
→ [scenario](schema-32#elt-scenario) → [model](schema-32#elt-model) → [human](#elt-human-2) → [availabilityToMosquitoes](#elt-availabilityToMosquitoes)
```xml
<availabilityToMosquitoes
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</availabilityToMosquitoes>
```
*  [group](schema-32-intervs#elt-group-3)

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
→ [scenario](schema-32#elt-scenario) → [model](schema-32#elt-model) → [human](#elt-human-2) → [weight](#elt-weight)
```xml
<weight
  [ interpolation=("none" or "linear") ]
    multStdDev=double
  >
IN THIS ORDER:
| ( <group ... /> )+
</weight>
```
*  [group](schema-32-intervs#elt-group-3)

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
