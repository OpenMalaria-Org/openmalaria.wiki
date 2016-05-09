Generated schema 17 documentation
=================================
This page is automatically generated from the following schema file: `scenario_17.xsd`.
I recommend against editing it because edits will likely be lost later.

Key:
```
    abc             required (one)
  [ def ]           optional (zero or one)
  ( ghi )*          any number (zero or more)
  ( jkl )+          at least one
  ( mno ){2,inf}    two or more occurrences
```


<a name="elt-scenario"></a> scenario
====================================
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
*   [demography](#elt-demography)
*   [monitoring](#elt-monitoring)
*   [interventions](#elt-interventions)
*   [healthSystem](#elt-healthSystem)
*   [entoData](#elt-entoData)
*   [drugDescription](#elt-drugDescription)
*   [model](#elt-model)

#### Documentation (element)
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


<a name="elt-demography"></a> demography
========================================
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
*   [ageGroup](#elt-ageGroup)

#### Documentation (element)

Description of demography


#### Documentation (type)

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



<a name="elt-ageGroup"></a> ageGroup
====================================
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

List of age groups included in demography


#### Documentation (type)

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

#### poppercent
```xml
poppercent=double
```

#### upperbound
```xml
upperbound=double
```


<a name="elt-monitoring"></a> monitoring
========================================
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
*   [SurveyOptions](#elt-SurveyOptions)
*   [surveys](#elt-surveys)
*   [ageGroup](#elt-ageGroup-2)

#### Documentation (element)

Description of surveys


#### Documentation (type)
Description of surveys

### Attributes

#### name
```xml
name=string
```
**Units:** string


Name of monitoring data



<a name="elt-SurveyOptions"></a> SurveyOptions
==============================================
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



<a name="elt-option"></a> option
================================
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



<a name="elt-surveys"></a> surveys
==================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys)

```xml
<surveys
    detectionLimit=double
  >
IN THIS ORDER:
|   <surveyTime ... /> 
</surveys>
```
*   [surveyTime](#elt-surveyTime)

#### Documentation (element)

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



<a name="elt-surveyTime"></a> surveyTime
========================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys) → [surveyTime](#elt-surveyTime)

```xml
<surveyTime>
    int
</surveyTime>
```

#### Documentation (element)

Survey time; 0 means just before start of main sim and is a valid survey-point.
Reported data is either from a point-time survey (immediate data) or is collected over the previous year (data from previous timesteps-per-year period).
Simulation will end immediately after last survey is taken.



<a name="elt-ageGroup-2"></a> ageGroup
======================================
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

List of age groups included in demography or
surveys


#### Documentation (type)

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



<a name="elt-group-2"></a> group
================================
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


<a name="elt-interventions"></a> interventions
==============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions)

```xml
<interventions
    name=string
  >
IN THIS ORDER:
| [ <MDADescription ... /> ]
| ( <vaccineDescription ... /> ){0,3}
| [ <iptiDescription ... /> ]
| ( <anopheles ... /> )*
| [ <continuous ... /> ]
| [ <timed ... /> ]
</interventions>
```
*   [MDADescription](#elt-MDADescription)
*   [vaccineDescription](#elt-vaccineDescription)
*   [iptiDescription](#elt-iptiDescription)
*   [anopheles](#elt-anopheles)
*   [continuous](#elt-continuous)
*   [timed](#elt-timed)

#### Documentation (element)

List of interventions


#### Documentation (type)
List of interventions

### Attributes

#### name
```xml
name=string
```
**Units:** string


Name of age specific intervention



<a name="elt-MDADescription"></a> MDADescription
================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDADescription](#elt-MDADescription)

```xml
<MDADescription>
IN THIS ORDER:
| ( <medicate ... /> )*
</MDADescription>
```
*   [medicate](#elt-medicate)

#### Documentation (element)

Description of drug dose(s) used in a mass-drug-administration intervention.



<a name="elt-medicate"></a> medicate
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [MDADescription](#elt-MDADescription) → [medicate](#elt-medicate)

```xml
<medicate
    name=string
    qty=double
    time=double
  />
```

### Attributes

#### name
```xml
name=string
```
**Units:** string


Abbreviated name of drug compound


#### qty
```xml
qty=double
```
**Units:** mg

Quantity of drug compound

#### time
```xml
time=double
```
**Units:** hours
**Min:** 0


Number of hours past start of timestep the drug is medicated at (usually 0).



<a name="elt-vaccineDescription"></a> vaccineDescription
========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription)

```xml
<vaccineDescription
    vaccineType=int
  >
IN THIS ORDER:
|   <halfLifeYrs ... /> 
|   <efficacyB ... /> 
| ( <initialEfficacy ... /> )+
</vaccineDescription>
```
*   [halfLifeYrs](#elt-halfLifeYrs)
*   [efficacyB](#elt-efficacyB)
*   [initialEfficacy](#elt-initialEfficacy)

### Attributes

#### vaccineType
```xml
vaccineType=int
```
**Units:** Code

Type of vaccine


<a name="elt-halfLifeYrs"></a> halfLifeYrs
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription) → [halfLifeYrs](#elt-halfLifeYrs)

```xml
<halfLifeYrs
    value=double
  />
```

#### Documentation (element)

Half life of drug effect


### Attributes

#### value
```xml
value=double
```

TODO


<a name="elt-efficacyB"></a> efficacyB
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription) → [efficacyB](#elt-efficacyB)

```xml
<efficacyB
    value=double
  />
```

#### Documentation (element)

Measure of variation in vaccine efficacy


### Attributes

#### value
```xml
value=double
```

TODO


<a name="elt-initialEfficacy"></a> initialEfficacy
==================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription) → [initialEfficacy](#elt-initialEfficacy)

```xml
<initialEfficacy
    value=double
  />
```

### Attributes

#### value
```xml
value=double
```

TODO


<a name="elt-iptiDescription"></a> iptiDescription
==================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [iptiDescription](#elt-iptiDescription)

```xml
<iptiDescription
    iptiEffect=int
  >
IN THIS ORDER:
| ( <infGenotype ... /> )+
</iptiDescription>
```
*   [infGenotype](#elt-infGenotype)

### Attributes

#### iptiEffect
```xml
iptiEffect=int
```


<a name="elt-infGenotype"></a> infGenotype
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [iptiDescription](#elt-iptiDescription) → [infGenotype](#elt-infGenotype)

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

#### name
```xml
name=string
```
**Units:** string


Name of age specific intervention


#### freq
```xml
freq=double
```

#### ACR
```xml
ACR=double
```

#### proph
```xml
proph=int
```

#### tolPeriod
```xml
tolPeriod=int
```

#### atten
```xml
atten=double
```


<a name="elt-anopheles"></a> anopheles
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles)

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
*   [ITNDescription](#elt-ITNDescription)
*   [IRSDescription](#elt-IRSDescription)
*   [VADescription](#elt-VADescription)

### Attributes

#### mosquito
```xml
mosquito=string
```


<a name="elt-ITNDescription"></a> ITNDescription
================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription)

```xml
<ITNDescription
    name=string
  >
IN THIS ORDER:
|   <deterrency ... /> 
|   <preprandialKillingEffect ... /> 
|   <postprandialKillingEffect ... /> 
</ITNDescription>
```
*   [deterrency](#elt-deterrency)
*   [preprandialKillingEffect](#elt-preprandialKillingEffect)
*   [postprandialKillingEffect](#elt-postprandialKillingEffect)

### Attributes

#### name
```xml
name=string
```
**Units:** string


Name of Insecticide Treated Net intervention



<a name="elt-deterrency"></a> deterrency
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription) → [deterrency](#elt-deterrency)

```xml
<deterrency
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```

#### Documentation (element)

One minus this multiplies the host's availability (before decay).


#### Documentation (type)

Specification of a proportion with Weibull or exponential decay.


### Attributes

#### initial
```xml
initial=double
```
**Units:** None
**Min:** 0
**Max:** 1


The value before any decay.


#### halflife
```xml
halflife=double
```
**Units:** Years
**Min:** 0


Half-life in years (more generally, halflife/ln(2) is lambda from the Weibull distribution).


#### Weibullk
```xml
Weibullk=double
```
**Min:** 0


The parameter k of the Weibull distribution. If missing, 1.0 is used (equivalent to exponential decay).



<a name="elt-preprandialKillingEffect"></a> preprandialKillingEffect
====================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription) → [preprandialKillingEffect](#elt-preprandialKillingEffect)

```xml
<preprandialKillingEffect
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```

#### Documentation (element)

One minus this multiplies the survival rate of mosquitoes attempting to bite a host.


#### Documentation (type)

Specification of a proportion with Weibull or exponential decay.


### Attributes

#### initial
```xml
initial=double
```
**Units:** None
**Min:** 0
**Max:** 1


The value before any decay.


#### halflife
```xml
halflife=double
```
**Units:** Years
**Min:** 0


Half-life in years (more generally, halflife/ln(2) is lambda from the Weibull distribution).


#### Weibullk
```xml
Weibullk=double
```
**Min:** 0


The parameter k of the Weibull distribution. If missing, 1.0 is used (equivalent to exponential decay).



<a name="elt-postprandialKillingEffect"></a> postprandialKillingEffect
======================================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription) → [postprandialKillingEffect](#elt-postprandialKillingEffect)

```xml
<postprandialKillingEffect
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```

#### Documentation (element)

One minus this multiplies the survival rate of mosquitoes attempting to escape after biting a host.


#### Documentation (type)

Specification of a proportion with Weibull or exponential decay.


### Attributes

#### initial
```xml
initial=double
```
**Units:** None
**Min:** 0
**Max:** 1


The value before any decay.


#### halflife
```xml
halflife=double
```
**Units:** Years
**Min:** 0


Half-life in years (more generally, halflife/ln(2) is lambda from the Weibull distribution).


#### Weibullk
```xml
Weibullk=double
```
**Min:** 0


The parameter k of the Weibull distribution. If missing, 1.0 is used (equivalent to exponential decay).



<a name="elt-IRSDescription"></a> IRSDescription
================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [IRSDescription](#elt-IRSDescription)

```xml
<IRSDescription
    name=string
  >
IN THIS ORDER:
|   <deterrency ... /> 
|   <killingEffect ... /> 
</IRSDescription>
```
*   [deterrency](#elt-deterrency-2)
*   [killingEffect](#elt-killingEffect)

### Attributes

#### name
```xml
name=string
```
**Units:** string


Name of Indoor Residual Spraying intervention



<a name="elt-deterrency-2"></a> deterrency
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [IRSDescription](#elt-IRSDescription) → [deterrency](#elt-deterrency-2)

```xml
<deterrency
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```

#### Documentation (element)

One minus this multiplies the host's availability.


#### Documentation (type)

Specification of a proportion with Weibull or exponential decay.


### Attributes

#### initial
```xml
initial=double
```
**Units:** None
**Min:** 0
**Max:** 1


The value before any decay.


#### halflife
```xml
halflife=double
```
**Units:** Years
**Min:** 0


Half-life in years (more generally, halflife/ln(2) is lambda from the Weibull distribution).


#### Weibullk
```xml
Weibullk=double
```
**Min:** 0


The parameter k of the Weibull distribution. If missing, 1.0 is used (equivalent to exponential decay).



<a name="elt-killingEffect"></a> killingEffect
==============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [IRSDescription](#elt-IRSDescription) → [killingEffect](#elt-killingEffect)

```xml
<killingEffect
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```

#### Documentation (element)

One minus this multiplies the survival rate of resting mosquitoes.


#### Documentation (type)

Specification of a proportion with Weibull or exponential decay.


### Attributes

#### initial
```xml
initial=double
```
**Units:** None
**Min:** 0
**Max:** 1


The value before any decay.


#### halflife
```xml
halflife=double
```
**Units:** Years
**Min:** 0


Half-life in years (more generally, halflife/ln(2) is lambda from the Weibull distribution).


#### Weibullk
```xml
Weibullk=double
```
**Min:** 0


The parameter k of the Weibull distribution. If missing, 1.0 is used (equivalent to exponential decay).



<a name="elt-VADescription"></a> VADescription
==============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [VADescription](#elt-VADescription)

```xml
<VADescription
    name=string
  >
IN THIS ORDER:
|   <deterrency ... /> 
</VADescription>
```
*   [deterrency](#elt-deterrency-3)

### Attributes

#### name
```xml
name=string
```
**Units:** string


Name of mosquito deterrency intervention



<a name="elt-deterrency-3"></a> deterrency
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [VADescription](#elt-VADescription) → [deterrency](#elt-deterrency-3)

```xml
<deterrency
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```

#### Documentation (element)

One minus this multiplies the host's availability.


#### Documentation (type)

Specification of a proportion with Weibull or exponential decay.


### Attributes

#### initial
```xml
initial=double
```
**Units:** None
**Min:** 0
**Max:** 1


The value before any decay.


#### halflife
```xml
halflife=double
```
**Units:** Years
**Min:** 0


Half-life in years (more generally, halflife/ln(2) is lambda from the Weibull distribution).


#### Weibullk
```xml
Weibullk=double
```
**Min:** 0


The parameter k of the Weibull distribution. If missing, 1.0 is used (equivalent to exponential decay).



<a name="elt-continuous"></a> continuous
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous)

```xml
<continuous>
IN THIS ORDER:
| ( <vaccine ... /> )*
| ( <ITN ... /> )*
| ( <ipti ... /> )*
</continuous>
```
*   [vaccine](#elt-vaccine)
*   [ITN](#elt-ITN)
*   [ipti](#elt-ipti)


<a name="elt-vaccine"></a> vaccine
==================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous) → [vaccine](#elt-vaccine)

```xml
<vaccine
    targetAgeYrs=double
    coverage=double
  />
```

#### Documentation (element)

List of age groups for vaccination


### Attributes

#### targetAgeYrs
```xml
targetAgeYrs=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Target age of intervention


#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention



<a name="elt-ITN"></a> ITN
==========================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous) → [ITN](#elt-ITN)

```xml
<ITN
    targetAgeYrs=double
    coverage=double
  />
```

#### Documentation (element)

Description of ITN deployment in the community


### Attributes

#### targetAgeYrs
```xml
targetAgeYrs=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Target age of intervention


#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention



<a name="elt-ipti"></a> ipti
============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous) → [ipti](#elt-ipti)

```xml
<ipti
    targetAgeYrs=double
    coverage=double
  />
```

#### Documentation (element)

List of age groups for IPTi distribution


### Attributes

#### targetAgeYrs
```xml
targetAgeYrs=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Target age of intervention


#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention



<a name="elt-timed"></a> timed
==============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed)

```xml
<timed>
IN THIS ORDER:
| ( <intervention ... /> )+
</timed>
```
*   [intervention](#elt-intervention)

#### Documentation (element)

List of timed interventions


#### Documentation (type)

List of timed interventions



<a name="elt-intervention"></a> intervention
============================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention)

```xml
<intervention
    time=int
  >
IN THIS ORDER:
| [ <changeHS ... /> ]
| [ <changeEIR ... /> ]
| [ <MDA ... /> ]
| [ <vaccinate ... /> ]
| [ <ITN ... /> ]
| [ <IRS ... /> ]
| [ <VectorAvailability ... /> ]
| [ <ipti ... /> ]
| [ <larviciding ... /> ]
</intervention>
```
*   [changeHS](#elt-changeHS)
*   [changeEIR](#elt-changeEIR)
*   [MDA](#elt-MDA)
*   [vaccinate](#elt-vaccinate)
*   [ITN](#elt-ITN-2)
*   [IRS](#elt-IRS)
*   [VectorAvailability](#elt-VectorAvailability)
*   [ipti](#elt-ipti-2)
*   [larviciding](#elt-larviciding)

### Attributes

#### time
```xml
time=int
```
**Units:** Number
**Min:** 1
**Max:** 10000


Time step of intervention



<a name="elt-changeHS"></a> changeHS
====================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [changeHS](#elt-changeHS)

```xml
<changeHS>
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <EventScheduler ... /> 
| |   <ImmediateOutcomes ... /> 
|   <CFR ... /> 
</changeHS>
```
*   [EventScheduler](#elt-EventScheduler)
*   [ImmediateOutcomes](#elt-ImmediateOutcomes)
*   [CFR](#elt-CFR)

#### Documentation (type)

Generic description of health system, used to specify the default or a
replacement-as-intervention.

Contains a sub-element describing the particular health-system in use.
Health system data is here defined as data used to decide on a treatment
strategy, given a case requiring treatment.



<a name="elt-EventScheduler"></a> EventScheduler
================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler)

```xml
<EventScheduler>
IN THIS ORDER:
|   <CaseManagementTree ... /> 
|   <ClinicalOutcomes ... /> 
</EventScheduler>
```
*   [CaseManagementTree](#elt-CaseManagementTree)
*   [ClinicalOutcomes](#elt-ClinicalOutcomes)


<a name="elt-CaseManagementTree"></a> CaseManagementTree
========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [CaseManagementTree](#elt-CaseManagementTree)

```xml
<CaseManagementTree
    mask=int
  >
IN THIS ORDER:
| ( <CM_pBranchSet ... /> )*
| ( <CM_leaf ... /> )+
</CaseManagementTree>
```
*   [CM_pBranchSet](#elt-CM_pBranchSet)
*   [CM_leaf](#elt-CM_leaf)

#### Documentation (element)

Partial description of the case management tree. The tree consists of:
Probability branches: map an ID to another ID (the outcome) stochastically.
Test branches: map an ID with a special flag to another ID; these are hard-coded.
Leaf nodes: these map an ID to a list of drug medications.

Test branches are used if a flag requests a test (currently only RESULT_DETERMINE for parasite
tests). Otherwise a probability or leaf branch is used by masking the current ID with mask
(attribute for this element).


### Attributes

#### mask
```xml
mask=int
```
**Units:** None
**Min:** 0
**Max:** 0xFFFFFFFF


Value used to mask decision ids before selecting a branch/leaf.



<a name="elt-CM_pBranchSet"></a> CM_pBranchSet
==============================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [CaseManagementTree](#elt-CaseManagementTree) → [CM_pBranchSet](#elt-CM_pBranchSet)

```xml
<CM_pBranchSet
    ID=int
  >
IN THIS ORDER:
| ( <CM_pBranch ... /> )+
</CM_pBranchSet>
```
*   [CM_pBranch](#elt-CM_pBranch)

#### Documentation (element)

A probability branch node: contains a list of outcome nodes along with
probabilities, which link to another probability/test branch or leaf node.


### Attributes

#### ID
```xml
ID=int
```
**Units:** ID

Decision identifier.


<a name="elt-CM_pBranch"></a> CM_pBranch
========================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [CaseManagementTree](#elt-CaseManagementTree) → [CM_pBranchSet](#elt-CM_pBranchSet) → [CM_pBranch](#elt-CM_pBranch)

```xml
<CM_pBranch
    outcome=int
    p=double
  />
```

### Attributes

#### outcome
```xml
outcome=int
```


ID of next probability/test branch or leaf node.


#### p
```xml
p=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Probability of this outcome



<a name="elt-CM_leaf"></a> CM_leaf
==================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [CaseManagementTree](#elt-CaseManagementTree) → [CM_leaf](#elt-CM_leaf)

```xml
<CM_leaf
    ID=int
  >
IN THIS ORDER:
| ( <medicate ... /> )*
</CM_leaf>
```
*   [medicate](#elt-medicate-2)

#### Documentation (element)

End points of the case management tree, listing treatments.


### Attributes

#### ID
```xml
ID=int
```
**Units:** ID

Decision identifier.


<a name="elt-medicate-2"></a> medicate
======================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [CaseManagementTree](#elt-CaseManagementTree) → [CM_leaf](#elt-CM_leaf) → [medicate](#elt-medicate-2)

```xml
<medicate
    name=string
    qty=double
    time=double
  />
```

### Attributes

#### name
```xml
name=string
```
**Units:** string


Abbreviated name of drug compound


#### qty
```xml
qty=double
```
**Units:** mg

Quantity of drug compound

#### time
```xml
time=double
```
**Units:** hours
**Min:** 0


Number of hours past start of timestep the drug is medicated at (usually 0).



<a name="elt-ClinicalOutcomes"></a> ClinicalOutcomes
====================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes)

```xml
<ClinicalOutcomes
    severeMask=int
  >
IN THIS ORDER:
| ( <outcomes ... /> )+
</ClinicalOutcomes>
```
*   [outcomes](#elt-outcomes)

#### Documentation (element)

Tables describing the probability of death and the expected length of hospital stay.

The ID looked up in each table is the final outcome ID of the case-management tree binary or-ed
with the mask given here.


### Attributes

#### severeMask
```xml
severeMask=int
```
**Units:** None
**Min:** 0
**Max:** 0xFFFFFFFF


Value used to mask the final ID from the case-management tree before looking up values here.



<a name="elt-outcomes"></a> outcomes
====================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [EventScheduler](#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [outcomes](#elt-outcomes)

```xml
<outcomes
    ID=int
    pDeath=double
    hospitalizationDaysDeath=int
    hospitalizationDaysRecover=int
  />
```

#### Documentation (element)

Parameters for a path through the case-management tree (i.e. table row).


### Attributes

#### ID
```xml
ID=int
```

#### pDeath
```xml
pDeath=double
```
**Units:** None
**Min:** 0
**Max:** 1


The probability of death.
This probability is applied once-only for each case, irrespective of the branch (thus
entries with p=0 for UC cases are probably needed).


#### hospitalizationDaysDeath
```xml
hospitalizationDaysDeath=int
```
**Units:** Days
**Min:** 0


The median length of stay in hospital, given the patient dies directly from this event.
(Use median rather than a distribution because data should be more reliable and the effect
of heterogeneity should be small.)


#### hospitalizationDaysRecover
```xml
hospitalizationDaysRecover=int
```
**Units:** Days
**Min:** 0


The median length of stay in hospital, given the patient recovers from this event.
(Use median rather than a distribution because data should be more reliable and the effect
of heterogeneity should be small.)



<a name="elt-ImmediateOutcomes"></a> ImmediateOutcomes
======================================================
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
*   [drugRegimen](#elt-drugRegimen)
*   [initialACR](#elt-initialACR)
*   [compliance](#elt-compliance)
*   [nonCompliersEffective](#elt-nonCompliersEffective)
*   [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1)
*   [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)
*   [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2)
*   [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)
*   [pSequelaeInpatient](#elt-pSequelaeInpatient)

#### Documentation (type)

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



<a name="elt-drugRegimen"></a> drugRegimen
==========================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [drugRegimen](#elt-drugRegimen)

```xml
<drugRegimen
    firstLine=string
    secondLine=string
    inpatient=string
  />
```

#### Documentation (element)

Description of drug regimen


### Attributes

#### firstLine
```xml
firstLine=string
```
**Units:** Drug code


Code for first line drug


#### secondLine
```xml
secondLine=string
```
**Units:** Drug code


Code for second line drug


#### inpatient
```xml
inpatient=string
```
**Units:** Drug code


Code for drug used for treating
inpatients



<a name="elt-initialACR"></a> initialACR
========================================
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



<a name="elt-CQ"></a> CQ
========================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [CQ](#elt-CQ)

```xml
<CQ
    value=double
  />
```

#### Documentation (element)
Chloroquine

### Attributes

#### value
```xml
value=double
```

TODO


<a name="elt-SP"></a> SP
========================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SP](#elt-SP)

```xml
<SP
    value=double
  />
```

#### Documentation (element)

Sulphadoxine-pyrimethamine


### Attributes

#### value
```xml
value=double
```

TODO


<a name="elt-AQ"></a> AQ
========================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [AQ](#elt-AQ)

```xml
<AQ
    value=double
  />
```

#### Documentation (element)
Amodiaquine

### Attributes

#### value
```xml
value=double
```

TODO


<a name="elt-SPAQ"></a> SPAQ
============================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SPAQ](#elt-SPAQ)

```xml
<SPAQ
    value=double
  />
```

#### Documentation (element)

Sulphadoxine-pyrimethamine/Amodiaquine


### Attributes

#### value
```xml
value=double
```

TODO


<a name="elt-ACT"></a> ACT
==========================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [ACT](#elt-ACT)

```xml
<ACT
    value=double
  />
```

#### Documentation (element)

Artemisinine combination therapy


### Attributes

#### value
```xml
value=double
```

TODO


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

#### value
```xml
value=double
```

TODO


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

#### value
```xml
value=double
```

TODO


<a name="elt-compliance"></a> compliance
========================================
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



<a name="elt-nonCompliersEffective"></a> nonCompliersEffective
==============================================================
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

Effectiveness of treatment of non compliers



<a name="elt-pSeekOfficialCareUncomplicated1"></a> pSeekOfficialCareUncomplicated1
==================================================================================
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

#### value
```xml
value=double
```

TODO


<a name="elt-pSelfTreatUncomplicated"></a> pSelfTreatUncomplicated
==================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)

```xml
<pSelfTreatUncomplicated
    value=double
  />
```

#### Documentation (element)

Probability that a patient with uncomplicated
disease self-treats


### Attributes

#### value
```xml
value=double
```

TODO


<a name="elt-pSeekOfficialCareUncomplicated2"></a> pSeekOfficialCareUncomplicated2
==================================================================================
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

#### value
```xml
value=double
```

TODO


<a name="elt-pSeekOfficialCareSevere"></a> pSeekOfficialCareSevere
==================================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)

```xml
<pSeekOfficialCareSevere
    value=double
  />
```

#### Documentation (element)

Probability that a patient with severe disease
seeks official care


### Attributes

#### value
```xml
value=double
```

TODO


<a name="elt-pSequelaeInpatient"></a> pSequelaeInpatient
========================================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [pSequelaeInpatient](#elt-pSequelaeInpatient)

```xml
<pSequelaeInpatient>
IN THIS ORDER:
| ( <item ... /> )+
</pSequelaeInpatient>
```
*   [item](#elt-item)

#### Documentation (element)

List of age specific probabilities of sequelae
in inpatients.

Note: previously these ranges were silently remapped. To prevent
unexpected differences, there *must* be two groups, with maxAgeYrs
bounds 5 and 99 respectively.



<a name="elt-item"></a> item
============================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes) → [pSequelaeInpatient](#elt-pSequelaeInpatient) → [item](#elt-item)

```xml
<item
    maxAgeYrs=double
  />
```

### Attributes

#### maxAgeYrs
```xml
maxAgeYrs=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Upper bound of age group



<a name="elt-CFR"></a> CFR
==========================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [CFR](#elt-CFR)

```xml
<CFR>
IN THIS ORDER:
| ( <group ... /> )+
</CFR>
```
*   [group](#elt-group-3)


<a name="elt-group-3"></a> group
================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [CFR](#elt-CFR) → [group](#elt-group-3)

```xml
<group
    cfr=double
    lowerbound=double
  />
```

### Attributes

#### cfr
```xml
cfr=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1

Case fatality rate

#### lowerbound
```xml
lowerbound=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Lower bound of age group



<a name="elt-changeEIR"></a> changeEIR
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [changeEIR](#elt-changeEIR)

```xml
<changeEIR
    eipDuration=int
  >
IN THIS ORDER:
| ( <EIRDaily ... /> )+
</changeEIR>
```
*   [EIRDaily](#elt-EIRDaily)

#### Documentation (type)
Parameters for the non-vector transmission model.

### Attributes

#### eipDuration
```xml
eipDuration=int
```


The duration of sporogony in days



<a name="elt-EIRDaily"></a> EIRDaily
====================================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [nonVector](#elt-nonVector) → [EIRDaily](#elt-EIRDaily)

```xml
<EIRDaily
  [ origin=string ]
  >
    double
</EIRDaily>
```

#### Documentation (type)
Value of daily EIR; when multiple values are given for a single timestep they are averaged.

### Attributes

#### origin
```xml
origin=string
```


<a name="elt-MDA"></a> MDA
==========================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [MDA](#elt-MDA)

```xml
<MDA
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```

#### Documentation (element)

Description of mass drug deployment in the community.


### Attributes

#### maxAge
```xml
maxAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Maximum age of eligible individuals (defaults to 100)


#### minAge
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Minimum age of eligible individuals (defaults to 0)


#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention



<a name="elt-vaccinate"></a> vaccinate
======================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [vaccinate](#elt-vaccinate)

```xml
<vaccinate
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```

#### Documentation (element)

Description of vaccine deployment in the
community


### Attributes

#### maxAge
```xml
maxAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Maximum age of eligible individuals (defaults to 100)


#### minAge
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Minimum age of eligible individuals (defaults to 0)


#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention



<a name="elt-ITN-2"></a> ITN
============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [ITN](#elt-ITN-2)

```xml
<ITN
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```

#### Documentation (element)

Description of ITN deployment in the community


### Attributes

#### maxAge
```xml
maxAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Maximum age of eligible individuals (defaults to 100)


#### minAge
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Minimum age of eligible individuals (defaults to 0)


#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention



<a name="elt-IRS"></a> IRS
==========================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [IRS](#elt-IRS)

```xml
<IRS
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```

#### Documentation (element)

Description of IRS deployment in the community


### Attributes

#### maxAge
```xml
maxAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Maximum age of eligible individuals (defaults to 100)


#### minAge
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Minimum age of eligible individuals (defaults to 0)


#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention



<a name="elt-VectorAvailability"></a> VectorAvailability
========================================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [VectorAvailability](#elt-VectorAvailability)

```xml
<VectorAvailability
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```

#### Documentation (element)

Description of a mosquito detterent deployment in the community


### Attributes

#### maxAge
```xml
maxAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Maximum age of eligible individuals (defaults to 100)


#### minAge
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Minimum age of eligible individuals (defaults to 0)


#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention



<a name="elt-ipti-2"></a> ipti
==============================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [ipti](#elt-ipti-2)

```xml
<ipti
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```

#### Documentation (element)

List of age groups for IPTi distribution


### Attributes

#### maxAge
```xml
maxAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Maximum age of eligible individuals (defaults to 100)


#### minAge
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Minimum age of eligible individuals (defaults to 0)


#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention



<a name="elt-larviciding"></a> larviciding
==========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [larviciding](#elt-larviciding)

```xml
<larviciding>
IN THIS ORDER:
| ( <anopheles ... /> )+
</larviciding>
```
*   [anopheles](#elt-anopheles-2)

#### Documentation (element)

Simple larviciding intervention description.



<a name="elt-anopheles-2"></a> anopheles
========================================
→ [scenario](#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [larviciding](#elt-larviciding) → [anopheles](#elt-anopheles-2)

```xml
<anopheles
    mosquito=string
    effectiveness=double
    duration=int
  />
```

### Attributes

#### mosquito
```xml
mosquito=string
```

#### effectiveness
```xml
effectiveness=double
```
**Units:** none
**Min:** 0
**Max:** 1


Proportion to reduce emergence rates by.


#### duration
```xml
duration=int
```
**Units:** days
**Min:** 0
**Max:** inf


Number of days for which the intervention is active.



<a name="elt-healthSystem"></a> healthSystem
============================================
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
*   [EventScheduler](#elt-EventScheduler)
*   [ImmediateOutcomes](#elt-ImmediateOutcomes)
*   [CFR](#elt-CFR)

#### Documentation (type)

Generic description of health system, used to specify the default or a
replacement-as-intervention.

Contains a sub-element describing the particular health-system in use.
Health system data is here defined as data used to decide on a treatment
strategy, given a case requiring treatment.



<a name="elt-entoData"></a> entoData
====================================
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
*   [nonVector](#elt-nonVector)
*   [vector](#elt-vector)

#### Documentation (element)

Description of entomological data


#### Documentation (type)

Data for entomodel


### Attributes

#### name
```xml
name=string
```
**Units:** string


Name of entomology data



<a name="elt-nonVector"></a> nonVector
======================================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [nonVector](#elt-nonVector)

```xml
<nonVector
    eipDuration=int
  >
IN THIS ORDER:
| ( <EIRDaily ... /> )+
</nonVector>
```
*   [EIRDaily](#elt-EIRDaily)

#### Documentation (type)
Parameters for the non-vector transmission model.

### Attributes

#### eipDuration
```xml
eipDuration=int
```


The duration of sporogony in days



<a name="elt-vector"></a> vector
================================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector)

```xml
<vector>
IN THIS ORDER:
| ( <anopheles ... /> )+
| ( <nonHumanHosts ... /> )*
</vector>
```
*   [anopheles](#elt-anopheles-3)
*   [nonHumanHosts](#elt-nonHumanHosts-2)

#### Documentation (element)
Parameters for the vector transmission model.


<a name="elt-anopheles-3"></a> anopheles
========================================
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
*   [eir](#elt-eir)
*   [mosq](#elt-mosq)
*   [nonHumanHosts](#elt-nonHumanHosts)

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


<a name="elt-eir"></a> eir
==========================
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


<a name="elt-mosq"></a> mosq
============================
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


<a name="elt-nonHumanHosts"></a> nonHumanHosts
==============================================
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


<a name="elt-nonHumanHosts-2"></a> nonHumanHosts
================================================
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


<a name="elt-drugDescription"></a> drugDescription
==================================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription)

```xml
<drugDescription>
IN THIS ORDER:
| ( <drug ... /> )+
</drugDescription>
```
*   [drug](#elt-drug)

#### Documentation (element)

Drug model parameters



<a name="elt-drug"></a> drug
============================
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
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PD](#elt-PD)

```xml
<PD>
IN THIS ORDER:
| ( <allele ... /> )+
</PD>
```
*   [allele](#elt-allele)


<a name="elt-allele"></a> allele
================================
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


<a name="elt-initial_frequency"></a> initial_frequency
======================================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [initial_frequency](#elt-initial_frequency)

```xml
<initial_frequency>
    double
</initial_frequency>
```

#### Documentation (element)

Frequency, relative to the total frequency of all alleles for this drug/locus.



<a name="elt-max_killing_rate"></a> max_killing_rate
====================================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [max_killing_rate](#elt-max_killing_rate)

```xml
<max_killing_rate>
    double
</max_killing_rate>
```

#### Documentation (element)

k1 — Maximal parasite killing rate.



<a name="elt-IC50"></a> IC50
============================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [IC50](#elt-IC50)

```xml
<IC50>
    double
</IC50>
```

#### Documentation (element)

Half maximal effect concentration.



<a name="elt-slope"></a> slope
==============================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PD](#elt-PD) → [allele](#elt-allele) → [slope](#elt-slope)

```xml
<slope>
    double
</slope>
```

#### Documentation (element)

n — Slope of the concentration effect curve



<a name="elt-PK"></a> PK
========================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PK](#elt-PK)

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


<a name="elt-negligible_concentration"></a> negligible_concentration
====================================================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PK](#elt-PK) → [negligible_concentration](#elt-negligible_concentration)

```xml
<negligible_concentration>
    double
</negligible_concentration>
```

#### Documentation (element)

Concentration below which drug's effects are deemed negligible and can
be removed from simulation.



<a name="elt-half_life"></a> half_life
======================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PK](#elt-PK) → [half_life](#elt-half_life)

```xml
<half_life>
    double
</half_life>
```

#### Documentation (element)

Used to calculate elimintation rate (which is: ln(2) / half_life).



<a name="elt-vol_dist"></a> vol_dist
====================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drug](#elt-drug) → [PK](#elt-PK) → [vol_dist](#elt-vol_dist)

```xml
<vol_dist>
    double
</vol_dist>
```

#### Documentation (element)

Volume of Distribution



<a name="elt-model"></a> model
==============================
→ [scenario](#elt-scenario) → [model](#elt-model)

```xml
<model>
IN THIS ORDER:
|   <ModelOptions ... /> 
|   <clinical ... /> 
|   <parameters ... /> 
</model>
```
*   [ModelOptions](#elt-ModelOptions)
*   [clinical](#elt-clinical)
*   [parameters](#elt-parameters)

#### Documentation (element)

Encapsulation of all parameters which describe the model according
to which fitting is done.



<a name="elt-ModelOptions"></a> ModelOptions
============================================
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
include/util/ModelOptions.hpp and should also be in the wiki.



<a name="elt-clinical"></a> clinical
====================================
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical)

```xml
<clinical
    healthSystemMemory=int
  />
```

#### Documentation (type)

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



<a name="elt-parameters"></a> parameters
========================================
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
*   [parameter](#elt-parameter)

#### Documentation (element)

Parameters for mathematical model


#### Documentation (type)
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

