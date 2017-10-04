# Generated schema 27 documentation 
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
# <a name="elt-scenario"></a> Scenario
→ [scenario](#elt-scenario)
```xml
<scenario
    schemaVersion=int
    analysisNo=int
    name=string
    wuID=int
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:noNamespaceSchemaLocation="scenario_27.xsd"
  >
IN THIS ORDER:
|   <demography ... /> 
|   <monitoring ... /> 
|   <interventions ... /> 
|   <healthSystem ... /> 
|   <entoData ... /> 
| [ <drugDescription ... /> ]
|   <model ... /> 
</scenario>
```
*  [demography](#elt-demography)
*  [monitoring](#elt-monitoring)
*  [interventions](schema-27-intervs#elt-interventions)
*  [healthSystem](#elt-healthSystem)
*  [entoData](#elt-entoData)
*  [drugDescription](#elt-drugDescription)
*  [model](#elt-model)

#### Documentation (element)
**Units:** List of elements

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
**Units:** List of elements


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
**Units:** List of elements


List of age groups included in demography

#### Documentation (type)
**Units:** List of elements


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

Percentage of human population in age group
#### upper bound of age group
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
*  [continuous](#elt-continuous)
*  [SurveyOptions](#elt-SurveyOptions)
*  [surveys](#elt-surveys)
*  [ageGroup](#elt-ageGroup-2)

#### Documentation (element)
**Units:** List of elements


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
**Units:** List of elements


List of survey times

### Attributes
#### Detection limit for parasitaemia
```xml
detectionLimit=double
```
**Units:** parasites/micolitre
**Min:** 0
**Max:** 1000


Detection limit for parasitemia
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
Reported data is either from a point-time survey (immediate data) or is collected over the previous year (data from previous timesteps-per-year period).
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
**Units:** List of elements


List of age groups included in demography or surveys

#### Documentation (type)
**Units:** List of elements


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
*  [uncomplicated](schema-27-intervs#elt-uncomplicated)
*  [complicated](schema-27-intervs#elt-complicated)
*  [ClinicalOutcomes](schema-27-intervs#elt-ClinicalOutcomes)
*  [NonMalariaFevers](schema-27-intervs#elt-NonMalariaFevers)

# <a name="elt-ImmediateOutcomes"></a> ImmediateOutcomes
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
*  [drugRegimen](schema-27-intervs#elt-drugRegimen)
*  [initialACR](schema-27-intervs#elt-initialACR)
*  [compliance](schema-27-intervs#elt-compliance)
*  [nonCompliersEffective](schema-27-intervs#elt-nonCompliersEffective)
*  [pSeekOfficialCareUncomplicated1](schema-27-intervs#elt-pSeekOfficialCareUncomplicated1)
*  [pSelfTreatUncomplicated](schema-27-intervs#elt-pSelfTreatUncomplicated)
*  [pSeekOfficialCareUncomplicated2](schema-27-intervs#elt-pSeekOfficialCareUncomplicated2)
*  [pSeekOfficialCareSevere](schema-27-intervs#elt-pSeekOfficialCareSevere)

#### Documentation (type)
**Units:** List of elements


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
# <a name="elt-CFR-2"></a> Case fatality rate in inpatients
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [CFR](#elt-CFR-2)
```xml
<CFR
  [ interpolation=("none" or "linear") ] DEFAULT VALUE linear
  >
IN THIS ORDER:
| ( <group ... /> )+
</CFR>
```
*  [group](schema-27-intervs#elt-group-3)

#### Documentation (element)
**Units:** List of elements


Case fatality rate (probability of an inpatient fatality from a
bout of severe malaria, per age-group).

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
# <a name="elt-pSequelaeInpatient"></a> Probabilities of sequelae in inpatients
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSequelaeInpatient](#elt-pSequelaeInpatient)
```xml
<pSequelaeInpatient
  [ interpolation=("none" or "linear") ] DEFAULT VALUE linear
  >
IN THIS ORDER:
| ( <group ... /> )+
</pSequelaeInpatient>
```
*  [group](schema-27-intervs#elt-group-3)

#### Documentation (element)
**Units:** List of elements


List of age specific probabilities of sequelae in inpatients,
during a severe bout.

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
# <a name="elt-EIRDaily"></a> EIRDaily
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [nonVector](#elt-nonVector) → [EIRDaily](#elt-EIRDaily)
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
There must be at least a years' worth of entries (365), and if there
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
**Units:** List of elements


Description of health system.

#### Documentation (type)
**Units:** List of elements


Description of case management system, used to specify the initial model
or a replacement (an intervention). Encompasses case management
data and some other data required to derive case outcomes.

Contains a sub-element describing the particular health-system in use.
Health system data is here defined as data used to decide on a treatment
strategy, given a case requiring treatment.

# <a name="elt-entoData"></a> Transmission and vector bionomics
→ [scenario](#elt-scenario) → [entoData](#elt-entoData)
```xml
<entoData
    name=string
    mode=("2" or "4")
  [ annualEIR=double ]
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <nonVector ... /> 
| |   <vector ... /> 
</entoData>
```
*  [nonVector](#elt-nonVector)
*  [vector](#elt-vector)

#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-nonVector"></a> Transmission setting (vector control not enabled)
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [nonVector](#elt-nonVector)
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
**Units:** List of elements


Description of transmission setting for models without vector control interventions
(included for backward compatibility)

### Attributes
#### Duration of sporogony (days)
```xml
eipDuration=int
```

The duration of sporogony in days
# <a name="elt-vector"></a> Transmission setting (vector control enabled)
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector)
```xml
<vector>
IN THIS ORDER:
| ( <anopheles ... /> )+
| ( <nonHumanHosts ... /> )*
</vector>
```
*  [anopheles](#elt-anopheles-3)
*  [nonHumanHosts](#elt-nonHumanHosts-2)

#### Documentation (element)
**Units:** List of elements

Parameters of the transmission model.
# <a name="elt-anopheles-3"></a> anopheles
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3)
```xml
<anopheles
    mosquito=string
    propInfected=double
    propInfectious=double
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <eir ... /> 
| |   <monthlyEir ... /> 
|   <mosq ... /> 
| ( <nonHumanHosts ... /> )*
</anopheles>
```
*  [eir](#elt-eir)
*  [monthlyEir](#elt-monthlyEir)
*  [mosq](#elt-mosq)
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
# <a name="elt-eir"></a> Fourier approximation to pre-intervention EIR
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [eir](#elt-eir)
```xml
<eir
    a0=double
    a1=double
    b1=double
    a2=double
    b2=double
    EIRRotateAngle=double
  />
```
#### Documentation (element)
**Units:** Infectious bites per adult per day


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
# <a name="elt-monthlyEir"></a> Monthly values for pre-intervention EIR
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [monthlyEir](#elt-monthlyEir)
```xml
<monthlyEir
    annualEIR=double
  >
IN THIS ORDER:
| ( <item ... /> ){12,12}
</monthlyEir>
```
*  [item](#elt-item)

#### Documentation (element)
**Units:** Infectious bites per adult per month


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
# <a name="elt-item"></a> Monthly pre-intervention EIR
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [monthlyEir](#elt-monthlyEir) → [item](#elt-item)
```xml
<item>
    double
</item>
```
#### Documentation (element)
**Units:** Inoculations per person per month


Inoculations per person per month

# <a name="elt-mosq"></a> Vector Species
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [mosq](#elt-mosq)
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
**Units:** List of elements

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
# <a name="elt-nonHumanHosts"></a> nonHumanHosts
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [nonHumanHosts](#elt-nonHumanHosts)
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
**Units:** List of elements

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
# <a name="elt-nonHumanHosts-2"></a> nonHumanHosts
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [nonHumanHosts](#elt-nonHumanHosts-2)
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
# <a name="elt-drugDescription"></a> Pharmacokinetics and pharmacodynamics
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription)
```xml
<drugDescription>
IN THIS ORDER:
| ( <drug ... /> )+
</drugDescription>
```
*  [drug](#elt-drug)

#### Documentation (element)
**Units:** List of elements


Drug model parameters

# <a name="elt-drug"></a> Library of drug parameters
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug)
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
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PD](#elt-PD)
```xml
<PD>
IN THIS ORDER:
| ( <allele ... /> )+
</PD>
```
*  [allele](#elt-allele)

# <a name="elt-allele"></a> PD parameters per allele
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele)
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
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [initial_frequency](#elt-initial_frequency)
```xml
<initial_frequency>
    double
</initial_frequency>
```
#### Documentation (element)
**Units:** relative frequency
**Min:** 0


Frequency, relative to the total frequency of all alleles for this drug/locus.

# <a name="elt-max_killing_rate"></a> Maximal parasite killing rate
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [max_killing_rate](#elt-max_killing_rate)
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
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [IC50](#elt-IC50)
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
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [slope](#elt-slope)
```xml
<slope>
    double
</slope>
```
#### Documentation (element)
**Units:** no units


n — Slope of the concentration effect curve

# <a name="elt-PK"></a> PK
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PK](#elt-PK)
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
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PK](#elt-PK) → [negligible_concentration](#elt-negligible_concentration)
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
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PK](#elt-PK) → [half_life](#elt-half_life)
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
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PK](#elt-PK) → [vol_dist](#elt-vol_dist)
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
IN THIS ORDER:
|   <ModelOptions ... /> 
|   <clinical ... /> 
|   <human ... /> 
|   <parameters ... /> 
</model>
```
*  [ModelOptions](#elt-ModelOptions)
*  [clinical](#elt-clinical)
*  [human](#elt-human)
*  [parameters](#elt-parameters)

#### Documentation (element)
**Units:** List of elements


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
**Units:** List of elements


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
**Units:** List of elements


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
# <a name="elt-NonMalariaFevers-2"></a> NonMalariaFevers
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2)
```xml
<NonMalariaFevers>
IN THIS ORDER:
|   <incidence ... /> 
|   <prNeedTreatmentNMF ... /> 
|   <prNeedTreatmentMF ... /> 
</NonMalariaFevers>
```
*  [incidence](#elt-incidence)
*  [prNeedTreatmentNMF](#elt-prNeedTreatmentNMF)
*  [prNeedTreatmentMF](#elt-prNeedTreatmentMF)

#### Documentation (type)

Description of non-malaria fever incidence. Non-malaria fevers
are only modelled if the NON_MALARIA_FEVERS option is used.

# <a name="elt-incidence"></a> P(NMF)
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2) → [incidence](#elt-incidence)
```xml
<incidence
  [ interpolation=("none" or "linear") ] DEFAULT VALUE linear
  >
IN THIS ORDER:
| ( <group ... /> )+
</incidence>
```
*  [group](schema-27-intervs#elt-group-3)

#### Documentation (element)
**Units:** none
**Min:** 0
**Max:** 1


Probability that a non-malaria fever occurs given that no concurrent
malaria fever occurs.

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
# <a name="elt-prNeedTreatmentNMF"></a> P(need treatment | NMF)
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2) → [prNeedTreatmentNMF](#elt-prNeedTreatmentNMF)
```xml
<prNeedTreatmentNMF
  [ interpolation=("none" or "linear") ] DEFAULT VALUE linear
  >
IN THIS ORDER:
| ( <group ... /> )+
</prNeedTreatmentNMF>
```
*  [group](schema-27-intervs#elt-group-3)

#### Documentation (element)
**Units:** none
**Min:** 0
**Max:** 1


Probability that a non-malaria fever needs treatment with
antibiotics (assuming fever is not induced by malaria, although
concurrent parasites may be present).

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
# <a name="elt-prNeedTreatmentMF"></a> P(need treatment | MF)
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NonMalariaFevers](#elt-NonMalariaFevers-2) → [prNeedTreatmentMF](#elt-prNeedTreatmentMF)
```xml
<prNeedTreatmentMF
  [ interpolation=("none" or "linear") ] DEFAULT VALUE linear
  >
IN THIS ORDER:
| ( <group ... /> )+
</prNeedTreatmentMF>
```
*  [group](schema-27-intervs#elt-group-3)

#### Documentation (element)
**Units:** none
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
# <a name="elt-human"></a> human
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human)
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
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human) → [availabilityToMosquitoes](#elt-availabilityToMosquitoes)
```xml
<availabilityToMosquitoes
  [ interpolation=("none" or "linear") ] DEFAULT VALUE linear
  >
IN THIS ORDER:
| ( <group ... /> )+
</availabilityToMosquitoes>
```
*  [group](schema-27-intervs#elt-group-3)

#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


By age group data on availability of humans to mosquitoes relative
to an adult.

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
# <a name="elt-weight"></a> Weight
→ [scenario](#elt-scenario) → [model](#elt-model) → [human](#elt-human) → [weight](#elt-weight)
```xml
<weight
  [ interpolation=("none" or "linear") ] DEFAULT VALUE linear
    multStdDev=double
  >
IN THIS ORDER:
| ( <group ... /> )+
</weight>
```
*  [group](schema-27-intervs#elt-group-3)

#### Documentation (element)
**Units:** kg
**Min:** 0


By age group data on human weight (mass).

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
**Units:** List of elements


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
