# Generated schema 17 documentation 
This page is automatically generated from the following schema file: `scenario_17.xsd`.
I recommend against editing it because edits will likely be lost later.

Key:
```
  abc           required (one)
[ def ]         optional (zero or one)
( ghi )*        any number (zero or more)
( jkl )+        at least one
( mno ){2,inf}  two or more occurrences
```
# <a name="elt-scenario"></a> scenario
→ [scenario](#elt-scenario)
```xml
<scenario
    schemaVersion=int
    analysisNo=int
    maximumAgeYrs=double
    name=string
    popSize=int
    wuID=int
    assimMode=("0" or "1")
    mode=("2" or "3" or "4")
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:noNamespaceSchemaLocation="scenario_17.xsd"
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
*  [interventions](schema-17-intervs#elt-interventions)
*  [healthSystem](#elt-healthSystem)
*  [entoData](#elt-entoData)
*  [drugDescription](#elt-drugDescription)
*  [model](#elt-model)

#### Documentation (element)
**Units:** List of elements

Description of scenario
### Attributes
#### schemaVersion
```xml
schemaVersion=int
```

Version of xml schema. If not equal to the current version
an error is thrown. Use SchemaTranslator to update xml files.
#### analysisNo
```xml
analysisNo=int
```
**Units:** Number
**Min:** 1
**Max:** 100000000


Unique identifier of scenario
#### maximumAgeYrs
```xml
maximumAgeYrs=double
```
**Units:** Number
**Min:** 0
**Max:** 100


Maximum age of simulated humans
#### name
```xml
name=string
```
**Units:** string


Name of intervention
#### popSize
```xml
popSize=int
```
**Units:** Count
**Min:** 1
**Max:** 100000


Population size
#### wuID
```xml
wuID=int
```
**Units:** Number
**Min:** 1
**Max:** 100000000


Work unit ID. Only used to validate
checkpointing, to prevent checkpoint cheats.
#### assimMode
```xml
assimMode=("0" or "1")
```
**Units:** Code


Assimilator mode. Defines output of simulator as
either complete (columns:
time,agegroup,measure,value) or minimal (single
column: value)
#### mode
```xml
mode=("2" or "3" or "4")
```
**Units:** Code


Transmission simulation mode
# <a name="elt-demography"></a> demography
→ [scenario](#elt-scenario) → [demography](#elt-demography)
```xml
<demography
    name=string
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

#### Documentation (type)
**Units:** List of elements


Description of demography

### Attributes
#### name
```xml
name=string
```
**Units:** string


Name of demography data
#### growthRate
```xml
growthRate=double
```
**Units:** Number
**Min:** 0
**Max:** 0


Growth rate of human population.
# <a name="elt-ageGroup"></a> ageGroup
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
#### lowerbound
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
#### poppercent
```xml
poppercent=double
```
#### upperbound
```xml
upperbound=double
```
# <a name="elt-monitoring"></a> monitoring
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring)
```xml
<monitoring
    name=string
  >
IN THIS ORDER:
|   <SurveyOptions ... /> 
|   <surveys ... /> 
|   <ageGroup ... /> 
</monitoring>
```
*  [SurveyOptions](#elt-SurveyOptions)
*  [surveys](#elt-surveys)
*  [ageGroup](#elt-ageGroup-2)

#### Documentation (element)
**Units:** List of elements


Description of surveys

#### Documentation (type)
**Units:** List of elements

Description of surveys
### Attributes
#### name
```xml
name=string
```
**Units:** string


Name of monitoring data
# <a name="elt-SurveyOptions"></a> SurveyOptions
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

# <a name="elt-option"></a> option
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [SurveyOptions](#elt-SurveyOptions) → [option](#elt-option)
```xml
<option
    name=string
    value=boolean
  />
```
### Attributes
#### name
```xml
name=string
```

Option name. Must be one of a strictly defined set.
Options are not required to be listed if their default value is desired.
#### value
```xml
value=boolean
```

Option value (true/false). Each option has a default value (may
be true or false) which is used if the option is not listed.
# <a name="elt-surveys"></a> surveys
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys)
```xml
<surveys
    detectionLimit=double
  >
IN THIS ORDER:
|   <surveyTime ... /> 
</surveys>
```
*  [surveyTime](#elt-surveyTime)

#### Documentation (element)
**Units:** List of elements


List of survey times

### Attributes
#### detectionLimit
```xml
detectionLimit=double
```
**Units:** parasites/micolitre
**Min:** 0
**Max:** 1000


Detection limit for parasitemia
# <a name="elt-surveyTime"></a> surveyTime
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

# <a name="elt-ageGroup-2"></a> ageGroup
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


List of age groups included in demography or
surveys

#### Documentation (type)
**Units:** List of elements


List of age groups included in surveys

### Attributes
#### lowerbound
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
#### upperbound
```xml
upperbound=double
```
# <a name="elt-EventScheduler"></a> EventScheduler
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler)
```xml
<EventScheduler>
IN THIS ORDER:
|   <CaseManagementTree ... /> 
|   <ClinicalOutcomes ... /> 
</EventScheduler>
```
*  [CaseManagementTree](schema-17-intervs#elt-CaseManagementTree)
*  [ClinicalOutcomes](schema-17-intervs#elt-ClinicalOutcomes)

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
|   <pSequelaeInpatient ... /> 
</ImmediateOutcomes>
```
*  [drugRegimen](schema-17-intervs#elt-drugRegimen)
*  [initialACR](schema-17-intervs#elt-initialACR)
*  [compliance](schema-17-intervs#elt-compliance)
*  [nonCompliersEffective](schema-17-intervs#elt-nonCompliersEffective)
*  [pSeekOfficialCareUncomplicated1](schema-17-intervs#elt-pSeekOfficialCareUncomplicated1)
*  [pSelfTreatUncomplicated](schema-17-intervs#elt-pSelfTreatUncomplicated)
*  [pSeekOfficialCareUncomplicated2](schema-17-intervs#elt-pSeekOfficialCareUncomplicated2)
*  [pSeekOfficialCareSevere](schema-17-intervs#elt-pSeekOfficialCareSevere)
*  [pSequelaeInpatient](schema-17-intervs#elt-pSequelaeInpatient)

#### Documentation (type)
**Units:** List of elements


Description of "immediate outcomes" health system:
Tediosi et al case management model (Case management as
described in AJTMH 75 (suppl 2) pp90-103).

### Attributes
#### name
```xml
name=string
```
**Units:** string


Name of health system
# <a name="elt-CFR"></a> CFR
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [CFR](#elt-CFR)
```xml
<CFR>
IN THIS ORDER:
| ( <group ... /> )+
</CFR>
```
*  [group](schema-17-intervs#elt-group-3)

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
**Units:** Innoculations per person per day

Value of daily EIR; when multiple values are given for a single timestep they are averaged.
### Attributes
#### origin
```xml
origin=string
```
# <a name="elt-healthSystem"></a> healthSystem
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem)
```xml
<healthSystem>
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <EventScheduler ... /> 
| |   <ImmediateOutcomes ... /> 
|   <CFR ... /> 
</healthSystem>
```
*  [EventScheduler](#elt-EventScheduler)
*  [ImmediateOutcomes](#elt-ImmediateOutcomes)
*  [CFR](#elt-CFR)

#### Documentation (type)
**Units:** List of elements


Generic description of health system, used to specify the default or a
replacement-as-intervention.

Contains a sub-element describing the particular health-system in use.
Health system data is here defined as data used to decide on a treatment
strategy, given a case requiring treatment.

# <a name="elt-entoData"></a> entoData
→ [scenario](#elt-scenario) → [entoData](#elt-entoData)
```xml
<entoData
    name=string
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

#### Documentation (type)
**Units:** List of elements


Data for entomodel

### Attributes
#### name
```xml
name=string
```
**Units:** string


Name of entomology data
# <a name="elt-nonVector"></a> nonVector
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

#### Documentation (type)
Parameters for the non-vector transmission model.
### Attributes
#### eipDuration
```xml
eipDuration=int
```

The duration of sporogony in days
# <a name="elt-vector"></a> vector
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
Parameters for the vector transmission model.
# <a name="elt-anopheles-3"></a> anopheles
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3)
```xml
<anopheles
    mosquito=string
    propInfected=double
    propInfectious=double
  >
IN THIS ORDER:
|   <eir ... /> 
|   <mosq ... /> 
| ( <nonHumanHosts ... /> )*
</anopheles>
```
*  [eir](#elt-eir)
*  [mosq](#elt-mosq)
*  [nonHumanHosts](#elt-nonHumanHosts)

### Attributes
#### mosquito
```xml
mosquito=string
```
#### propInfected
```xml
propInfected=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Initial guess of the proportion of mosquitoes which are infected, o: O_v(t) = o*N_v(t). Only used as a starting value.
#### propInfectious
```xml
propInfectious=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Initial guess of the proportion of mosquitoes which are infectious, s: S_v(t) = s*N_v(t). Used as a starting value and then fit.
# <a name="elt-eir"></a> eir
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
**Units:** Innoculations per person per day


Description of target entomological inoculation rate, used to calculate the vector emergence rate. An EIR array is generated from the exponent of the inverse discrete fourier transform of these parameters.

### Attributes
#### a0
```xml
a0=double
```
#### a1
```xml
a1=double
```
#### b1
```xml
b1=double
```
#### a2
```xml
a2=double
```
#### b2
```xml
b2=double
```
#### EIRRotateAngle
```xml
EIRRotateAngle=double
```
# <a name="elt-mosq"></a> mosq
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
  />
```
#### Documentation (element)
**Units:** List of elements

Vector species
### Attributes
#### mosqRestDuration
```xml
mosqRestDuration=int
```
#### extrinsicIncubationPeriod
```xml
extrinsicIncubationPeriod=int
```
#### mosqLaidEggsSameDayProportion
```xml
mosqLaidEggsSameDayProportion=double
```
#### mosqSeekingDuration
```xml
mosqSeekingDuration=double
```
#### mosqSurvivalFeedingCycleProbability
```xml
mosqSurvivalFeedingCycleProbability=double
```
#### mosqProbBiting
```xml
mosqProbBiting=double
```
#### mosqProbFindRestSite
```xml
mosqProbFindRestSite=double
```
#### mosqProbResting
```xml
mosqProbResting=double
```
#### mosqProbOvipositing
```xml
mosqProbOvipositing=double
```
#### mosqHumanBloodIndex
```xml
mosqHumanBloodIndex=double
```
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
#### name
```xml
name=string
```
#### mosqRelativeEntoAvailability
```xml
mosqRelativeEntoAvailability=double
```
#### mosqProbBiting
```xml
mosqProbBiting=double
```
#### mosqProbFindRestSite
```xml
mosqProbFindRestSite=double
```
#### mosqProbResting
```xml
mosqProbResting=double
```
# <a name="elt-nonHumanHosts-2"></a> nonHumanHosts
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [nonHumanHosts](#elt-nonHumanHosts-2)
```xml
<nonHumanHosts
    name=string
    number=double
  />
```
### Attributes
#### name
```xml
name=string
```
**Units:** List of elements


Name of this species of non human hosts (must match up with those described per anopheles section) 
#### number
```xml
number=double
```
# <a name="elt-drugDescription"></a> drugDescription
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

# <a name="elt-drug"></a> drug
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

# <a name="elt-allele"></a> allele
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
# <a name="elt-initial_frequency"></a> initial_frequency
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

# <a name="elt-max_killing_rate"></a> max_killing_rate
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

# <a name="elt-slope"></a> slope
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

# <a name="elt-negligible_concentration"></a> negligible_concentration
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

# <a name="elt-half_life"></a> half_life
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PK](#elt-PK) → [half_life](#elt-half_life)
```xml
<half_life>
    double
</half_life>
```
#### Documentation (element)
**Units:** days
**Min:** 0


Used to calculate elimintation rate (which is: ln(2) / half_life).

# <a name="elt-vol_dist"></a> vol_dist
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

# <a name="elt-model"></a> model
→ [scenario](#elt-scenario) → [model](#elt-model)
```xml
<model>
IN THIS ORDER:
|   <ModelOptions ... /> 
|   <clinical ... /> 
|   <parameters ... /> 
</model>
```
*  [ModelOptions](#elt-ModelOptions)
*  [clinical](#elt-clinical)
*  [parameters](#elt-parameters)

#### Documentation (element)

Encapsulation of all parameters which describe the model according
to which fitting is done.

# <a name="elt-ModelOptions"></a> ModelOptions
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
include/util/ModelOptions.hpp and should also be in the wiki.

# <a name="elt-clinical"></a> clinical
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical)
```xml
<clinical
    healthSystemMemory=int
  />
```
#### Documentation (type)
**Units:** List of elements


Description of clinical parameters.

This is related to the health-system description, but contains data
which can't be changed as part of an intervention and is not restricted
to treatment.

### Attributes
#### healthSystemMemory
```xml
healthSystemMemory=int
```
**Units:** Time steps
**Min:** 1
**Max:** 100


Follow-up period during which a recurrence is
considered to be a treatment failure
# <a name="elt-parameters"></a> parameters
→ [scenario](#elt-scenario) → [model](#elt-model) → [parameters](#elt-parameters)
```xml
<parameters
    interval=int
    iseed=int
    delta=double
    latentp=int
  >
IN THIS ORDER:
| ( <parameter ... /> )+
</parameters>
```
*  [parameter](#elt-parameter)

#### Documentation (element)
**Units:** List of elements


Parameters for mathematical model

#### Documentation (type)
**Units:** List of elements

Parameter vector
### Attributes
#### interval
```xml
interval=int
```
**Units:** Days


Simulation step
#### iseed
```xml
iseed=int
```
**Units:** Number


Seed for RNG
#### delta
```xml
delta=double
```
**Units:** ? Redundant


this no longer seems to be used
#### latentp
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
#### name
```xml
name=string
```
**Units:** string


Name of parameter
#### number
```xml
number=int
```
**Units:** Number
**Min:** 1
**Max:** 100


Reference number of input parameter
#### value
```xml
value=double
```
**Units:** Number
**Min:** 0


Parameter value
#### include
```xml
include=boolean
```
**Units:** Number
**Min:** 0
**Max:** 1


True if parameter is to be sampled in optimization
runs. Not used in simulator app.
