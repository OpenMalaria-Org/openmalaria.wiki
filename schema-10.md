Generated schema 10 documentation
=================================
This page is automatically generated from the following schema file: `scenario_10.xsd`.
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
    simulationDuration=int
    modelVersion=int
    wuID=int
    assimMode=("0" or "1")
    mode=("2" or "3" or "4")
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:noNamespaceSchemaLocation="scenario_10.xsd"
  >
IN THIS ORDER:
|   <demography ... /> 
|   <monitoring ... /> 
|   <interventions ... /> 
| [ <caseManagements ... /> ]
| [ <healthSystem ... /> ]
|   <entoData ... /> 
| [ <drugDescription ... /> ]
|   <parameters ... /> 
</scenario>
```
*   [demography](#elt-demography)
*   [monitoring](#elt-monitoring)
*   [interventions](#elt-interventions)
*   [caseManagements](#elt-caseManagements)
*   [healthSystem](#elt-healthSystem)
*   [entoData](#elt-entoData)
*   [drugDescription](#elt-drugDescription)
*   [parameters](#elt-parameters)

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

#### simulationDuration
```xml
simulationDuration=int
```
**Units:** Time steps
**Min:** 1
**Max:** 36500


Duration of main simulation


#### modelVersion
```xml
modelVersion=int
```
**Units:** Code
**Min:** 0
**Max:** 100000000

Model Version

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
|   <surveys ... /> 
|   <ageGroup ... /> 
</monitoring>
```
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



<a name="elt-surveys"></a> surveys
==================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys)

```xml
<surveys
    detectionLimit=double
    summaryOption=int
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


#### summaryOption
```xml
summaryOption=int
```
**Units:** Code


Requested output variables



<a name="elt-surveyTime"></a> surveyTime
========================================
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys) → [surveyTime](#elt-surveyTime)

```xml
<surveyTime>
    int
