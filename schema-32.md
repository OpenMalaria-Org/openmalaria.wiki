# Generated schema 32 documentation 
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
# <a name="elt-scenario"></a> Scenario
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
*  [demography](#elt-demography)
*  [monitoring](#elt-monitoring)
*  [interventions](schema-32-intervs#elt-interventions)
*  [healthSystem](#elt-healthSystem)
*  [entomology](#elt-entomology)
*  [pharmacology](#elt-pharmacology)
*  [model](#elt-model)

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
# <a name="elt-demography"></a> Human age distribution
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
*  [ageGroup](#elt-ageGroup)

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
# <a name="elt-ageGroup"></a> Age groups
→ [scenario](#elt-scenario) → [demography](#elt-demography) → [ageGroup](#elt-ageGroup)
```xml
<ageGroup
    lowerbound=double
  >
IN THIS ORDER:
| ( <group ... /> )+
</ageGroup>
```
*  [group](#elt-group)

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
# <a name="elt-group"></a> group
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
# <a name="elt-monitoring"></a> Measures to be reported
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
*  [continuous](#elt-continuous)
*  [SurveyOptions](#elt-SurveyOptions)
*  [surveys](#elt-surveys)
*  [ageGroup](#elt-ageGroup-2)
*  [cohorts](#elt-cohorts)

#### Documentation (element)

Description of surveys

### Attributes
#### Name of monitoring information
```xml
name=string
```

Name of monitoring data
# <a name="elt-continuous"></a> continuous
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
*  [option](#elt-option)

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
# <a name="elt-option"></a> option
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
# <a name="elt-SurveyOptions"></a> Name of quantity
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [SurveyOptions](#elt-SurveyOptions)
```xml
<SurveyOptions>
IN THIS ORDER:
| ( <option ... /> )*
</SurveyOptions>
```
*  [option](#elt-option)

#### Documentation (element)

List of all active survey options. See include/Survey.h for a list of
supported outputs. Should also be on the wiki.

# <a name="elt-surveys"></a> Survey times (time steps)
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys)
```xml
<surveys
    detectionLimit=double
  >
IN THIS ORDER:
| ( <surveyTime ... /> )+
</surveys>
```
*  [surveyTime](#elt-surveyTime)

#### Documentation (element)
**Units:** list of elements


List of survey times

### Attributes
#### Detection limit for parasitaemia
```xml
detectionLimit=double
```
**Units:** parasites/microlitre
**Min:** 0


Limit above which a human's infection is reported as patent.
# <a name="elt-surveyTime"></a> Survey time
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys) → [surveyTime](#elt-surveyTime)
```xml
<surveyTime>
    int
</surveyTime>
```
#### Documentation (element)
**Units:** Number
**Min:** 0


Survey time; 0 means just before start of main sim and is a valid survey-point.
Reported data is either from a point-time survey (immediate data) or is collected 
over the previous year(data from previous timesteps-per-year period).
Simulation will end immediately after last survey is taken.

# <a name="elt-ageGroup-2"></a> Age groups
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [ageGroup](#elt-ageGroup-2)
```xml
<ageGroup
    lowerbound=double
  >
IN THIS ORDER:
| ( <group ... /> )+
</ageGroup>
```
*  [group](#elt-group-2)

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
# <a name="elt-group-2"></a> group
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
# <a name="elt-cohorts"></a> Cohorts
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [cohorts](#elt-cohorts)
```xml
<cohorts>
IN THIS ORDER:
| ( <subPop ... /> )+
</cohorts>
```
*  [subPop](#elt-subPop)

#### Documentation (element)

Allows the configuration of multiple cohorts (output segregated
according to membership within specific sub-populations).

If this element is omitted, monitoring surveys cover the entire
simulated human population.

It does not affect the "continuous" outputs (these never take
cohorts into account).

# <a name="elt-subPop"></a> Sub-population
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
# <a name="elt-EventScheduler"></a> EventScheduler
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
*  [uncomplicated](schema-32-intervs#elt-uncomplicated)
*  [complicated](schema-32-intervs#elt-complicated)
*  [ClinicalOutcomes](schema-32-intervs#elt-ClinicalOutcomes)
*  [NonMalariaFevers](schema-32-intervs#elt-NonMalariaFevers)

# <a name="elt-ImmediateOutcomes"></a> ImmediateOutcomes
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
*  [drugRegimen](schema-32-intervs#elt-drugRegimen)
*  [initialACR](schema-32-intervs#elt-initialACR)
*  [compliance](schema-32-intervs#elt-compliance)
*  [nonCompliersEffective](schema-32-intervs#elt-nonCompliersEffective)
*  [treatmentActions](schema-32-intervs#elt-treatmentActions)
*  [pSeekOfficialCareUncomplicated1](schema-32-intervs#elt-pSeekOfficialCareUncomplicated1)
*  [pSelfTreatUncomplicated](schema-32-intervs#elt-pSelfTreatUncomplicated)
*  [pSeekOfficialCareUncomplicated2](schema-32-intervs#elt-pSeekOfficialCareUncomplicated2)
*  [pSeekOfficialCareSevere](schema-32-intervs#elt-pSeekOfficialCareSevere)
*  [primaquine](schema-32-intervs#elt-primaquine)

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
# <a name="elt-CFR-2"></a> Case fatality rate for inpatients
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [CFR](#elt-CFR-2)
```xml
<CFR
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</CFR>
```
*  [group](schema-32-intervs#elt-group-3)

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
# <a name="elt-pSequelaeInpatient"></a> Probabilities of sequelae in inpatients
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSequelaeInpatient](#elt-pSequelaeInpatient)
```xml
<pSequelaeInpatient
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</pSequelaeInpatient>
```
*  [group](schema-32-intervs#elt-group-3)

#### Documentation (element)
**Units:** Dimensionless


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
# <a name="elt-EIRDaily"></a> EIRDaily
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [nonVector](#elt-nonVector) → [EIRDaily](#elt-EIRDaily)
```xml
<EIRDaily
  [ origin=string ]
  >
    double
</EIRDaily>
```
#### Documentation (type)
**Units:** Infectious bites per adult per day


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

# <a name="elt-healthSystem"></a> Health system description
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
*  [EventScheduler](#elt-EventScheduler)
*  [ImmediateOutcomes](#elt-ImmediateOutcomes)
*  [CFR](#elt-CFR-2)
*  [pSequelaeInpatient](#elt-pSequelaeInpatient)

#### Documentation (element)

Description of health system.

#### Documentation (type)

Description of case management system, used to specify the initial model
or a replacement (an intervention). Encompasses case management
data and some other data required to derive case outcomes.

Contains a sub-element describing the particular health-system in use.
Health system data is here defined as data used to decide on a treatment
strategy, given a case requiring treatment.

# <a name="elt-entomology"></a> Transmission and vector bionomics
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
*  [nonVector](#elt-nonVector)
*  [vector](#elt-vector)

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
# <a name="elt-nonVector"></a> Transmission setting (vector control not enabled)
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [nonVector](#elt-nonVector)
```xml
<nonVector
    eipDuration=int
  >
IN THIS ORDER:
| ( <EIRDaily ... /> )+
</nonVector>
```
*  [EIRDaily](#elt-EIRDaily)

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
# <a name="elt-vector"></a> Transmission setting (vector control enabled)
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector)
```xml
<vector>
IN THIS ORDER:
| ( <anopheles ... /> )+
| ( <nonHumanHosts ... /> )*
</vector>
```
*  [anopheles](#elt-anopheles-2)
*  [nonHumanHosts](#elt-nonHumanHosts-2)

#### Documentation (element)
Parameters of the transmission model
# <a name="elt-anopheles-2"></a> anopheles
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
*  [seasonality](#elt-seasonality)
*  [mosq](#elt-mosq)
*  [lifeCycle](#elt-lifeCycle)
*  [simpleMPD](#elt-simpleMPD)
*  [nonHumanHosts](#elt-nonHumanHosts)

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
# <a name="elt-seasonality"></a> Seasonality of transmission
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
*  [fourierSeries](#elt-fourierSeries)
*  [monthlyValues](#elt-monthlyValues)
*  [dailyValues](#elt-dailyValues)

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
# <a name="elt-fourierSeries"></a> Fourier approximation to pre-intervention EIR
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality) → [fourierSeries](#elt-fourierSeries)
```xml
<fourierSeries
    EIRRotateAngle=double
  >
IN THIS ORDER:
| ( <coeffic ... /> )*
</fourierSeries>
```
*  [coeffic](#elt-coeffic)

#### Documentation (element)
**Units:** Infectious bites per adult per day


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
# <a name="elt-coeffic"></a> Pair of Fourier coefficients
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
# <a name="elt-monthlyValues"></a> List of monthly values
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality) → [monthlyValues](#elt-monthlyValues)
```xml
<monthlyValues
    smoothing=("none" or "fourier")
  >
IN THIS ORDER:
| ( <value ... /> ){12,12}
</monthlyValues>
```
*  [value](#elt-value)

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
# <a name="elt-value"></a> Monthly value
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality) → [monthlyValues](#elt-monthlyValues) → [value](#elt-value)
```xml
<value>
    double
</value>
```
#### Documentation (element)
**Units:** (see "seasonality input" parameter)


Monthly value

# <a name="elt-dailyValues"></a> List of daily values
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality) → [dailyValues](#elt-dailyValues)
```xml
<dailyValues>
IN THIS ORDER:
| ( <value ... /> ){365,365}
</dailyValues>
```
*  [value](#elt-value-2)

#### Documentation (element)

Description of seasonality from daily values.

List should contain 365 entries: 1st January to 31st December.

# <a name="elt-value-2"></a> Daily value
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [seasonality](#elt-seasonality) → [dailyValues](#elt-dailyValues) → [value](#elt-value-2)
```xml
<value>
    double
</value>
```
#### Documentation (element)
**Units:** (see "seasonality input" parameter)


Daily value

# <a name="elt-mosq"></a> Mosquito feeding cycle parameters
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
*  [mosqRestDuration](#elt-mosqRestDuration)
*  [extrinsicIncubationPeriod](#elt-extrinsicIncubationPeriod)
*  [mosqLaidEggsSameDayProportion](#elt-mosqLaidEggsSameDayProportion)
*  [mosqSeekingDuration](#elt-mosqSeekingDuration)
*  [mosqSurvivalFeedingCycleProbability](#elt-mosqSurvivalFeedingCycleProbability)
*  [availabilityVariance](#elt-availabilityVariance)
*  [mosqProbBiting](#elt-mosqProbBiting)
*  [mosqProbFindRestSite](#elt-mosqProbFindRestSite)
*  [mosqProbResting](#elt-mosqProbResting)
*  [mosqProbOvipositing](#elt-mosqProbOvipositing)
*  [mosqHumanBloodIndex](#elt-mosqHumanBloodIndex)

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
# <a name="elt-mosqRestDuration"></a> Duration of the resting period of the vector
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqRestDuration](#elt-mosqRestDuration)
```xml
<mosqRestDuration
    value=int
  />
```
#### Documentation (element)
**Units:** Days

name:Duration of the resting period of the vector (days);
### Attributes
#### Input parameter value
```xml
value=int
```

An integer value.
# <a name="elt-extrinsicIncubationPeriod"></a> Extrinsic incubation period
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [extrinsicIncubationPeriod](#elt-extrinsicIncubationPeriod)
```xml
<extrinsicIncubationPeriod
    value=int
  />
```
#### Documentation (element)
**Units:** Days

name:Extrinsic incubation period (days)
### Attributes
#### Input parameter value
```xml
value=int
```

An integer value.
# <a name="elt-mosqLaidEggsSameDayProportion"></a> Proportion of mosquitoes host seeking on same day as ovipositing
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqLaidEggsSameDayProportion](#elt-mosqLaidEggsSameDayProportion)
```xml
<mosqLaidEggsSameDayProportion
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion

Proportion of mosquitoes host seeking on same day as ovipositing
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-mosqSeekingDuration"></a> Duration of the host-seeking period of the vector
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqSeekingDuration](#elt-mosqSeekingDuration)
```xml
<mosqSeekingDuration
    value=double
  />
```
#### Documentation (element)
**Units:** Days

Duration of the host-seeking period of the vector (days)
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-mosqSurvivalFeedingCycleProbability"></a> Probability that the mosquito survives the feeding cycle
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqSurvivalFeedingCycleProbability](#elt-mosqSurvivalFeedingCycleProbability)
```xml
<mosqSurvivalFeedingCycleProbability
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion

Probability that the mosquito survives the feeding cycle
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-availabilityVariance"></a> Variance in human availability rate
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
# <a name="elt-mosqProbBiting"></a> Probability that the mosquito succesfully bites chosen host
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
# <a name="elt-mosqProbFindRestSite"></a> Probability that the mosquito escapes host and finds a resting place after biting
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
# <a name="elt-mosqProbResting"></a> Probability of mosquito successfully resting after finding a resting site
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
# <a name="elt-mosqProbOvipositing"></a> Probability of a mosquito successfully laying eggs given that it has rested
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
# <a name="elt-mosqHumanBloodIndex"></a> Human blood index
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [mosqHumanBloodIndex](#elt-mosqHumanBloodIndex)
```xml
<mosqHumanBloodIndex
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion

The proportion of resting mosquitoes which fed on human blood during the last feed.
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-lifeCycle"></a> Mosquito life cycle parameters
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
*  [eggStage](#elt-eggStage)
*  [larvalStage](#elt-larvalStage)
*  [pupalStage](#elt-pupalStage)
*  [femaleEggsLaidByOviposit](#elt-femaleEggsLaidByOviposit)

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
# <a name="elt-eggStage"></a> Egg stage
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
# <a name="elt-larvalStage"></a> larvalStage
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [lifeCycle](#elt-lifeCycle) → [larvalStage](#elt-larvalStage)
```xml
<larvalStage>
</larvalStage>
```
*  [daily](#elt-daily)

#### Documentation (type)

Parameters for the larval stage of development

#### Documentation (base type)

Parameters associated with a mosquito development stage.

# <a name="elt-daily"></a> Daily development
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
# <a name="elt-pupalStage"></a> Pupal stage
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
# <a name="elt-femaleEggsLaidByOviposit"></a> Eggs laid by ovipositing mosquito
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [lifeCycle](#elt-lifeCycle) → [femaleEggsLaidByOviposit](#elt-femaleEggsLaidByOviposit)
```xml
<femaleEggsLaidByOviposit
    value=double
  />
```
#### Documentation (element)
**Units:** Eggs per feeding cycle


The total number of female eggs laid by a female
mosquito at the conclusion to a feeding cycle.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-simpleMPD"></a> Simple Mosq-Pop-Dynamics parameters
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [simpleMPD](#elt-simpleMPD)
```xml
<simpleMPD>
IN ANY ORDER:
|   <developmentDuration ... /> 
|   <developmentSurvival ... /> 
|   <femaleEggsLaidByOviposit ... /> 
</simpleMPD>
```
*  [developmentDuration](#elt-developmentDuration)
*  [developmentSurvival](#elt-developmentSurvival)
*  [femaleEggsLaidByOviposit](#elt-femaleEggsLaidByOviposit-2)

#### Documentation (element)

Parameters describing the simple mosquito population dynamics model.

This is a simpler version of the life-cycle model, requiring less
parameters and with much simpler initialisation.

# <a name="elt-developmentDuration"></a> Duration
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [simpleMPD](#elt-simpleMPD) → [developmentDuration](#elt-developmentDuration)
```xml
<developmentDuration
    value=int
  />
```
#### Documentation (element)
**Units:** Days
**Min:** 1


Duration from egg laying to emergence in days.

### Attributes
#### Input parameter value
```xml
value=int
```

An integer value.
# <a name="elt-developmentSurvival"></a> Probability of survival
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [simpleMPD](#elt-simpleMPD) → [developmentSurvival](#elt-developmentSurvival)
```xml
<developmentSurvival
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion
**Min:** 0
**Max:** 1


Probability that mosquito survives from the egg being laid to emergence,
given no resouce limitations (no density constraints).

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-femaleEggsLaidByOviposit-2"></a> Eggs laid by ovipositing mosquito
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [simpleMPD](#elt-simpleMPD) → [femaleEggsLaidByOviposit](#elt-femaleEggsLaidByOviposit-2)
```xml
<femaleEggsLaidByOviposit
    value=double
  />
```
#### Documentation (element)
**Units:** Eggs per feeding cycle


The total number of female eggs laid by a female
mosquito at the conclusion to a feeding cycle.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-nonHumanHosts"></a> Alternative (non-human) host paramters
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
*  [mosqRelativeEntoAvailability](#elt-mosqRelativeEntoAvailability)
*  [mosqProbBiting](#elt-mosqProbBiting-2)
*  [mosqProbFindRestSite](#elt-mosqProbFindRestSite-2)
*  [mosqProbResting](#elt-mosqProbResting-2)

#### Documentation (element)
**Min:** 0

Non human host parameters, per type of host (must
match up with non-species-specific parameters).
### Attributes
#### Identifier for this category of non-human hosts
```xml
name=string
```

Identifier for this category of non-human hosts
# <a name="elt-mosqRelativeEntoAvailability"></a> Relative availability of non-human host (ξ_i)
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [nonHumanHosts](#elt-nonHumanHosts) → [mosqRelativeEntoAvailability](#elt-mosqRelativeEntoAvailability)
```xml
<mosqRelativeEntoAvailability
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion


Relative availability of non-human hosts of type i to other
non-human hosts; the sum of this across all non-human hosts
must be 1.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-mosqProbBiting-2"></a> Probability of mosquito successfully biting host
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [nonHumanHosts](#elt-nonHumanHosts) → [mosqProbBiting](#elt-mosqProbBiting-2)
```xml
<mosqProbBiting
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion

Probability of mosquito successfully biting host
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-mosqProbFindRestSite-2"></a> Probability that the mosquito escapes host and finds a resting place after biting
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [nonHumanHosts](#elt-nonHumanHosts) → [mosqProbFindRestSite](#elt-mosqProbFindRestSite-2)
```xml
<mosqProbFindRestSite
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion

Probability that the mosquito escapes host and finds a resting place after biting
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-mosqProbResting-2"></a> Probability of mosquito successfully resting after finding a resting site
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [nonHumanHosts](#elt-nonHumanHosts) → [mosqProbResting](#elt-mosqProbResting-2)
```xml
<mosqProbResting
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion

Probability of mosquito successfully resting after finding a resting site
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-nonHumanHosts-2"></a> nonHumanHosts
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
# <a name="elt-pharmacology"></a> Pharmacokinetics and pharmacodynamics
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology)
```xml
<pharmacology>
IN THIS ORDER:
| ( <drug ... /> )+
</pharmacology>
```
*  [drug](#elt-drug)

#### Documentation (element)

Drug model parameters

# <a name="elt-drug"></a> Library of drug parameters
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
*  [PD](#elt-PD)
*  [PK](#elt-PK)

#### Documentation (element)

Sequence of drug descriptions forming a library of drug parameters.

### Attributes
#### abbrev
```xml
abbrev=string
```
# <a name="elt-PD"></a> PD
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PD](#elt-PD)
```xml
<PD>
IN THIS ORDER:
| ( <allele ... /> )+
</PD>
```
*  [allele](#elt-allele)

# <a name="elt-allele"></a> PD parameters per allele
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
*  [initial_frequency](#elt-initial_frequency)
*  [max_killing_rate](#elt-max_killing_rate)
*  [IC50](#elt-IC50)
*  [slope](#elt-slope)

#### Documentation (element)

PD parameters per allele, plus initial frequency of each allele.

Note: we assume a one-to-one correspondance of drugs to loci, hence each
drug has an independent set of alleles here.

### Attributes
#### name
```xml
name=string
```
# <a name="elt-initial_frequency"></a> Relative frequency
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [initial_frequency](#elt-initial_frequency)
```xml
<initial_frequency>
    double
</initial_frequency>
```
#### Documentation (element)
**Units:** dimensionless
**Min:** 0


Frequency, relative to the total frequency of all alleles for this drug/locus.

# <a name="elt-max_killing_rate"></a> Maximal parasite killing rate
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [max_killing_rate](#elt-max_killing_rate)
```xml
<max_killing_rate>
    double
</max_killing_rate>
```
#### Documentation (element)
**Units:** 1/days
**Min:** 0


k1 — Maximal parasite killing rate.

# <a name="elt-IC50"></a> IC50
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [IC50](#elt-IC50)
```xml
<IC50>
    double
</IC50>
```
#### Documentation (element)
**Units:** mg/l
**Min:** 0


Half maximal effect concentration.

# <a name="elt-slope"></a> Slope of effect curve
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [slope](#elt-slope)
```xml
<slope>
    double
</slope>
```
#### Documentation (element)

n — Slope of the concentration effect curve

# <a name="elt-PK"></a> PK
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PK](#elt-PK)
```xml
<PK>
IN THIS ORDER:
|   <negligible_concentration ... /> 
|   <half_life ... /> 
|   <vol_dist ... /> 
</PK>
```
*  [negligible_concentration](#elt-negligible_concentration)
*  [half_life](#elt-half_life)
*  [vol_dist](#elt-vol_dist)

# <a name="elt-negligible_concentration"></a> Drug concentration considered negligible
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PK](#elt-PK) → [negligible_concentration](#elt-negligible_concentration)
```xml
<negligible_concentration>
    double
</negligible_concentration>
```
#### Documentation (element)
**Units:** mg/l
**Min:** 0


Concentration below which drug's effects are deemed negligible and can
be removed from simulation.

# <a name="elt-half_life"></a> drug half-life
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PK](#elt-PK) → [half_life](#elt-half_life)
```xml
<half_life>
    double
</half_life>
```
#### Documentation (element)
**Units:** days
**Min:** 0


Used to calculate elimination rate (which is: ln(2) / half_life).

# <a name="elt-vol_dist"></a> Volume of Distribution
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drug](#elt-drug) → [PK](#elt-PK) → [vol_dist](#elt-vol_dist)
```xml
<vol_dist>
    double
</vol_dist>
```
#### Documentation (element)
**Units:** l/kg
**Min:** 0


Volume of Distribution

# <a name="elt-model"></a> Model options and parameters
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
*  [ModelOptions](#elt-ModelOptions)
*  [clinical](#elt-clinical)
*  [human](#elt-human-2)
*  [vivax](#elt-vivax)
*  [parameters](#elt-parameters)

#### Documentation (element)

Encapsulation of all parameters which describe the model according
to which fitting is done.

# <a name="elt-ModelOptions"></a> Model Options
→ [scenario](#elt-scenario) → [model](#elt-model) → [ModelOptions](#elt-ModelOptions)
```xml
<ModelOptions>
IN THIS ORDER:
| ( <option ... /> )*
</ModelOptions>
```
*  [option](#elt-option)

#### Documentation (element)

All model options (bug fixes, choices between models, etc.).                    
The list of recognised options can be found in the code at:
include/util/ModelOptions.h and should also be in the wiki.

# <a name="elt-clinical"></a> clinical
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical)
```xml
<clinical
    healthSystemMemory=int
  >
IN THIS ORDER:
| [ <NonMalariaFevers ... /> ]
</clinical>
```
*  [NonMalariaFevers](#elt-NonMalariaFevers-2)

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
# <a name="elt-NonMalariaFevers-2"></a> NonMalariaFevers
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2)
```xml
<NonMalariaFevers>
IN THIS ORDER:
|   <incidence ... /> 
| [ <prNeedTreatmentNMF ... /> ]
| [ <prNeedTreatmentMF ... /> ]
</NonMalariaFevers>
```
*  [incidence](#elt-incidence)
*  [prNeedTreatmentNMF](#elt-prNeedTreatmentNMF)
*  [prNeedTreatmentMF](#elt-prNeedTreatmentMF)

#### Documentation (type)

Description of the incidence of non-malaria fever. Non-malaria fevers
are only modelled if the NON_MALARIA_FEVERS option is used.

# <a name="elt-incidence"></a> P(NMF)
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2) → [incidence](#elt-incidence)
```xml
<incidence
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</incidence>
```
*  [group](schema-32-intervs#elt-group-3)

#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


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
# <a name="elt-prNeedTreatmentNMF"></a> P(need treatment | NMF)
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2) → [prNeedTreatmentNMF](#elt-prNeedTreatmentNMF)
```xml
<prNeedTreatmentNMF
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</prNeedTreatmentNMF>
```
*  [group](schema-32-intervs#elt-group-3)

#### Documentation (element)
**Units:** Dimensionless
**Min:** 0
**Max:** 1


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
# <a name="elt-prNeedTreatmentMF"></a> P(need treatment | MF)
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2) → [prNeedTreatmentMF](#elt-prNeedTreatmentMF)
```xml
<prNeedTreatmentMF
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</prNeedTreatmentMF>
```
*  [group](schema-32-intervs#elt-group-3)

#### Documentation (element)
**Units:** Dimensionless
**Min:** 0
**Max:** 1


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
# <a name="elt-human-2"></a> human
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human-2)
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
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human-2) → [availabilityToMosquitoes](#elt-availabilityToMosquitoes)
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
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human-2) → [weight](#elt-weight)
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
# <a name="elt-vivax"></a> vivax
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
*  [probBloodStageInfectiousToMosq](#elt-probBloodStageInfectiousToMosq)
*  [numberHypnozoites](#elt-numberHypnozoites)
*  [hypnozoiteReleaseDelayDays](#elt-hypnozoiteReleaseDelayDays)
*  [bloodStageProtectionLatency](#elt-bloodStageProtectionLatency)
*  [bloodStageLengthDays](#elt-bloodStageLengthDays)
*  [pEventPrimary](#elt-pEventPrimary)
*  [pEventSecondary](#elt-pEventSecondary)
*  [pEventIsSevere](#elt-pEventIsSevere)

# <a name="elt-probBloodStageInfectiousToMosq"></a> probBloodStageInfectiousToMosq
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
# <a name="elt-numberHypnozoites"></a> numberHypnozoites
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
# <a name="elt-hypnozoiteReleaseDelayDays"></a> hypnozoiteReleaseDelayDays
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
# <a name="elt-bloodStageProtectionLatency"></a> bloodStageProtectionLatency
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
# <a name="elt-bloodStageLengthDays"></a> bloodStageLengthDays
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
# <a name="elt-pEventPrimary"></a> pEventPrimary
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
# <a name="elt-pEventSecondary"></a> pEventSecondary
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
# <a name="elt-pEventIsSevere"></a> pEventIsSevere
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
# <a name="elt-parameters"></a> Parameters of the model of epidemiology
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
*  [parameter](#elt-parameter)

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
# <a name="elt-parameter"></a> parameter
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
