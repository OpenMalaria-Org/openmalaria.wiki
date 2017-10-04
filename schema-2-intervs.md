# Generated schema 2 documentation (interventions)
This page is automatically generated from the following schema file: `scenario_2.xsd`.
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions)
```xml
<interventions
    name=string
  >
IN THIS ORDER:
| ( <vaccineDescription ... /> ){0,3}
| [ <iptiDescription ... /> ]
| [ <ITNDescription ... /> ]
| [ <continuous ... /> ]
| [ <timed ... /> ]
</interventions>
```
*  [vaccineDescription](#elt-vaccineDescription)
*  [iptiDescription](#elt-iptiDescription)
*  [ITNDescription](#elt-ITNDescription)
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
# <a name="elt-vaccineDescription"></a> vaccineDescription
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription)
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription) → [halfLifeYrs](#elt-halfLifeYrs)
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription) → [efficacyB](#elt-efficacyB)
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [vaccineDescription](#elt-vaccineDescription) → [initialEfficacy](#elt-initialEfficacy)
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [iptiDescription](#elt-iptiDescription)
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [iptiDescription](#elt-iptiDescription) → [infGenotype](#elt-infGenotype)
```xml
<infGenotype
    name=string
    freq=double
    ACR=double
    proph=int
    tolPeriod=int
    atten=int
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
atten=int
```
# <a name="elt-ITNDescription"></a> ITNDescription
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [ITNDescription](#elt-ITNDescription)
```xml
<ITNDescription>
IN THIS ORDER:
|   <halfLifeYrs ... /> 
|   <pu0 ... /> 
|   <pu1 ... /> 
|   <sporogonyGonotrophy ... /> 
</ITNDescription>
```
*  [halfLifeYrs](#elt-halfLifeYrs-2)
*  [pu0](#elt-pu0)
*  [pu1](#elt-pu1)
*  [sporogonyGonotrophy](#elt-sporogonyGonotrophy)

# <a name="elt-halfLifeYrs-2"></a> halfLifeYrs
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [ITNDescription](#elt-ITNDescription) → [halfLifeYrs](#elt-halfLifeYrs-2)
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
# <a name="elt-pu0"></a> pu0
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [ITNDescription](#elt-ITNDescription) → [pu0](#elt-pu0)
```xml
<pu0
    value=double
  />
```
#### Documentation (element)
**Units:** To be replaced

To be replaced
### Attributes
#### value
```xml
value=double
```

TODO
# <a name="elt-pu1"></a> pu1
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [ITNDescription](#elt-ITNDescription) → [pu1](#elt-pu1)
```xml
<pu1
    value=double
  />
```
#### Documentation (element)
**Units:** To be replaced

To be replaced
### Attributes
#### value
```xml
value=double
```

TODO
# <a name="elt-sporogonyGonotrophy"></a> sporogonyGonotrophy
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [ITNDescription](#elt-ITNDescription) → [sporogonyGonotrophy](#elt-sporogonyGonotrophy)
```xml
<sporogonyGonotrophy
    value=double
  />
```
#### Documentation (element)
**Units:** To be replaced

To be replaced
### Attributes
#### value
```xml
value=double
```

TODO
# <a name="elt-continuous"></a> continuous
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous)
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous) → [vaccine](#elt-vaccine)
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous) → [ITN](#elt-ITN)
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [continuous](#elt-continuous) → [ipti](#elt-ipti)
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed)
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention)
```xml
<intervention
    time=int
  >
IN THIS ORDER:
| [ <changeHS ... /> ]
| [ <changeEIR ... /> ]
| [ <MDA ... /> ]
| [ <IRS ... /> ]
| [ <vaccinate ... /> ]
| [ <ITN ... /> ]
| [ <ipti ... /> ]
</intervention>
```
*  [changeHS](#elt-changeHS)
*  [changeEIR](#elt-changeEIR)
*  [MDA](#elt-MDA)
*  [IRS](#elt-IRS)
*  [vaccinate](#elt-vaccinate)
*  [ITN](#elt-ITN-2)
*  [ipti](#elt-ipti-2)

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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [changeHS](#elt-changeHS)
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
*  [drugRegimen](schema-2#elt-drugRegimen)
*  [initialACR](schema-2#elt-initialACR)
*  [compliance](schema-2#elt-compliance)
*  [nonCompliersEffective](schema-2#elt-nonCompliersEffective)
*  [pSeekOfficialCareUncomplicated1](schema-2#elt-pSeekOfficialCareUncomplicated1)
*  [pSelfTreatUncomplicated](schema-2#elt-pSelfTreatUncomplicated)
*  [pSeekOfficialCareUncomplicated2](schema-2#elt-pSeekOfficialCareUncomplicated2)
*  [pSeekOfficialCareSevere](schema-2#elt-pSeekOfficialCareSevere)
*  [pSequelaeInpatient](schema-2#elt-pSequelaeInpatient)
*  [CFR](schema-2#elt-CFR)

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
→ [scenario](schema-2#elt-scenario) → [healthSystem](schema-2#elt-healthSystem) → [initialACR](schema-2#elt-initialACR) → [CQ](#elt-CQ)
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
→ [scenario](schema-2#elt-scenario) → [healthSystem](schema-2#elt-healthSystem) → [initialACR](schema-2#elt-initialACR) → [SP](#elt-SP)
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
→ [scenario](schema-2#elt-scenario) → [healthSystem](schema-2#elt-healthSystem) → [initialACR](schema-2#elt-initialACR) → [AQ](#elt-AQ)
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
→ [scenario](schema-2#elt-scenario) → [healthSystem](schema-2#elt-healthSystem) → [initialACR](schema-2#elt-initialACR) → [SPAQ](#elt-SPAQ)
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
→ [scenario](schema-2#elt-scenario) → [healthSystem](schema-2#elt-healthSystem) → [initialACR](schema-2#elt-initialACR) → [ACT](#elt-ACT)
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
→ [scenario](schema-2#elt-scenario) → [healthSystem](schema-2#elt-healthSystem) → [initialACR](schema-2#elt-initialACR) → [QN](#elt-QN)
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
→ [scenario](schema-2#elt-scenario) → [healthSystem](schema-2#elt-healthSystem) → [initialACR](schema-2#elt-initialACR) → [selfTreatment](#elt-selfTreatment)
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
→ [scenario](schema-2#elt-scenario) → [healthSystem](schema-2#elt-healthSystem) → [pSequelaeInpatient](schema-2#elt-pSequelaeInpatient) → [item](#elt-item)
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
→ [scenario](schema-2#elt-scenario) → [healthSystem](schema-2#elt-healthSystem) → [CFR](schema-2#elt-CFR) → [group](#elt-group-3)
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
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [changeEIR](#elt-changeEIR)
```xml
<changeEIR
    name=string
    inputType=("EIR" or "Fourier")
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| | ( <EIRDaily ... /> )+
| | ( <anopheles ... /> )+
</changeEIR>
```
*  [EIRDaily](schema-2#elt-EIRDaily)
*  [anopheles](schema-2#elt-anopheles)

#### Documentation (type)
**Units:** List of elements


Data for entomodel: TODO: choice element

### Attributes
#### name
```xml
name=string
```
**Units:** string


Name of entomology data
#### inputType
```xml
inputType=("EIR" or "Fourier")
```
# <a name="elt-eir"></a> eir
→ [scenario](schema-2#elt-scenario) → [entoData](schema-2#elt-entoData) → [anopheles](schema-2#elt-anopheles) → [eir](#elt-eir)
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
**Units:** Element


Description of entomological inoculation rate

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
# <a name="elt-mosq"></a> mosq
→ [scenario](schema-2#elt-scenario) → [entoData](schema-2#elt-entoData) → [anopheles](schema-2#elt-anopheles) → [mosq](#elt-mosq)
```xml
<mosq
    mosqRestDuration=int
    mosqSeekingDeathRate=double
    mosqSeekingDuration=double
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
#### mosqSeekingDeathRate
```xml
mosqSeekingDeathRate=double
```
#### mosqSeekingDuration
```xml
mosqSeekingDuration=double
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
# <a name="elt-MDA"></a> MDA
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [MDA](#elt-MDA)
```xml
<MDA
    maxAge=double
    minAge=double
    coverage=double
  />
```
#### Documentation (element)
**Units:** List of elements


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


Maximum age of eligible individuals
#### minAge
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Minimum age of eligible individuals
#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention
# <a name="elt-IRS"></a> IRS
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [IRS](#elt-IRS)
```xml
<IRS/>
```
# <a name="elt-vaccinate"></a> vaccinate
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [vaccinate](#elt-vaccinate)
```xml
<vaccinate
    maxAge=double
    minAge=double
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


Maximum age of eligible individuals
#### minAge
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Minimum age of eligible individuals
#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention
# <a name="elt-ITN-2"></a> ITN
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [ITN](#elt-ITN-2)
```xml
<ITN
    maxAge=double
    minAge=double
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


Maximum age of eligible individuals
#### minAge
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Minimum age of eligible individuals
#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention
# <a name="elt-ipti-2"></a> ipti
→ [scenario](schema-2#elt-scenario) → [interventions](#elt-interventions) → [timed](#elt-timed) → [intervention](#elt-intervention) → [ipti](#elt-ipti-2)
```xml
<ipti
    maxAge=double
    minAge=double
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


Maximum age of eligible individuals
#### minAge
```xml
minAge=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Minimum age of eligible individuals
#### coverage
```xml
coverage=double
```
**Units:** Proportion
**Min:** 0
**Max:** 1


Coverage of intervention