</surveyTime>
```

#### Documentation (element)

Survey time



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
| ( <vaccineDescription ... /> ){0,3}
| [ <iptiDescription ... /> ]
| ( <anopheles ... /> )*
| [ <continuous ... /> ]
| [ <timed ... /> ]
</interventions>
```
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
<changeHS
    name=string
    healthSystemMemory=int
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
|   <CFR ... /> 
</changeHS>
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
*   [CFR](#elt-CFR)

#### Documentation (type)

Description of health system


### Attributes

#### name
```xml
name=string
```
**Units:** string


Name of health system


#### healthSystemMemory
```xml
healthSystemMemory=int
```
**Units:** Time steps
**Min:** 1
**Max:** 100


Follow-up period during which a recurrence is
considered to be a treatment failure



<a name="elt-drugRegimen"></a> drugRegimen
==========================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [drugRegimen](#elt-drugRegimen)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [initialACR](#elt-initialACR)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [initialACR](#elt-initialACR) → [CQ](#elt-CQ)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [initialACR](#elt-initialACR) → [SP](#elt-SP)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [initialACR](#elt-initialACR) → [AQ](#elt-AQ)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [initialACR](#elt-initialACR) → [SPAQ](#elt-SPAQ)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [initialACR](#elt-initialACR) → [ACT](#elt-ACT)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [initialACR](#elt-initialACR) → [QN](#elt-QN)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [initialACR](#elt-initialACR) → [selfTreatment](#elt-selfTreatment)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [compliance](#elt-compliance)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [nonCompliersEffective](#elt-nonCompliersEffective)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)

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
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSequelaeInpatient](#elt-pSequelaeInpatient)

```xml
<pSequelaeInpatient>
IN THIS ORDER:
| ( <item ... /> )+
</pSequelaeInpatient>
```
*   [item](#elt-item)

#### Documentation (element)

List of age specific probabilities of sequelae
in inpatients



<a name="elt-item"></a> item
============================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSequelaeInpatient](#elt-pSequelaeInpatient) → [item](#elt-item)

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
Value of daily EIR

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

Description of mass drug deployment in the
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



<a name="elt-caseManagements"></a> caseManagements
==================================================
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements)

```xml
<caseManagements
    name=string
    reportingPeriodMemory=int
  >
IN THIS ORDER:
| ( <caseManagement ... /> )+
</caseManagements>
```
*   [caseManagement](#elt-caseManagement)

#### Documentation (element)

List of case managment interventions


#### Documentation (type)

List of age-specific case managment descriptions


### Attributes

#### name
```xml
name=string
```
**Units:** string


Name of age specific intervention


#### reportingPeriodMemory
```xml
reportingPeriodMemory=int
```
**Units:** Time steps
**Min:** 1
**Max:** 100


Follow-up period during which a recurrence is
considered to be a treatment failure



<a name="elt-caseManagement"></a> caseManagement
================================================
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement)

```xml
<caseManagement
    maxAgeYrs=decimal
  >
IN THIS ORDER:
|   <uc1 ... /> 
|   <uc2 ... /> 
|   <sev ... /> 
|   <nmfP ... /> 
|   <nmfNP ... /> 
|   <decisions ... /> 
</caseManagement>
```
*   [uc1](#elt-uc1)
*   [uc2](#elt-uc2)
*   [sev](#elt-sev)
*   [nmfP](#elt-nmfP)
*   [nmfNP](#elt-nmfNP)
*   [decisions](#elt-decisions)

#### Documentation (element)

Age-specific case management description,
describes entry-points and decisions, with
entry-point-specific decision probabilities


### Attributes

#### maxAgeYrs
```xml
maxAgeYrs=decimal
```
**Units:** Years
**Min:** 0
**Max:** 100


Upper bound of age group



<a name="elt-uc1"></a> uc1
==========================
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [uc1](#elt-uc1)

```xml
<uc1>
IN THIS ORDER:
| ( <endPoint ... /> )+
</uc1>
```
*   [endPoint](#elt-endPoint)


<a name="elt-endPoint"></a> endPoint
====================================
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [uc1](#elt-uc1) → [endPoint](#elt-endPoint)

```xml
<endPoint
    decision=int
    p=double
  />
```

### Attributes

#### decision
```xml
decision=int
```


Foreign key reference to outcome node


#### p
```xml
p=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Probability of outcome



<a name="elt-uc2"></a> uc2
==========================
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [uc2](#elt-uc2)

```xml
<uc2>
IN THIS ORDER:
| ( <endPoint ... /> )+
</uc2>
```
*   [endPoint](#elt-endPoint)


<a name="elt-sev"></a> sev
==========================
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [sev](#elt-sev)

```xml
<sev>
IN THIS ORDER:
| ( <endPoint ... /> )+
</sev>
```
*   [endPoint](#elt-endPoint)


<a name="elt-nmfP"></a> nmfP
============================
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [nmfP](#elt-nmfP)

```xml
<nmfP>
IN THIS ORDER:
| ( <endPoint ... /> )+
</nmfP>
```
*   [endPoint](#elt-endPoint)


<a name="elt-nmfNP"></a> nmfNP
==============================
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [nmfNP](#elt-nmfNP)

```xml
<nmfNP>
IN THIS ORDER:
| ( <endPoint ... /> )+
</nmfNP>
```
*   [endPoint](#elt-endPoint)


<a name="elt-decisions"></a> decisions
======================================
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [decisions](#elt-decisions)

```xml
<decisions>
IN THIS ORDER:
| ( <decision ... /> )+
</decisions>
```
*   [decision](#elt-decision)


<a name="elt-decision"></a> decision
====================================
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [decisions](#elt-decisions) → [decision](#elt-decision)

```xml
<decision
    id=int
  >
IN THIS ORDER:
| ( <medicate ... /> )+
</decision>
```
*   [medicate](#elt-medicate)

#### Documentation (element)

describes treatment
decisions, a list of medicate descisions.


### Attributes

#### id
```xml
id=int
```
**Units:** Number

Key of decision


<a name="elt-medicate"></a> medicate
====================================
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [decisions](#elt-decisions) → [decision](#elt-decision) → [medicate](#elt-medicate)

```xml
<medicate
    name=string
    qty=double
    time=int
  />
```

### Attributes

#### name
```xml
name=string
```
**Units:** string


Name of drug compound


#### qty
```xml
qty=double
```
**Units:** Number

Quantity of drug compound

#### time
```xml
time=int
```
**Units:** Number
**Min:** 1
**Max:** 10000


Time step of intervention



<a name="elt-healthSystem"></a> healthSystem
============================================
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem)

```xml
<healthSystem
    name=string
    healthSystemMemory=int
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
|   <CFR ... /> 
</healthSystem>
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
*   [CFR](#elt-CFR)

#### Documentation (element)

Description of health system


#### Documentation (type)

Description of health system


### Attributes

#### name
```xml
name=string
```
**Units:** string


Name of health system


#### healthSystemMemory
```xml
healthSystemMemory=int
```
**Units:** Time steps
**Min:** 1
**Max:** 100


Follow-up period during which a recurrence is
considered to be a treatment failure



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
</vector>
```
*   [anopheles](#elt-anopheles-3)

#### Documentation (element)
Parameters for the vector transmission model.


<a name="elt-anopheles-3"></a> anopheles
========================================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3)

```xml
<anopheles
    mosquito=string
  >
IN THIS ORDER:
| [ <eir ... /> ]
| [ <emergence ... /> ]
|   <mosq ... /> 
| ( <nonHumanHosts ... /> )*
</anopheles>
```
*   [eir](#elt-eir)
*   [emergence](#elt-emergence)
*   [mosq](#elt-mosq)
*   [nonHumanHosts](#elt-nonHumanHosts)

### Attributes

#### mosquito
```xml
mosquito=string
```


<a name="elt-eir"></a> eir
==========================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [eir](#elt-eir)

```xml
<eir
    a0=double
    a1=double
    a2=double
    b1=double
    b2=double
    EIRRotateAngle=double
  />
```

#### Documentation (element)

Description of entomological inoculation rate. Usually one of the eir and emergence
elements are provided. If both are given, the emergence rate is validated against the
eir. Providing an eir allows emergence rate calculations when emergence-rate data is
not provided or not valid.


### Attributes

#### a0
```xml
a0=double
```

#### a1
```xml
a1=double
```

#### a2
```xml
a2=double
```

#### b1
```xml
b1=double
```

#### b2
```xml
b2=double
```

#### EIRRotateAngle
```xml
EIRRotateAngle=double
```


<a name="elt-emergence"></a> emergence
======================================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence)

```xml
<emergence>
IN THIS ORDER:
|   <emergenceRate ... /> 
|   <kappa ... /> 
|   <N_v ... /> 
|   <O_v ... /> 
|   <S_v ... /> 
</emergence>
```
*   [emergenceRate](#elt-emergenceRate)
*   [kappa](#elt-kappa)
*   [N_v](#elt-N_v)
*   [O_v](#elt-O_v)
*   [S_v](#elt-S_v)

#### Documentation (element)

Data to drive simulation from a pre-calculated emergence rate. Usually one of the eir
and emergence elements are provided. If just emergence data is given the simulation is
run from this; if both are given, the emergence rate is validated against the eir.



<a name="elt-emergenceRate"></a> emergenceRate
==============================================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [emergenceRate](#elt-emergenceRate)

```xml
<emergenceRate>
IN THIS ORDER:
| ( <item ... /> )+
</emergenceRate>
```
*   [item](#elt-item-2)

#### Documentation (element)

Mosquitoes emerging per day of the year, per human.



<a name="elt-item-2"></a> item
==============================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [emergenceRate](#elt-emergenceRate) → [item](#elt-item-2)

```xml
<item>
    double
</item>
```


<a name="elt-kappa"></a> kappa
==============================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [kappa](#elt-kappa)

```xml
<kappa>
IN THIS ORDER:
| ( <item ... /> )+
</kappa>
```
*   [item](#elt-item-2)

#### Documentation (element)

Human infectivity (probability of infection of a mosquito biting a human) over last
mosqRestDuration+extrinsicIncubationPeriod days.



<a name="elt-N_v"></a> N_v
==========================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [N_v](#elt-N_v)

```xml
<N_v>
IN THIS ORDER:
| ( <item ... /> )+
</N_v>
```
*   [item](#elt-item-2)

#### Documentation (element)

Total population of mosquitoes over the last
mosqRestDuration+extrinsicIncubationPeriod days, per human.



<a name="elt-O_v"></a> O_v
==========================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [O_v](#elt-O_v)

```xml
<O_v>
IN THIS ORDER:
| ( <item ... /> )+
</O_v>
```
*   [item](#elt-item-2)

#### Documentation (element)

Population of infected mosquitoes over the last
mosqRestDuration+extrinsicIncubationPeriod days, per human.



<a name="elt-S_v"></a> S_v
==========================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [S_v](#elt-S_v)

```xml
<S_v>
IN THIS ORDER:
| ( <item ... /> )+
</S_v>
```
*   [item](#elt-item-2)

#### Documentation (element)

Population of infectious mosquitoes over the last
mosqRestDuration+extrinsicIncubationPeriod days, per human.



<a name="elt-mosq"></a> mosq
============================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [mosq](#elt-mosq)

```xml
<mosq
    mosqRestDuration=int
    extrinsicIncubationPeriod=int
    mosqSeekingDeathRate=double
    mosqSeekingDuration=double
    mosqEntoAvailability=double
    mosqProbBiting=double
    mosqProbFindRestSite=double
    mosqProbResting=double
    mosqProbOvipositing=double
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

#### mosqSeekingDeathRate
```xml
mosqSeekingDeathRate=double
```

#### mosqSeekingDuration
```xml
mosqSeekingDuration=double
```

#### mosqEntoAvailability
```xml
mosqEntoAvailability=double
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


<a name="elt-nonHumanHosts"></a> nonHumanHosts
==============================================
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [nonHumanHosts](#elt-nonHumanHosts)

```xml
<nonHumanHosts
    name=string
    mosqEntoAvailability=double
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

#### mosqEntoAvailability
```xml
mosqEntoAvailability=double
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


<a name="elt-drugDescription"></a> drugDescription
==================================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription)

```xml
<drugDescription>
IN THIS ORDER:
|   <genome ... /> 
|   <drugs ... /> 
</drugDescription>
```
*   [genome](#elt-genome)
*   [drugs](#elt-drugs)

#### Documentation (element)

Drug model parameters



<a name="elt-genome"></a> genome
================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome)

```xml
<genome>
IN THIS ORDER:
|   <content ... /> 
|   <distribution ... /> 
</genome>
```
*   [content](#elt-content)
*   [distribution](#elt-distribution)


<a name="elt-content"></a> content
==================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome) → [content](#elt-content)

```xml
<content>
IN THIS ORDER:
| ( <gene ... /> )+
</content>
```
*   [gene](#elt-gene)


<a name="elt-gene"></a> gene
============================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome) → [content](#elt-content) → [gene](#elt-gene)

```xml
<gene
    name=string
  >
IN THIS ORDER:
| ( <mutation ... /> )+
</gene>
```
*   [mutation](#elt-mutation)

### Attributes

#### name
```xml
name=string
```


<a name="elt-mutation"></a> mutation
====================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome) → [content](#elt-content) → [gene](#elt-gene) → [mutation](#elt-mutation)

```xml
<mutation
    cost=double
    position=integer
  />
```

### Attributes

#### cost
```xml
cost=double
```

#### position
```xml
position=integer
```


<a name="elt-distribution"></a> distribution
============================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome) → [distribution](#elt-distribution)

```xml
<distribution>
IN THIS ORDER:
| ( <genomeInstance ... /> )+
</distribution>
```
*   [genomeInstance](#elt-genomeInstance)


<a name="elt-genomeInstance"></a> genomeInstance
================================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome) → [distribution](#elt-distribution) → [genomeInstance](#elt-genomeInstance)

```xml
<genomeInstance
    proportion=integer
  >
IN THIS ORDER:
| ( <allele ... /> )+
</genomeInstance>
```
*   [allele](#elt-allele)

### Attributes

#### proportion
```xml
proportion=integer
```


<a name="elt-allele"></a> allele
================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome) → [distribution](#elt-distribution) → [genomeInstance](#elt-genomeInstance) → [allele](#elt-allele)

```xml
<allele
    mutations=integer
    name=string
  />
```

### Attributes

#### mutations
```xml
mutations=integer
```

#### name
```xml
name=string
```


<a name="elt-drugs"></a> drugs
==============================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs)

```xml
<drugs
  [ synergy=string ]
  >
IN THIS ORDER:
|   <compound ... /> 
</drugs>
```
*   [compound](#elt-compound)

### Attributes

#### synergy
```xml
synergy=string
```


<a name="elt-compound"></a> compound
====================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound)

```xml
<compound
    acronym=string
    name=string
  >
IN THIS ORDER:
|   <pk ... /> 
|   <pd ... /> 
</compound>
```
*   [pk](#elt-pk)
*   [pd](#elt-pd)

### Attributes

#### acronym
```xml
acronym=string
```

#### name
```xml
name=string
```


<a name="elt-pk"></a> pk
========================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound) → [pk](#elt-pk)

```xml
<pk>
</pk>
```
*   [ageGroup](#elt-ageGroup-3)


<a name="elt-ageGroup-3"></a> ageGroup
======================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound) → [pk](#elt-pk) → [ageGroup](#elt-ageGroup-3)

```xml
<ageGroup
  [ minAge=double ]
  />
```

### Attributes

#### minAge
```xml
minAge=double
```


<a name="elt-pd"></a> pd
========================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound) → [pd](#elt-pd)

```xml
<pd>
IN THIS ORDER:
| ( <genomeRule ... /> )+
</pd>
```
*   [genomeRule](#elt-genomeRule)


<a name="elt-genomeRule"></a> genomeRule
========================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound) → [pd](#elt-pd) → [genomeRule](#elt-genomeRule)

```xml
<genomeRule>
</genomeRule>
```
*   [matchMutation](#elt-matchMutation)
*   [ageGroup](#elt-ageGroup-4)


<a name="elt-matchMutation"></a> matchMutation
==============================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound) → [pd](#elt-pd) → [genomeRule](#elt-genomeRule) → [matchMutation](#elt-matchMutation)

```xml
<matchMutation
    present=boolean
    gene=string
    pos=integer
  />
```

### Attributes

#### present
```xml
present=boolean
```

#### gene
```xml
gene=string
```

#### pos
```xml
pos=integer
```


<a name="elt-ageGroup-4"></a> ageGroup
======================================
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound) → [pd](#elt-pd) → [genomeRule](#elt-genomeRule) → [ageGroup](#elt-ageGroup-4)

```xml
<ageGroup
  [ minAge=double ]
  />
```

### Attributes

#### minAge
```xml
minAge=double
```


<a name="elt-parameters"></a> parameters
========================================
→ [scenario](#elt-scenario) → [parameters](#elt-parameters)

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
→ [scenario](#elt-scenario) → [parameters](#elt-parameters) → [parameter](#elt-parameter)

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

