# Generated schema 15 documentation (interventions)
This page is automatically generated from the following schema file: `scenario_15.xsd`.
I recommend against editing it because edits will likely be lost later.

Key:
```
  abc           required (one)
[ def ]         optional (zero or one)
( ghi )*        any number (zero or more)
( jkl )+        at least one
( mno ){2,inf}  two or more occurrences
```
# <a name="elt-interventions"></a> interventions
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions)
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
*  [MDADescription](#elt-MDADescription)
*  [vaccineDescription](#elt-vaccineDescription)
*  [iptiDescription](#elt-iptiDescription)
*  [anopheles](#elt-anopheles)
*  [continuous](#elt-continuous)
*  [timed](#elt-timed)

#### Documentation (element)
**Units:** List of elements


List of interventions

#### Documentation (type)
**Units:** List of elements

List of interventions
### Attributes
#### name
```xml
name=string
```
**Units:** string


Name of age specific intervention
# <a name="elt-MDADescription"></a> MDADescription
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [MDADescription](#elt-MDADescription)
```xml
<MDADescription>
IN THIS ORDER:
| ( <medicate ... /> )*
</MDADescription>
```
*  [medicate](#elt-medicate)

#### Documentation (element)
**Units:** List of medicate elements


Description of drug dose(s) used in a mass-drug-administration intervention.

# <a name="elt-medicate"></a> medicate
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [MDADescription](#elt-MDADescription) → [medicate](#elt-medicate)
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
# <a name="elt-vaccineDescription"></a> vaccineDescription
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription)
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
*  [halfLifeYrs](#elt-halfLifeYrs)
*  [efficacyB](#elt-efficacyB)
*  [initialEfficacy](#elt-initialEfficacy)

### Attributes
#### vaccineType
```xml
vaccineType=int
```
**Units:** Code


Type of vaccine
# <a name="elt-halfLifeYrs"></a> halfLifeYrs
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription) → [halfLifeYrs](#elt-halfLifeYrs)
```xml
<halfLifeYrs
    value=double
  />
```
#### Documentation (element)
**Units:** Years
**Min:** 0
**Max:** 100


Half life of drug effect

### Attributes
#### value
```xml
value=double
```

TODO
# <a name="elt-efficacyB"></a> efficacyB
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription) → [efficacyB](#elt-efficacyB)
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
#### value
```xml
value=double
```

TODO
# <a name="elt-initialEfficacy"></a> initialEfficacy
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription) → [initialEfficacy](#elt-initialEfficacy)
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
# <a name="elt-iptiDescription"></a> iptiDescription
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [iptiDescription](#elt-iptiDescription)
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
#### iptiEffect
```xml
iptiEffect=int
```
# <a name="elt-infGenotype"></a> infGenotype
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [iptiDescription](#elt-iptiDescription) → [infGenotype](#elt-infGenotype)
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
# <a name="elt-anopheles"></a> anopheles
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles)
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
#### mosquito
```xml
mosquito=string
```
# <a name="elt-ITNDescription"></a> ITNDescription
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription)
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
*  [deterrency](#elt-deterrency)
*  [preprandialKillingEffect](#elt-preprandialKillingEffect)
*  [postprandialKillingEffect](#elt-postprandialKillingEffect)

### Attributes
#### name
```xml
name=string
```
**Units:** string


Name of Insecticide Treated Net intervention
# <a name="elt-deterrency"></a> deterrency
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription) → [deterrency](#elt-deterrency)
```xml
<deterrency
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```
#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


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
# <a name="elt-preprandialKillingEffect"></a> preprandialKillingEffect
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription) → [preprandialKillingEffect](#elt-preprandialKillingEffect)
```xml
<preprandialKillingEffect
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```
#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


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
# <a name="elt-postprandialKillingEffect"></a> postprandialKillingEffect
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [ITNDescription](#elt-ITNDescription) → [postprandialKillingEffect](#elt-postprandialKillingEffect)
```xml
<postprandialKillingEffect
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```
#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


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
# <a name="elt-IRSDescription"></a> IRSDescription
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [IRSDescription](#elt-IRSDescription)
```xml
<IRSDescription
    name=string
  >
IN THIS ORDER:
|   <deterrency ... /> 
|   <killingEffect ... /> 
</IRSDescription>
```
*  [deterrency](#elt-deterrency-2)
*  [killingEffect](#elt-killingEffect)

### Attributes
#### name
```xml
name=string
```
**Units:** string


Name of Indoor Residual Spraying intervention
# <a name="elt-deterrency-2"></a> deterrency
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [IRSDescription](#elt-IRSDescription) → [deterrency](#elt-deterrency-2)
```xml
<deterrency
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```
#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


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
# <a name="elt-killingEffect"></a> killingEffect
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [IRSDescription](#elt-IRSDescription) → [killingEffect](#elt-killingEffect)
```xml
<killingEffect
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```
#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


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
# <a name="elt-VADescription"></a> VADescription
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [VADescription](#elt-VADescription)
```xml
<VADescription
    name=string
  >
IN THIS ORDER:
|   <deterrency ... /> 
</VADescription>
```
*  [deterrency](#elt-deterrency-3)

### Attributes
#### name
```xml
name=string
```
**Units:** string


Name of mosquito deterrency intervention
# <a name="elt-deterrency-3"></a> deterrency
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [anopheles](#elt-anopheles) → [VADescription](#elt-VADescription) → [deterrency](#elt-deterrency-3)
```xml
<deterrency
    initial=double
    halflife=double
  [ Weibullk=double ]
  />
```
#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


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
# <a name="elt-continuous"></a> continuous
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous)
```xml
<continuous>
IN THIS ORDER:
| ( <vaccine ... /> )*
| ( <ITN ... /> )*
| ( <ipti ... /> )*
</continuous>
```
*  [vaccine](#elt-vaccine)
*  [ITN](#elt-ITN)
*  [ipti](#elt-ipti)

# <a name="elt-vaccine"></a> vaccine
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous) → [vaccine](#elt-vaccine)
```xml
<vaccine
    targetAgeYrs=double
    coverage=double
  />
```
#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-ITN"></a> ITN
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous) → [ITN](#elt-ITN)
```xml
<ITN
    targetAgeYrs=double
    coverage=double
  />
```
#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-ipti"></a> ipti
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous) → [ipti](#elt-ipti)
```xml
<ipti
    targetAgeYrs=double
    coverage=double
  />
```
#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-timed"></a> timed
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed)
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
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention)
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
*  [changeHS](#elt-changeHS)
*  [changeEIR](#elt-changeEIR)
*  [MDA](#elt-MDA)
*  [vaccinate](#elt-vaccinate)
*  [ITN](#elt-ITN-2)
*  [IRS](#elt-IRS)
*  [VectorAvailability](#elt-VectorAvailability)
*  [ipti](#elt-ipti-2)
*  [larviciding](#elt-larviciding)

### Attributes
#### time
```xml
time=int
```
**Units:** Number
**Min:** 1
**Max:** 10000


Time step of intervention
# <a name="elt-changeHS"></a> changeHS
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [changeHS](#elt-changeHS)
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
*  [drugRegimen](schema-15#elt-drugRegimen)
*  [initialACR](schema-15#elt-initialACR)
*  [compliance](schema-15#elt-compliance)
*  [nonCompliersEffective](schema-15#elt-nonCompliersEffective)
*  [pSeekOfficialCareUncomplicated1](schema-15#elt-pSeekOfficialCareUncomplicated1)
*  [pSelfTreatUncomplicated](schema-15#elt-pSelfTreatUncomplicated)
*  [pSeekOfficialCareUncomplicated2](schema-15#elt-pSeekOfficialCareUncomplicated2)
*  [pSeekOfficialCareSevere](schema-15#elt-pSeekOfficialCareSevere)
*  [pSequelaeInpatient](schema-15#elt-pSequelaeInpatient)
*  [CFR](schema-15#elt-CFR)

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
# <a name="elt-CQ"></a> CQ
→ [scenario](schema-15#elt-scenario) → [healthSystem](schema-15#elt-healthSystem) → [initialACR](schema-15#elt-initialACR) → [CQ](#elt-CQ)
```xml
<CQ
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements

Chloroquine
### Attributes
#### value
```xml
value=double
```

TODO
# <a name="elt-SP"></a> SP
→ [scenario](schema-15#elt-scenario) → [healthSystem](schema-15#elt-healthSystem) → [initialACR](schema-15#elt-initialACR) → [SP](#elt-SP)
```xml
<SP
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements


Sulphadoxine-pyrimethamine

### Attributes
#### value
```xml
value=double
```

TODO
# <a name="elt-AQ"></a> AQ
→ [scenario](schema-15#elt-scenario) → [healthSystem](schema-15#elt-healthSystem) → [initialACR](schema-15#elt-initialACR) → [AQ](#elt-AQ)
```xml
<AQ
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements

Amodiaquine
### Attributes
#### value
```xml
value=double
```

TODO
# <a name="elt-SPAQ"></a> SPAQ
→ [scenario](schema-15#elt-scenario) → [healthSystem](schema-15#elt-healthSystem) → [initialACR](schema-15#elt-initialACR) → [SPAQ](#elt-SPAQ)
```xml
<SPAQ
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements


Sulphadoxine-pyrimethamine/Amodiaquine

### Attributes
#### value
```xml
value=double
```

TODO
# <a name="elt-ACT"></a> ACT
→ [scenario](schema-15#elt-scenario) → [healthSystem](schema-15#elt-healthSystem) → [initialACR](schema-15#elt-initialACR) → [ACT](#elt-ACT)
```xml
<ACT
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements


Artemisinine combination therapy

### Attributes
#### value
```xml
value=double
```

TODO
# <a name="elt-QN"></a> QN
→ [scenario](schema-15#elt-scenario) → [healthSystem](schema-15#elt-healthSystem) → [initialACR](schema-15#elt-initialACR) → [QN](#elt-QN)
```xml
<QN
    value=double
  />
```
#### Documentation (element)
**Units:** List of elements

Quinine
### Attributes
#### value
```xml
value=double
```

TODO
# <a name="elt-selfTreatment"></a> selfTreatment
→ [scenario](schema-15#elt-scenario) → [healthSystem](schema-15#elt-healthSystem) → [initialACR](schema-15#elt-initialACR) → [selfTreatment](#elt-selfTreatment)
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
#### value
```xml
value=double
```

TODO
# <a name="elt-item"></a> item
→ [scenario](schema-15#elt-scenario) → [healthSystem](schema-15#elt-healthSystem) → [pSequelaeInpatient](schema-15#elt-pSequelaeInpatient) → [item](#elt-item)
```xml
<item
    value=double
    maxAgeYrs=double
  />
```
### Attributes
#### value
```xml
value=double
```

TODO
#### maxAgeYrs
```xml
maxAgeYrs=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Upper bound of age group
# <a name="elt-group-3"></a> group
→ [scenario](schema-15#elt-scenario) → [healthSystem](schema-15#elt-healthSystem) → [CFR](schema-15#elt-CFR) → [group](#elt-group-3)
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
# <a name="elt-changeEIR"></a> changeEIR
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [changeEIR](#elt-changeEIR)
```xml
<changeEIR
    eipDuration=int
  >
IN THIS ORDER:
| ( <EIRDaily ... /> )+
</changeEIR>
```
*  [EIRDaily](schema-15#elt-EIRDaily)

#### Documentation (type)
Parameters for the non-vector transmission model.
### Attributes
#### eipDuration
```xml
eipDuration=int
```

The duration of sporogony in days
# <a name="elt-MDA"></a> MDA
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [MDA](#elt-MDA)
```xml
<MDA
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```
#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-vaccinate"></a> vaccinate
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [vaccinate](#elt-vaccinate)
```xml
<vaccinate
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```
#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-ITN-2"></a> ITN
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [ITN](#elt-ITN-2)
```xml
<ITN
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```
#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-IRS"></a> IRS
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [IRS](#elt-IRS)
```xml
<IRS
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```
#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-VectorAvailability"></a> VectorAvailability
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [VectorAvailability](#elt-VectorAvailability)
```xml
<VectorAvailability
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```
#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-ipti-2"></a> ipti
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [ipti](#elt-ipti-2)
```xml
<ipti
  [ maxAge=double ]
  [ minAge=double ]
    coverage=double
  />
```
#### Documentation (element)
**Units:** List of elements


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
# <a name="elt-larviciding"></a> larviciding
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [larviciding](#elt-larviciding)
```xml
<larviciding>
IN THIS ORDER:
| ( <anopheles ... /> )+
</larviciding>
```
*  [anopheles](#elt-anopheles-2)

#### Documentation (element)

Simple larviciding intervention description.

# <a name="elt-anopheles-2"></a> anopheles
→ [scenario](schema-15#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [larviciding](#elt-larviciding) → [anopheles](#elt-anopheles-2)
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
