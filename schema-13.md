# Generated schema 13 documentation 
This page is automatically generated from the following schema file: `scenario_13.xsd`.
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
    xsi:noNamespaceSchemaLocation="scenario_13.xsd"
  >
IN THIS ORDER:
|   <ModelOptions ... /> 
|   <demography ... /> 
|   <monitoring ... /> 
|   <interventions ... /> 
| EXACTLY ONE OF:
| |   <EventScheduler ... /> 
| |   <healthSystem ... /> 
|   <entoData ... /> 
| [ <drugDescription ... /> ]
|   <parameters ... /> 
</scenario>
```
*  [ModelOptions](#elt-ModelOptions)
*  [demography](#elt-demography)
*  [monitoring](#elt-monitoring)
*  [interventions](schema-13-intervs#elt-interventions)
*  [EventScheduler](#elt-EventScheduler)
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
# <a name="elt-ModelOptions"></a> ModelOptions
→ [scenario](#elt-scenario) → [ModelOptions](#elt-ModelOptions)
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

# <a name="elt-option"></a> option
→ [scenario](#elt-scenario) → [ModelOptions](#elt-ModelOptions) → [option](#elt-option)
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
*  [CQ](schema-13-intervs#elt-CQ)
*  [SP](schema-13-intervs#elt-SP)
*  [AQ](schema-13-intervs#elt-AQ)
*  [SPAQ](schema-13-intervs#elt-SPAQ)
*  [ACT](schema-13-intervs#elt-ACT)
*  [QN](schema-13-intervs#elt-QN)
*  [selfTreatment](schema-13-intervs#elt-selfTreatment)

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
*  [CQ](schema-13-intervs#elt-CQ)
*  [SP](schema-13-intervs#elt-SP)
*  [AQ](schema-13-intervs#elt-AQ)
*  [SPAQ](schema-13-intervs#elt-SPAQ)
*  [ACT](schema-13-intervs#elt-ACT)
*  [QN](schema-13-intervs#elt-QN)
*  [selfTreatment](schema-13-intervs#elt-selfTreatment)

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
*  [CQ](schema-13-intervs#elt-CQ)
*  [SP](schema-13-intervs#elt-SP)
*  [AQ](schema-13-intervs#elt-AQ)
*  [SPAQ](schema-13-intervs#elt-SPAQ)
*  [ACT](schema-13-intervs#elt-ACT)
*  [QN](schema-13-intervs#elt-QN)
*  [selfTreatment](schema-13-intervs#elt-selfTreatment)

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
*  [item](schema-13-intervs#elt-item)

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
*  [group](schema-13-intervs#elt-group-3)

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
# <a name="elt-EventScheduler"></a> EventScheduler
→ [scenario](#elt-scenario) → [EventScheduler](#elt-EventScheduler)
```xml
<EventScheduler
    healthSystemMemory=int
  >
IN THIS ORDER:
|   <CaseManagementTree ... /> 
|   <ClinicalOutcomes ... /> 
</EventScheduler>
```
*  [CaseManagementTree](#elt-CaseManagementTree)
*  [ClinicalOutcomes](#elt-ClinicalOutcomes)

#### Documentation (element)
**Units:** List of elements


Description of case management and clinical events.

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
# <a name="elt-CaseManagementTree"></a> CaseManagementTree
→ [scenario](#elt-scenario) → [EventScheduler](#elt-EventScheduler) → [CaseManagementTree](#elt-CaseManagementTree)
```xml
<CaseManagementTree
    mask=int
  >
IN THIS ORDER:
| ( <CM_pBranchSet ... /> )*
| ( <CM_leaf ... /> )+
</CaseManagementTree>
```
*  [CM_pBranchSet](#elt-CM_pBranchSet)
*  [CM_leaf](#elt-CM_leaf)

#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-CM_pBranchSet"></a> CM_pBranchSet
→ [scenario](#elt-scenario) → [EventScheduler](#elt-EventScheduler) → [CaseManagementTree](#elt-CaseManagementTree) → [CM_pBranchSet](#elt-CM_pBranchSet)
```xml
<CM_pBranchSet
    ID=int
  >
IN THIS ORDER:
| ( <CM_pBranch ... /> )+
</CM_pBranchSet>
```
*  [CM_pBranch](#elt-CM_pBranch)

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
# <a name="elt-CM_pBranch"></a> CM_pBranch
→ [scenario](#elt-scenario) → [EventScheduler](#elt-EventScheduler) → [CaseManagementTree](#elt-CaseManagementTree) → [CM_pBranchSet](#elt-CM_pBranchSet) → [CM_pBranch](#elt-CM_pBranch)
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
# <a name="elt-CM_leaf"></a> CM_leaf
→ [scenario](#elt-scenario) → [EventScheduler](#elt-EventScheduler) → [CaseManagementTree](#elt-CaseManagementTree) → [CM_leaf](#elt-CM_leaf)
```xml
<CM_leaf
    ID=int
  >
IN THIS ORDER:
| ( <medicate ... /> )*
</CM_leaf>
```
*  [medicate](#elt-medicate)

#### Documentation (element)

End points of the case management tree, listing treatments.

### Attributes
#### ID
```xml
ID=int
```
**Units:** ID


Decision identifier.
# <a name="elt-medicate"></a> medicate
→ [scenario](#elt-scenario) → [EventScheduler](#elt-EventScheduler) → [CaseManagementTree](#elt-CaseManagementTree) → [CM_leaf](#elt-CM_leaf) → [medicate](#elt-medicate)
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


Abbreviated name of drug compound
#### qty
```xml
qty=double
```
**Units:** mg


Quantity of drug compound
#### time
```xml
time=int
```
**Units:** Minutes
**Min:** 0


Number of minutes past start of timestep the drug is medicated at (usually 0).
# <a name="elt-ClinicalOutcomes"></a> ClinicalOutcomes
→ [scenario](#elt-scenario) → [EventScheduler](#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes)
```xml
<ClinicalOutcomes
    severeMask=int
  >
IN THIS ORDER:
| ( <outcomes ... /> )+
</ClinicalOutcomes>
```
*  [outcomes](#elt-outcomes)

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
# <a name="elt-outcomes"></a> outcomes
→ [scenario](#elt-scenario) → [EventScheduler](#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [outcomes](#elt-outcomes)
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


Description of (old) health system model.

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
