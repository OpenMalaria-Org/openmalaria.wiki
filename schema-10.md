# Generated schema 10 documentation 
This page is automatically generated from the following schema file: `scenario_10.xsd`.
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
*  [demography](#elt-demography)
*  [monitoring](#elt-monitoring)
*  [interventions](schema-10-intervs#elt-interventions)
*  [caseManagements](#elt-caseManagements)
*  [healthSystem](#elt-healthSystem)
*  [entoData](#elt-entoData)
*  [drugDescription](#elt-drugDescription)
*  [parameters](#elt-parameters)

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
|   <surveys ... /> 
|   <ageGroup ... /> 
</monitoring>
```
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
# <a name="elt-surveys"></a> surveys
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
#### summaryOption
```xml
summaryOption=int
```
**Units:** Code


Requested output variables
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


Survey time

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
# <a name="elt-drugRegimen"></a> drugRegimen
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [drugRegimen](#elt-drugRegimen)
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
# <a name="elt-initialACR"></a> initialACR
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
*  [CQ](schema-10-intervs#elt-CQ)
*  [SP](schema-10-intervs#elt-SP)
*  [AQ](schema-10-intervs#elt-AQ)
*  [SPAQ](schema-10-intervs#elt-SPAQ)
*  [ACT](schema-10-intervs#elt-ACT)
*  [QN](schema-10-intervs#elt-QN)
*  [selfTreatment](schema-10-intervs#elt-selfTreatment)

#### Documentation (element)
**Units:** Proportion
**Min:** 0
**Max:** 1


Initial cure rate

# <a name="elt-compliance"></a> compliance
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
*  [CQ](schema-10-intervs#elt-CQ)
*  [SP](schema-10-intervs#elt-SP)
*  [AQ](schema-10-intervs#elt-AQ)
*  [SPAQ](schema-10-intervs#elt-SPAQ)
*  [ACT](schema-10-intervs#elt-ACT)
*  [QN](schema-10-intervs#elt-QN)
*  [selfTreatment](schema-10-intervs#elt-selfTreatment)

#### Documentation (element)
**Units:** Proportion
**Min:** 0
**Max:** 1


Adherence to treatment

# <a name="elt-nonCompliersEffective"></a> nonCompliersEffective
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
*  [CQ](schema-10-intervs#elt-CQ)
*  [SP](schema-10-intervs#elt-SP)
*  [AQ](schema-10-intervs#elt-AQ)
*  [SPAQ](schema-10-intervs#elt-SPAQ)
*  [ACT](schema-10-intervs#elt-ACT)
*  [QN](schema-10-intervs#elt-QN)
*  [selfTreatment](schema-10-intervs#elt-selfTreatment)

#### Documentation (element)
**Units:** Proportion
**Min:** 0
**Max:** 1


Effectiveness of treatment of non compliers

# <a name="elt-pSeekOfficialCareUncomplicated1"></a> pSeekOfficialCareUncomplicated1
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1)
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
#### value
```xml
value=double
```

TODO
# <a name="elt-pSelfTreatUncomplicated"></a> pSelfTreatUncomplicated
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)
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
#### value
```xml
value=double
```

TODO
# <a name="elt-pSeekOfficialCareUncomplicated2"></a> pSeekOfficialCareUncomplicated2
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2)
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
#### value
```xml
value=double
```

TODO
# <a name="elt-pSeekOfficialCareSevere"></a> pSeekOfficialCareSevere
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)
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
seeks official care

### Attributes
#### value
```xml
value=double
```

TODO
# <a name="elt-pSequelaeInpatient"></a> pSequelaeInpatient
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [pSequelaeInpatient](#elt-pSequelaeInpatient)
```xml
<pSequelaeInpatient>
IN THIS ORDER:
| ( <item ... /> )+
</pSequelaeInpatient>
```
*  [item](schema-10-intervs#elt-item)

#### Documentation (element)
**Units:** List of elements


List of age specific probabilities of sequelae
in inpatients

# <a name="elt-CFR"></a> CFR
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [CFR](#elt-CFR)
```xml
<CFR>
IN THIS ORDER:
| ( <group ... /> )+
</CFR>
```
*  [group](schema-10-intervs#elt-group-3)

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
**Units:** Number
**Min:** 1

Value of daily EIR
### Attributes
#### origin
```xml
origin=string
```
# <a name="elt-caseManagements"></a> caseManagements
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
*  [caseManagement](#elt-caseManagement)

#### Documentation (element)
**Units:** List of elements


List of case managment interventions

#### Documentation (type)
**Units:** List of elements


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
# <a name="elt-caseManagement"></a> caseManagement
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
*  [uc1](#elt-uc1)
*  [uc2](#elt-uc2)
*  [sev](#elt-sev)
*  [nmfP](#elt-nmfP)
*  [nmfNP](#elt-nmfNP)
*  [decisions](#elt-decisions)

#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-uc1"></a> uc1
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [uc1](#elt-uc1)
```xml
<uc1>
IN THIS ORDER:
| ( <endPoint ... /> )+
</uc1>
```
*  [endPoint](#elt-endPoint)

# <a name="elt-endPoint"></a> endPoint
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
# <a name="elt-uc2"></a> uc2
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [uc2](#elt-uc2)
```xml
<uc2>
IN THIS ORDER:
| ( <endPoint ... /> )+
</uc2>
```
*  [endPoint](#elt-endPoint)

# <a name="elt-sev"></a> sev
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [sev](#elt-sev)
```xml
<sev>
IN THIS ORDER:
| ( <endPoint ... /> )+
</sev>
```
*  [endPoint](#elt-endPoint)

# <a name="elt-nmfP"></a> nmfP
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [nmfP](#elt-nmfP)
```xml
<nmfP>
IN THIS ORDER:
| ( <endPoint ... /> )+
</nmfP>
```
*  [endPoint](#elt-endPoint)

# <a name="elt-nmfNP"></a> nmfNP
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [nmfNP](#elt-nmfNP)
```xml
<nmfNP>
IN THIS ORDER:
| ( <endPoint ... /> )+
</nmfNP>
```
*  [endPoint](#elt-endPoint)

# <a name="elt-decisions"></a> decisions
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [decisions](#elt-decisions)
```xml
<decisions>
IN THIS ORDER:
| ( <decision ... /> )+
</decisions>
```
*  [decision](#elt-decision)

# <a name="elt-decision"></a> decision
→ [scenario](#elt-scenario) → [caseManagements](#elt-caseManagements) → [caseManagement](#elt-caseManagement) → [decisions](#elt-decisions) → [decision](#elt-decision)
```xml
<decision
    id=int
  >
IN THIS ORDER:
| ( <medicate ... /> )+
</decision>
```
*  [medicate](#elt-medicate)

#### Documentation (element)
**Units:** List of elements


describes treatment
decisions, a list of medicate descisions.

### Attributes
#### id
```xml
id=int
```
**Units:** Number


Key of decision
# <a name="elt-medicate"></a> medicate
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
# <a name="elt-healthSystem"></a> healthSystem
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
*  [drugRegimen](#elt-drugRegimen)
*  [initialACR](#elt-initialACR)
*  [compliance](#elt-compliance)
*  [nonCompliersEffective](#elt-nonCompliersEffective)
*  [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1)
*  [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)
*  [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2)
*  [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)
*  [pSequelaeInpatient](#elt-pSequelaeInpatient)
*  [CFR](#elt-CFR)

#### Documentation (element)
**Units:** List of elements


Description of health system

#### Documentation (type)
**Units:** List of elements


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
</vector>
```
*  [anopheles](#elt-anopheles-3)

#### Documentation (element)
Parameters for the vector transmission model.
# <a name="elt-anopheles-3"></a> anopheles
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
*  [eir](#elt-eir)
*  [emergence](#elt-emergence)
*  [mosq](#elt-mosq)
*  [nonHumanHosts](#elt-nonHumanHosts)

### Attributes
#### mosquito
```xml
mosquito=string
```
# <a name="elt-eir"></a> eir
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
# <a name="elt-emergence"></a> emergence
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
*  [emergenceRate](#elt-emergenceRate)
*  [kappa](#elt-kappa)
*  [N_v](#elt-N_v)
*  [O_v](#elt-O_v)
*  [S_v](#elt-S_v)

#### Documentation (element)

Data to drive simulation from a pre-calculated emergence rate. Usually one of the eir
and emergence elements are provided. If just emergence data is given the simulation is
run from this; if both are given, the emergence rate is validated against the eir.

# <a name="elt-emergenceRate"></a> emergenceRate
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [emergenceRate](#elt-emergenceRate)
```xml
<emergenceRate>
IN THIS ORDER:
| ( <item ... /> )+
</emergenceRate>
```
*  [item](#elt-item-2)

#### Documentation (element)
**Units:** Mosquitoes per human
**Min:** 0
**Max:** inf


Mosquitoes emerging per day of the year, per human.

# <a name="elt-item-2"></a> item
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [emergenceRate](#elt-emergenceRate) → [item](#elt-item-2)
```xml
<item>
    double
</item>
```
# <a name="elt-kappa"></a> kappa
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [kappa](#elt-kappa)
```xml
<kappa>
IN THIS ORDER:
| ( <item ... /> )+
</kappa>
```
*  [item](#elt-item-2)

#### Documentation (element)
**Units:** 
**Min:** 0
**Max:** 1


Human infectivity (probability of infection of a mosquito biting a human) over last
mosqRestDuration+extrinsicIncubationPeriod days.

# <a name="elt-N_v"></a> N_v
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [N_v](#elt-N_v)
```xml
<N_v>
IN THIS ORDER:
| ( <item ... /> )+
</N_v>
```
*  [item](#elt-item-2)

#### Documentation (element)
**Units:** individuals
**Min:** 0
**Max:** inf


Total population of mosquitoes over the last
mosqRestDuration+extrinsicIncubationPeriod days, per human.

# <a name="elt-O_v"></a> O_v
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [O_v](#elt-O_v)
```xml
<O_v>
IN THIS ORDER:
| ( <item ... /> )+
</O_v>
```
*  [item](#elt-item-2)

#### Documentation (element)
**Units:** individuals
**Min:** 0
**Max:** inf


Population of infected mosquitoes over the last
mosqRestDuration+extrinsicIncubationPeriod days, per human.

# <a name="elt-S_v"></a> S_v
→ [scenario](#elt-scenario) → [entoData](#elt-entoData) → [vector](#elt-vector) → [anopheles](#elt-anopheles-3) → [emergence](#elt-emergence) → [S_v](#elt-S_v)
```xml
<S_v>
IN THIS ORDER:
| ( <item ... /> )+
</S_v>
```
*  [item](#elt-item-2)

#### Documentation (element)
**Units:** individuals
**Min:** 0
**Max:** inf


Population of infectious mosquitoes over the last
mosqRestDuration+extrinsicIncubationPeriod days, per human.

# <a name="elt-mosq"></a> mosq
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
# <a name="elt-nonHumanHosts"></a> nonHumanHosts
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
**Units:** List of elements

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
# <a name="elt-drugDescription"></a> drugDescription
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription)
```xml
<drugDescription>
IN THIS ORDER:
|   <genome ... /> 
|   <drugs ... /> 
</drugDescription>
```
*  [genome](#elt-genome)
*  [drugs](#elt-drugs)

#### Documentation (element)
**Units:** List of elements


Drug model parameters

# <a name="elt-genome"></a> genome
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome)
```xml
<genome>
IN THIS ORDER:
|   <content ... /> 
|   <distribution ... /> 
</genome>
```
*  [content](#elt-content)
*  [distribution](#elt-distribution)

# <a name="elt-content"></a> content
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome) → [content](#elt-content)
```xml
<content>
IN THIS ORDER:
| ( <gene ... /> )+
</content>
```
*  [gene](#elt-gene)

# <a name="elt-gene"></a> gene
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome) → [content](#elt-content) → [gene](#elt-gene)
```xml
<gene
    name=string
  >
IN THIS ORDER:
| ( <mutation ... /> )+
</gene>
```
*  [mutation](#elt-mutation)

### Attributes
#### name
```xml
name=string
```
# <a name="elt-mutation"></a> mutation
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
# <a name="elt-distribution"></a> distribution
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome) → [distribution](#elt-distribution)
```xml
<distribution>
IN THIS ORDER:
| ( <genomeInstance ... /> )+
</distribution>
```
*  [genomeInstance](#elt-genomeInstance)

# <a name="elt-genomeInstance"></a> genomeInstance
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [genome](#elt-genome) → [distribution](#elt-distribution) → [genomeInstance](#elt-genomeInstance)
```xml
<genomeInstance
    proportion=integer
  >
IN THIS ORDER:
| ( <allele ... /> )+
</genomeInstance>
```
*  [allele](#elt-allele)

### Attributes
#### proportion
```xml
proportion=integer
```
# <a name="elt-allele"></a> allele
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
# <a name="elt-drugs"></a> drugs
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs)
```xml
<drugs
  [ synergy=string ]
  >
IN THIS ORDER:
|   <compound ... /> 
</drugs>
```
*  [compound](#elt-compound)

### Attributes
#### synergy
```xml
synergy=string
```
# <a name="elt-compound"></a> compound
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
*  [pk](#elt-pk)
*  [pd](#elt-pd)

### Attributes
#### acronym
```xml
acronym=string
```
#### name
```xml
name=string
```
# <a name="elt-pk"></a> pk
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound) → [pk](#elt-pk)
```xml
<pk>
</pk>
```
*  [ageGroup](#elt-ageGroup-3)

# <a name="elt-ageGroup-3"></a> ageGroup
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound) → [pk](#elt-pk) → [ageGroup](#elt-ageGroup-3)
```xml
<ageGroup
    F=integer
    Vd=double
    t12=integer
  [ minAge=double ]
  />
```
### Attributes
#### F
```xml
F=integer
```

Bioavailability (unsure of the units we will be
using)
#### Vd
```xml
Vd=double
```

Volume of Distribution (l/kg)
#### t12
```xml
t12=integer
```
**Units:** Number


Half-life (days)
#### minAge
```xml
minAge=double
```
# <a name="elt-pd"></a> pd
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound) → [pd](#elt-pd)
```xml
<pd>
IN THIS ORDER:
| ( <genomeRule ... /> )+
</pd>
```
*  [genomeRule](#elt-genomeRule)

# <a name="elt-genomeRule"></a> genomeRule
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound) → [pd](#elt-pd) → [genomeRule](#elt-genomeRule)
```xml
<genomeRule>
</genomeRule>
```
*  [matchMutation](#elt-matchMutation)
*  [ageGroup](#elt-ageGroup-4)

# <a name="elt-matchMutation"></a> matchMutation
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
# <a name="elt-ageGroup-4"></a> ageGroup
→ [scenario](#elt-scenario) → [drugDescription](#elt-drugDescription) → [drugs](#elt-drugs) → [compound](#elt-compound) → [pd](#elt-pd) → [genomeRule](#elt-genomeRule) → [ageGroup](#elt-ageGroup-4)
```xml
<ageGroup
    c50=integer
    k1=double
    n=integer
  [ minAge=double ]
  />
```
### Attributes
#### c50
```xml
c50=integer
```

Half maximal effect concentration (mg/l)
#### k1
```xml
k1=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Maximal parasite killing rate (per day)
#### n
```xml
n=integer
```

Slope of the concentration effect curve (no units)
#### minAge
```xml
minAge=double
```
# <a name="elt-parameters"></a> parameters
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
*  [parameter](#elt-parameter)

#### Documentation (element)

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
