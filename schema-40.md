# Generated schema 40 documentation 
This page is automatically generated from the following schema file: `scenario_40.xsd`.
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
    xmlns:om="http://openmalaria.org/schema/scenario_40"
    xsi:schemaLocation="http://openmalaria.org/schema/scenario_40 scenario_40.xsd"
  >
IN ANY ORDER:
|   <demography ... /> 
|   <monitoring ... /> 
|   <interventions ... /> 
|   <healthSystem ... /> 
|   <entomology ... /> 
| [ <parasiteGenetics ... /> ]
| [ <pharmacology ... /> ]
| [ <diagnostics ... /> ]
|   <model ... /> 
</scenario>
```
*  [demography](#elt-demography)
*  [monitoring](#elt-monitoring)
*  [interventions](schema-40-intervs#elt-interventions)
*  [healthSystem](#elt-healthSystem)
*  [entomology](#elt-entomology)
*  [parasiteGenetics](#elt-parasiteGenetics)
*  [pharmacology](#elt-pharmacology)
*  [diagnostics](#elt-diagnostics)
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


Work unit ID. Obselete and no longer required.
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
  [ startDate=string ]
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
#### Name of monitoring settings
```xml
name=string
```

Name of monitoring settings
#### Start of monitoring
```xml
startDate=string
```

An optional date for the start of monitoring. If given, dates may be
used to specify when other events (surveys, intervention deployments)
occur; alternately times relative to the start of the intervention
period may be used to specify event times.
Setting this to 1st January of some year might simplify usage of
dates, and putting the start a couple of years before the start of
intervention deployment (along with some extra surveys) may be useful
to check transmission stabilises to the expected pre-intervention
levels.
As an example, if this date is set to 2000-01-01, then the following
event times are equivalent (assuming 1t=5d):
15t, 75d, 0.2y, 2000-03-16.
Must be in the form YYYY-MM-DD, e.g. 2003-01-01.
# <a name="elt-continuous"></a> continuous
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [continuous](#elt-continuous)
```xml
<continuous
    period=string
  [ duringInit=boolean ]
  >
IN THIS ORDER:
| ( <option ... /> )*
</continuous>
```
*  [option](#elt-option)

### Attributes
#### Delay between reports
```xml
period=string
```
**Units:** User defined (default: steps)


Delay between reports; typically one time step but can be
greater.
Can be specified in steps (e.g. 1t) or days (e.g. 5d).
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
#### Option name
```xml
name=string
```

Name of an option (monitoring measure or model option).
#### Indicator of whether option is required
```xml
value=boolean
```
**Default value:** true

Option on/off switch (true/false). Specifying value="true" is
the same as not specifying a value; specifying value="false"
explicitly turns the option off. If an option is not mentioned
at all, it is left at its default value (normally off, but
in a few cases, such as some bug-fix options, on).
# <a name="elt-SurveyOptions"></a> Name of quantity
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [SurveyOptions](#elt-SurveyOptions)
```xml
<SurveyOptions
  [ onlyNewEpisode=boolean ] DEFAULT VALUE false
  >
IN THIS ORDER:
| ( <option ... /> )*
</SurveyOptions>
```
*  [option](#elt-option-2)

#### Documentation (element)

List of all active survey options. See model/mon/OutputMeasures.h for a list of
supported outputs. Should also be on the wiki.

### Attributes
#### Report only for new cases
```xml
onlyNewEpisode=boolean
```
**Default value:** false

If set, some statistics exclude humans who have been treated in the
recent past (precisely, when the time of last treatment was before
the current step and no more than health-system-memory days/steps
ago).
This is a rough replacement for the REPORT_ONLY_AT_RISK option,
with one difference: the maximum age of treatment for
REPORT_ONLY_AT_RISK was fixed at 20 days.
Affected measures include (as of version 35):
nHost (0),
nInfect(1),
nExpectd (2),
nPatent (3),
sumLogPyrogenThres (4),
sumlogDens (5),
totalInfs (6),
totalPatentInf (8),
sumPyrogenThresh (10),
nSubPopRemovalFirstEvent (62),
sumAge (68),
nInfectByGenotype (69),
nPatentByGenotype (70),
logDensByGenotype (71),
nHostDrugConcNonZero (72),
sumLogDrugConcNonZero (73).
# <a name="elt-option-2"></a> option
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [SurveyOptions](#elt-SurveyOptions) → [option](#elt-option-2)
```xml
<option
    name=string
  [ value=boolean ] DEFAULT VALUE true
  [ outputNumber=int ]
  [ byAge=boolean ]
  [ byCohort=boolean ]
  [ bySpecies=boolean ]
  [ byGenotype=boolean ]
  [ byDrugType=boolean ]
  />
```
### Attributes
#### Option name
```xml
name=string
```

Name of an option (monitoring measure or model option).
#### Indicator of whether option is required
```xml
value=boolean
```
**Default value:** true

Option on/off switch (true/false). Specifying value="true" is
the same as not specifying a value; specifying value="false"
explicitly turns the option off. If an option is not mentioned
at all, it is left at its default value (normally off, but
in a few cases, such as some bug-fix options, on).
#### Number identifying measure in output
```xml
outputNumber=int
```

Number identifying this monitoring measure in the output
file (3rd column). Normally this is determined from the
measure, but it can be set manually, e.g. for when the same
measure is recorded twice (to accumulate across different
categories).
#### Report by age category
```xml
byAge=boolean
```

If true, the measure is reported for each age category. If
false, values are summed across all age categories and only
the sum reported. If not specified, separate categories
will be reported if the measure supports this.
#### Report by cohort
```xml
byCohort=boolean
```

If true, the measure is reported for each cohort separately.
If false, values are summed across all cohorts and only
the sum reported. If not specified, separate categories
will be reported if the measure supports this.
#### Report by mosquito species
```xml
bySpecies=boolean
```

If true, the measure is reported for each mosquito species
separately. If false, values are summed across all species
and only the sum reported. If not specified, separate
categories will be reported if the measure supports this.
#### Report by parasite genotype
```xml
byGenotype=boolean
```

If true, the measure is reported for each parasite genotype
separately. If false, values are summed across all genotypes
and only the sum reported. If not specified, separate
categories will be reported if the measure supports this.
#### Report by drug type
```xml
byDrugType=boolean
```

If true, the measure is reported for each drug type
separately. If false, values are summed across all drug types
and only the sum reported. If not specified, separate
categories will be reported if the measure supports this.
# <a name="elt-surveys"></a> Survey times (time steps)
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys)
```xml
<surveys
  [ detectionLimit=double ]
  [ diagnostic=string ]
  >
IN THIS ORDER:
| ( <surveyTime ... /> )+
</surveys>
```
*  [surveyTime](#elt-surveyTime)

#### Documentation (element)

List of survey times

### Attributes
#### Detection limit for parasitaemia
```xml
detectionLimit=double
```
**Units:** parasites/microlitre
**Min:** 0


Deprecated: limit above which a human's infection is reported
as patent.
Alternative: do not specify this; instead specify "diagnostic".
#### Name of monitoring diagnostic
```xml
diagnostic=string
```

Name of a parameterised diagnostic to use in surveys (see
scenario/diagnostics).
# <a name="elt-surveyTime"></a> Survey time
→ [scenario](#elt-scenario) → [monitoring](#elt-monitoring) → [surveys](#elt-surveys) → [surveyTime](#elt-surveyTime)
```xml
<surveyTime
  [ repeatStep=string ]
  [ repeatEnd=string ]
  [ reported=boolean ] DEFAULT VALUE true
  >
    string
</surveyTime>
```
#### Documentation (element)
**Units:** User defined (defaults to steps)
**Min:** 0


Time of a survey. A report will be made for those measures
enabled under SurveyOptions. Reported data is either from the
moment the survey is done (immediate data) or is collected 
over the time since the previous survey, or in some cases
over a fixed time span (usually one year).

Times can be specified in time steps, starting from 0, or as
a date (see monitoring/startDate), or in days (e.g. 15d) or
years (e.g. 1y). Relative times mean the time since the start
of the intervention period, and must be non-negative (zero is
valid, but some measures, e.g. nUncomp, will be zero).

The simulation ends immediately after the last survey is taken.

### Attributes
#### Step of repetition
```xml
repeatStep=string
```
**Units:** User defined


See repeatEnd's documentation.
#### End of repetition (exclusive)
```xml
repeatEnd=string
```
**Units:** User defined


Either both repeatStep and repeatEnd should be present
or neither. If present, the survey is repeated every
repeatStep timesteps (i.e. if t0 is the initial time
and x is repeatStep, surveys are done at times t0,
t0+x, t0+2*x, ...), ending before repeatEnd
(final repetition is the one before repeatEnd).
Note that repeatEnd may be specified as a date but
repeatStep must be a duration (days, steps or years).
#### reported
```xml
reported=boolean
```
**Default value:** true

For normal surveys, reporting=true. If set false,
quantities are measured but not reported. The reason for doing this is
to update conditions set on reportable measures.
Multiple surveys may be given here for the same date, e.g. if using
"repeatStep" for both reporting and non-reporting surveys. These are
combined such that a maximum of one survey is carried out per time-step,
and the survey is reported if any of the listed surveys for this date is
configured as "reporting".
Note that adding non-reporting surveys will not affect value output by
reported surveys, with the exception that generated psuedo-random numbers
may be altered (specifically, when any stochastic diagnostics are used in
surveys).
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
*  [uncomplicated](schema-40-intervs#elt-uncomplicated)
*  [complicated](schema-40-intervs#elt-complicated)
*  [ClinicalOutcomes](schema-40-intervs#elt-ClinicalOutcomes)
*  [NonMalariaFevers](schema-40-intervs#elt-NonMalariaFevers)

# <a name="elt-ImmediateOutcomes"></a> ImmediateOutcomes
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [ImmediateOutcomes](#elt-ImmediateOutcomes)
```xml
<ImmediateOutcomes
  [ name=string ]
  [ useDiagnosticUC=boolean ] DEFAULT VALUE false
  >
IN ANY ORDER:
|   <drugRegimen ... /> 
|   <initialACR ... /> 
|   <compliance ... /> 
|   <nonCompliersEffective ... /> 
|   <treatmentActions ... /> 
|   <pSeekOfficialCareUncomplicated1 ... /> 
|   <pSelfTreatUncomplicated ... /> 
|   <pSeekOfficialCareUncomplicated2 ... /> 
|   <pSeekOfficialCareSevere ... /> 
| [ <liverStageDrug ... /> ]
</ImmediateOutcomes>
```
*  [drugRegimen](schema-40-intervs#elt-drugRegimen)
*  [initialACR](schema-40-intervs#elt-initialACR)
*  [compliance](schema-40-intervs#elt-compliance)
*  [nonCompliersEffective](schema-40-intervs#elt-nonCompliersEffective)
*  [treatmentActions](schema-40-intervs#elt-treatmentActions)
*  [pSeekOfficialCareUncomplicated1](schema-40-intervs#elt-pSeekOfficialCareUncomplicated1)
*  [pSelfTreatUncomplicated](schema-40-intervs#elt-pSelfTreatUncomplicated)
*  [pSeekOfficialCareUncomplicated2](schema-40-intervs#elt-pSeekOfficialCareUncomplicated2)
*  [pSeekOfficialCareSevere](schema-40-intervs#elt-pSeekOfficialCareSevere)
*  [liverStageDrug](schema-40-intervs#elt-liverStageDrug)

#### Documentation (type)

Description of "immediate outcomes" health system:
Tediosi et al case management model (Case management as
described in AJTMH 75 (suppl 2) pp90-103).

### Attributes
#### Name of case management parameterisation
```xml
name=string
```

Name of health system
#### useDiagnosticUC
```xml
useDiagnosticUC=boolean
```
**Default value:** false
# <a name="elt-DecisionTree5Day"></a> DecisionTree5Day
→ [scenario](#elt-scenario) → [healthSystem](#elt-healthSystem) → [DecisionTree5Day](#elt-DecisionTree5Day)
```xml
<DecisionTree5Day
  [ name=string ]
  >
IN ANY ORDER:
|   <pSeekOfficialCareUncomplicated1 ... /> 
|   <pSelfTreatUncomplicated ... /> 
|   <pSeekOfficialCareUncomplicated2 ... /> 
|   <pSeekOfficialCareSevere ... /> 
| [ <liverStageDrug ... /> ]
|   <treeUCOfficial ... /> 
|   <treeUCSelfTreat ... /> 
|   <cureRateSevere ... /> 
|   <treatmentSevere ... /> 
</DecisionTree5Day>
```
*  [pSeekOfficialCareUncomplicated1](schema-40-intervs#elt-pSeekOfficialCareUncomplicated1-2)
*  [pSelfTreatUncomplicated](schema-40-intervs#elt-pSelfTreatUncomplicated-2)
*  [pSeekOfficialCareUncomplicated2](schema-40-intervs#elt-pSeekOfficialCareUncomplicated2-2)
*  [pSeekOfficialCareSevere](schema-40-intervs#elt-pSeekOfficialCareSevere-2)
*  [liverStageDrug](schema-40-intervs#elt-liverStageDrug-2)
*  [treeUCOfficial](schema-40-intervs#elt-treeUCOfficial)
*  [treeUCSelfTreat](schema-40-intervs#elt-treeUCSelfTreat)
*  [cureRateSevere](schema-40-intervs#elt-cureRateSevere)
*  [treatmentSevere](schema-40-intervs#elt-treatmentSevere)

#### Documentation (type)

Description of the health system using the 5-day timestep with decision
tree model: access is configured as in the Tediosi et al case
management model (Case management as described in AJTMH 75 (suppl 2)
pp90-103) while treatment decisions are configured via decision trees.

Besides greater flexibility, this allows treatment via PK/PD models.

### Attributes
#### Name of case management parameterisation
```xml
name=string
```

Name of health system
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
*  [group](schema-40-intervs#elt-group-3)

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
*  [group](schema-40-intervs#elt-group-3)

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
| |   <DecisionTree5Day ... /> 
|   <CFR ... /> 
|   <pSequelaeInpatient ... /> 
</healthSystem>
```
*  [EventScheduler](#elt-EventScheduler)
*  [ImmediateOutcomes](#elt-ImmediateOutcomes)
*  [DecisionTree5Day](#elt-DecisionTree5Day)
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
|   <availability ... /> 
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
*  [availability](#elt-availability)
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
# <a name="elt-availability"></a> Human availability rate heterogeneity
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [mosq](#elt-mosq) → [availability](#elt-availability)
```xml
<availability
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
  />
```
#### Documentation (element)

Optionally, entomological availability rate may be sampled per-human from a
distribution. The distribution and coefficient of variability may be set here.
The mean rate is calculated based on other parameters and not set directly.

If no attributes are specified or distr="const" or CV="0" then there will be
no heterogeneity.

#### Documentation (type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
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


The total number of female eggs laid by a female mosquito at
the conclusion to a feeding cycle, after feeding on an
unprotected human (non-human hosts and protected humans
use a multiplication factor to adjust this number for
mosquitoes feeding on them).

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
| [ <hostFecundityFactor ... /> ]
</nonHumanHosts>
```
*  [mosqRelativeEntoAvailability](#elt-mosqRelativeEntoAvailability)
*  [mosqProbBiting](#elt-mosqProbBiting-2)
*  [mosqProbFindRestSite](#elt-mosqProbFindRestSite-2)
*  [mosqProbResting](#elt-mosqProbResting-2)
*  [hostFecundityFactor](#elt-hostFecundityFactor)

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


Relative availability of the population of non-human hosts of
type i to other non-human hosts; the sum of this across all
non-human hosts must be 1.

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
# <a name="elt-hostFecundityFactor"></a> Relative fecundity of biting mosquitoes
→ [scenario](#elt-scenario) → [entomology](#elt-entomology) → [vector](#elt-vector) → [anopheles](#elt-anopheles-2) → [nonHumanHosts](#elt-nonHumanHosts) → [hostFecundityFactor](#elt-hostFecundityFactor)
```xml
<hostFecundityFactor
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion

Multiplicative factor for the number of fertile eggs laid by a
mosquito after biting this type of host, relative to an unprotected human.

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
#### Population size of non-human host species
```xml
number=double
```
**Units:** Animals


Population size of this non-human host.
Note: the availability of the population of this type of non-human host is
determined by mosqRelativeEntoAvailability and mosqHumanBloodIndex.
NHHs are not modelled individually, thus this parameter is not used. It
might be useful in the future if there is ever an intervention to change
the number of non-human hosts.
# <a name="elt-parasiteGenetics"></a> Parasite genetics
→ [scenario](#elt-scenario) → [parasiteGenetics](#elt-parasiteGenetics)
```xml
<parasiteGenetics
    samplingMode=("initial" or "tracking")
  >
IN THIS ORDER:
| ( <locus ... /> )+
</parasiteGenetics>
```
*  [locus](#elt-locus)

#### Documentation (element)

A specification of genotypes of infection parasites.

May be omitted; in this case there is no modelling of genetic
differences of infections (resistance, fitness).

### Attributes
#### samplingMode
```xml
samplingMode=("initial" or "tracking")
```

This controls how genotypes are determined for new infections during
the intervention period. Prior to this (in initialisation phases),
genotypes are always sampled using the specified initial frequencies.
Mode "initial" continues to sample genotypes using initial
frequencies (i.e. independent of the success of parent generations of
parasites).
Mode "tracking" samples genotypes based on the success parent
generations of parasites have in infecting mosquitoes, tracked per
genotype.
It is possible that in the future a recombination option will be
added to this list, however designing a suitable model is not
trivial.
# <a name="elt-locus"></a> Locus
→ [scenario](#elt-scenario) → [parasiteGenetics](#elt-parasiteGenetics) → [locus](#elt-locus)
```xml
<locus
    name=string
  >
IN THIS ORDER:
| ( <allele ... /> )+
</locus>
```
*  [allele](#elt-allele)

#### Documentation (element)

Describes a locus, or a point at which an infection may
vary. The genotype of an infection is determined by
choosing one allele at each locus. Initial frequencies of
alleles are specified independently for each locus, but
subsequent infections are selected according to success of
genotypes.

Alleles at loci can affect fitness and resistance to any
number of drugs.

### Attributes
#### Name of locus
```xml
name=string
```

Name of the Locus
# <a name="elt-allele"></a> Allele
→ [scenario](#elt-scenario) → [parasiteGenetics](#elt-parasiteGenetics) → [locus](#elt-locus) → [allele](#elt-allele)
```xml
<allele
    name=string
    initialFrequency=double
    fitness=double
  />
```
#### Documentation (element)

Describes an allele, or one possible genetic option
of multiple at one point of variance.

### Attributes
#### Name
```xml
name=string
```

Name of the allele; used to refer to it elsewhere.
#### Initial frequency
```xml
initialFrequency=double
```

Specification of how commonly this allele occurs during warmup
relative to other alleles of the same locus.
During the simulation's initialisation phases, the frequency at which
each allele of each locus occurs is fixed. After the initialisation
phase, frequency of alleles is modelled as an emergent property of
the success of genotypes.
#### Fitness factor
```xml
fitness=double
```

Fitness factor of the allele. This is multiplication factor used to
speed up or slow down replication of parasites.
For example, if a genotype has an allele with a fitness factor of 1
at one locus and another allele with a fitness factor of 0.8 at a
second locus, then the parasites with the genotype will replicate 20%
slower than the baseline.
# <a name="elt-pharmacology"></a> Drug parameters (PK, PD and usage)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology)
```xml
<pharmacology>
IN THIS ORDER:
|   <treatments ... /> 
|   <drugs ... /> 
</pharmacology>
```
*  [treatments](#elt-treatments)
*  [drugs](#elt-drugs)

#### Documentation (element)

Drug model parameters and drug usage parameters

#### Documentation (type)

A library of drug related data for the PK/PD model.

# <a name="elt-treatments"></a> Treatments library
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments)
```xml
<treatments>
IN THIS ORDER:
| ( <schedule ... /> )+
| ( <dosages ... /> )+
</treatments>
```
*  [schedule](#elt-schedule)
*  [dosages](#elt-dosages)

#### Documentation (element)

A library of drug deployment schedules and dosages.

# <a name="elt-schedule"></a> schedule
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [schedule](#elt-schedule)
```xml
<schedule
    name=string
  >
IN THIS ORDER:
| ( <medicate ... /> )*
</schedule>
```
*  [medicate](#elt-medicate)

#### Documentation (type)

A schedule for the administration of drugs in a course of treatment.

Note that dose sizes are multiplied by some multiplier (see dosages)
and the times of all doses may be delayed.

### Attributes
#### Name
```xml
name=string
```

Name for referring to this deployment schedule
# <a name="elt-medicate"></a> medicate
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [schedule](#elt-schedule) → [medicate](#elt-medicate)
```xml
<medicate
    drug=string
    mg=double
    hour=double
  />
```
### Attributes
#### drug
```xml
drug=string
```

Abbreviated name of drug compound
#### Drug dose (mg with multiplier)
```xml
mg=double
```
**Units:** mg per something


Quantity of drug compound in mg per *something*. A separate dosage
table must be used when medicating, which may specify multipliers of
this number based on patient age or weight.
#### Time of administration
```xml
hour=double
```
**Units:** Hours
**Min:** 0


Number of hours past start of timestep this drug dose is administered
at (first dose should be at hour 0).
# <a name="elt-dosages"></a> dosages
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [dosages](#elt-dosages)
```xml
<dosages
    name=string
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| | ( <age ... /> )+
| | ( <bodymass ... /> )+
| |   <multiply ... /> 
</dosages>
```
*  [age](#elt-age-4)
*  [bodymass](#elt-bodymass)
*  [multiply](#elt-multiply)

#### Documentation (type)

A table for selecting a dose size. There are several ways this can
work: using the patient's age or body mass in a look-up table to get a
multplier, or directly using body mass as the multiplier.

The doses specified in "mg" in the treatment schedule are then
multiplied by this multiplier.

### Attributes
#### Name
```xml
name=string
```

Name for referring to this dosage table
# <a name="elt-age-4"></a> Look-up table (age)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [dosages](#elt-dosages) → [age](#elt-age-4)
```xml
<age
    lowerbound=double
    dose_mult=double
  />
```
#### Documentation (element)

Select dose multiplier from a look-up table using the patient's age.

#### Documentation (type)

A look-up table which uses patient age (in years) or weight (in kg) to
find a multiplier.

### Attributes
#### Lower bound (inclusive)
```xml
lowerbound=double
```
**Units:** years or kg
**Min:** 0

#### Dose multiplier
```xml
dose_mult=double
```
**Min:** 0


The dose size given in the schedule (in "mg") is multiplied by
this value for patients falling into this range when this
dosage table is used.
# <a name="elt-bodymass"></a> Look-up table (weight)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [dosages](#elt-dosages) → [bodymass](#elt-bodymass)
```xml
<bodymass
    lowerbound=double
    dose_mult=double
  />
```
#### Documentation (element)

Select dose multiplier from a look-up table using the patient's body mass.

#### Documentation (type)

A look-up table which uses patient age (in years) or weight (in kg) to
find a multiplier.

### Attributes
#### Lower bound (inclusive)
```xml
lowerbound=double
```
**Units:** years or kg
**Min:** 0

#### Dose multiplier
```xml
dose_mult=double
```
**Min:** 0


The dose size given in the schedule (in "mg") is multiplied by
this value for patients falling into this range when this
dosage table is used.
# <a name="elt-multiply"></a> Multiply dose
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [treatments](#elt-treatments) → [dosages](#elt-dosages) → [multiply](#elt-multiply)
```xml
<multiply
    by=("kg")
  />
```
#### Documentation (element)

Multiply the dose by some quantity, such as patient weight.

### Attributes
#### By what?
```xml
by=("kg")
```

Quantity to multiply the dose by. Only option is "kg"
(patient weight in kg).
# <a name="elt-drugs"></a> Drug library
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs)
```xml
<drugs>
IN THIS ORDER:
| ( <drug ... /> )+
</drugs>
```
*  [drug](#elt-drug)

#### Documentation (element)

A library of drug PK/PD data.

# <a name="elt-drug"></a> drug
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug)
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

#### Documentation (type)

A drug description with PK/PD parameters.

### Attributes
#### abbrev
```xml
abbrev=string
```
# <a name="elt-PD"></a> PD
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD)
```xml
<PD
  [ locus=string ]
  >
IN THIS ORDER:
| ( <phenotype ... /> )+
</PD>
```
*  [phenotype](#elt-phenotype)

### Attributes
#### Locus
```xml
locus=string
```

Optional; if present specifies the locus corresponding to this
drug's PD phenotypes: each phenotype must then match one of
that locus's alleles. Otherwise the drug should specify only
one phenotype.
There is currently a one-to-many correspondance between loci
and drugs.
# <a name="elt-phenotype"></a> PD parameters for some allele / resistance phenotype
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD) → [phenotype](#elt-phenotype)
```xml
<phenotype
  [ name=string ]
  >
IN THIS ORDER:
| ( <restriction ... /> )*
|   <max_killing_rate ... /> 
|   <IC50 ... /> 
|   <slope ... /> 
</phenotype>
```
*  [restriction](#elt-restriction)
*  [max_killing_rate](#elt-max_killing_rate)
*  [IC50](#elt-IC50)
*  [slope](#elt-slope)

#### Documentation (element)

Pharmaco-Dynamic parameters for some resistance phenotype.

To model resistance to this drug, describe multiple infection
phenotypes (with respect to these PD parameters) and list one
or more "restrict" elements for each phenotype.

Loci are specified elsewhere. Multiple loci may influence the
action of a single drug and each locus may influence multiple
drugs.

### Attributes
#### Name of phenotype
```xml
name=string
```

Name of the phenotype; for documentation use only.
# <a name="elt-restriction"></a> Restrict phenotype applicability to certain alleles
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD) → [phenotype](#elt-phenotype) → [restriction](#elt-restriction)
```xml
<restriction
    onLocus=string
    toAllele=string
  />
```
#### Documentation (element)

Specifies the mapping from genotype to phenotype. For each drug
type, if only one phenotype is present, restrictions need not be
specified, but otherwise restrictions must be specified.

The set of loci affecting phenotypes of this drug's action must be
fixed for any drug type. Each phenotype must list, for each of
these loci, a restriction to one or more alleles under the locus.

### Attributes
#### Locus relevant to the mapping of alleles to this phenotype
```xml
onLocus=string
```

A locus under which only a restricted set of alleles map to
this phenotype.
#### Alleles mapping to this phenotype
```xml
toAllele=string
```

One allele of a locus upon which phenotype choice depends.
If multiple alleles under this locus should map to the same
phenotype, repeat the whole "restriction onLocus..." element.
# <a name="elt-max_killing_rate"></a> Maximal parasite killing rate
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD) → [phenotype](#elt-phenotype) → [max_killing_rate](#elt-max_killing_rate)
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
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD) → [phenotype](#elt-phenotype) → [IC50](#elt-IC50)
```xml
<IC50
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
    mean=double
  />
```
#### Documentation (element)
**Units:** mg/l
**Min:** 0


Half maximal effect concentration.

If CV > 0, the IC50 is sampled from a log-normal distribution.

#### Documentation (type)

A parameter with optional log-normal heterogeneity.

The mean value must be specified. Optionally, a distribution ("distr")
and coefficient of variation ("CV") may be specified.

#### Documentation (base type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
#### mean
```xml
mean=double
```

The (linear) mean value.
# <a name="elt-slope"></a> Slope of effect curve
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PD](#elt-PD) → [phenotype](#elt-phenotype) → [slope](#elt-slope)
```xml
<slope>
    double
</slope>
```
#### Documentation (element)
**Units:** dimensionless


n — Slope of the concentration effect curve

# <a name="elt-PK"></a> PK
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK)
```xml
<PK>
IN THIS ORDER:
|   <negligible_concentration ... /> 
| EXACTLY ONE OF:
| |   <half_life ... /> 
| | IN THIS ORDER:
| | |   <k ... /> 
| | |   <m_exponent ... /> 
| [ <k_a ... /> ]
| [ <conversion ... /> ]
|   <vol_dist ... /> 
| [ <compartment2 ... /> ]
| [ <compartment3 ... /> ]
</PK>
```
*  [negligible_concentration](#elt-negligible_concentration)
*  [half_life](#elt-half_life)
*  [k](#elt-k)
*  [m_exponent](#elt-m_exponent)
*  [k_a](#elt-k_a)
*  [conversion](#elt-conversion)
*  [vol_dist](#elt-vol_dist)
*  [compartment2](#elt-compartment2)
*  [compartment3](#elt-compartment3)

# <a name="elt-negligible_concentration"></a> Drug concentration considered negligible
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [negligible_concentration](#elt-negligible_concentration)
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
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [half_life](#elt-half_life)
```xml
<half_life>
    double
</half_life>
```
#### Documentation (element)
**Units:** days
**Min:** 0


Used to calculate elimination rate λ, calculated as
λ = ln(2) / half_life. The basic form of decay is
C(t) = C0 * exp(-λ*t).

Alternatively, elimination rate can be specified via k
and m_exponent.

# <a name="elt-k"></a> Constant associated with elimination rate (k)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [k](#elt-k)
```xml
<k
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
    mean=double
  />
```
#### Documentation (element)
**Units:** day^-1
**Min:** 0


Constant used to calculate the elimination rate λ, which
is calculated as λ = k / (body_mass ^ m_exponent), where
body_mass is the patient's weight in kg and m_exponent is
the next parameter. The basic form of decay is
C(t) = C0 * exp(-λ*t).

If CV > 0, k is sampled per-human from the log-normal
distribution: ln N( ln(mean) - σ^2 / 2, σ^2).

Alternatively, elimination rate can be specified via half_life.

#### Documentation (type)

A parameter with optional log-normal heterogeneity.

The mean value must be specified. Optionally, a distribution ("distr")
and coefficient of variation ("CV") may be specified.

#### Documentation (base type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
#### mean
```xml
mean=double
```

The (linear) mean value.
# <a name="elt-m_exponent"></a> Constant associated with elimination rate (m_exponent)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [m_exponent](#elt-m_exponent)
```xml
<m_exponent>
    double
</m_exponent>
```
#### Documentation (element)
**Units:** day^-1
**Min:** 0


Constant used to calculate the elimination rate λ, which
is calculated as λ = k / (body_mass ^ m_exponent), where
body_mass is the patient's weight in kg and k is the
previous parameter. The basic form of decay is
C(t) = C0 * exp(-λ*t).

Alternatively, elimination rate can be specified via half_life.

Note that in the case of a conversion model, this applies
to *both* the elimination and the conversion rates.

# <a name="elt-k_a"></a> Absorption rate constant (k_a)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [k_a](#elt-k_a)
```xml
<k_a
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
    mean=double
  />
```
#### Documentation (element)
**Min:** 0


Absorption rate parameter. Not allowed for one compartment
models, but required for two and three compartment models and
one compartment with conversion model (for the parent drug
only).

#### Documentation (type)

A parameter with optional log-normal heterogeneity.

The mean value must be specified. Optionally, a distribution ("distr")
and coefficient of variation ("CV") may be specified.

#### Documentation (base type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
#### mean
```xml
mean=double
```

The (linear) mean value.
# <a name="elt-conversion"></a> Conversion parameters (parent drug)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [conversion](#elt-conversion)
```xml
<conversion>
IN ANY ORDER:
|   <metabolite ... /> 
|   <rate ... /> 
|   <molRatio ... /> 
|   <IC50_log_correlation ... /> 
</conversion>
```
*  [metabolite](#elt-metabolite)
*  [rate](#elt-rate-2)
*  [molRatio](#elt-molRatio)
*  [IC50_log_correlation](#elt-IC50_log_correlation)

#### Documentation (element)

Configures the parent drug in a conversion model.

To use a conversion model, the parent drug should have this
section defined as well as half-life or k (direct
elimination; this may be zero) and k_a (absorption rate;
this may be large).

The metabolite drug should define half-life or k (elimination
of metabolite), but not k_a (absorption rate) or this section
(conversion). It is not possible for the metabolite to itself
undergo conversion with the current models.

# <a name="elt-metabolite"></a> Metabolite drug (abbreviation)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [conversion](#elt-conversion) → [metabolite](#elt-metabolite)
```xml
<metabolite>
    string
</metabolite>
```
#### Documentation (element)

The abbreviation of the metabolite drug (e.g. "DHA" or
"DHA_AR").

# <a name="elt-rate-2"></a> Rate of conversion
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [conversion](#elt-conversion) → [rate](#elt-rate-2)
```xml
<rate
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
    mean=double
  />
```
#### Documentation (element)

Rate of conversion of parent drug to metabolite.

#### Documentation (type)

A parameter with optional log-normal heterogeneity.

The mean value must be specified. Optionally, a distribution ("distr")
and coefficient of variation ("CV") may be specified.

#### Documentation (base type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
#### mean
```xml
mean=double
```

The (linear) mean value.
# <a name="elt-molRatio"></a> Molecular weight ratio
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [conversion](#elt-conversion) → [molRatio](#elt-molRatio)
```xml
<molRatio>
    double
</molRatio>
```
#### Documentation (element)

Ratio of molecular weights: molecular weight of the
metabolite divided by molecular weight of the parent.

# <a name="elt-IC50_log_correlation"></a> IC50 log correlation
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [conversion](#elt-conversion) → [IC50_log_correlation](#elt-IC50_log_correlation)
```xml
<IC50_log_correlation>
    double
</IC50_log_correlation>
```
#### Documentation (element)
**Min:** 0
**Max:** 1


The IC50 values of parent and metabolite drugs may be
sampled from the log-normal distribution (if CV is greater than 0).
This parameter controls correlation between these samples,
measured in log-space.

If this value is 1, samples are fully correlated: a single z-score is
used to calculate both samples. If this is 0, two independent
samples are used.

Values between 0 and 1 (partial correlation) are supported;
in this case IC50 values are sampled such that
cor(log(x), log(y)) matches this value (where x, y are parent and
metabolite IC50 values).

# <a name="elt-vol_dist"></a> Volume of Distribution (Vd)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [vol_dist](#elt-vol_dist)
```xml
<vol_dist
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
    mean=double
  />
```
#### Documentation (element)
**Units:** l/kg
**Min:** 0


Volume of Distribution.

If CV > 0 this is sampled from a log-normal distribution.

#### Documentation (type)

A parameter with optional log-normal heterogeneity.

The mean value must be specified. Optionally, a distribution ("distr")
and coefficient of variation ("CV") may be specified.

#### Documentation (base type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
#### mean
```xml
mean=double
```

The (linear) mean value.
# <a name="elt-compartment2"></a> Second compartment parameters
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment2](#elt-compartment2)
```xml
<compartment2>
IN ANY ORDER:
|   <k12 ... /> 
|   <k21 ... /> 
</compartment2>
```
*  [k12](#elt-k12)
*  [k21](#elt-k21)

#### Documentation (element)

Optional element specifying conversion parameters to- and
from- a second compartment.

# <a name="elt-k12"></a> Absorption rate to compartment 2 (k12)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment2](#elt-compartment2) → [k12](#elt-k12)
```xml
<k12
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
    mean=double
  />
```
#### Documentation (element)
**Units:** day^-1
**Min:** 0


Absorption rate from the central compartment to the
first periphery compartment (2).

It is sampled per-patient when CV > 0.

#### Documentation (type)

A parameter with optional log-normal heterogeneity.

The mean value must be specified. Optionally, a distribution ("distr")
and coefficient of variation ("CV") may be specified.

#### Documentation (base type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
#### mean
```xml
mean=double
```

The (linear) mean value.
# <a name="elt-k21"></a> Absorption rate from compartment 2 (k21)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment2](#elt-compartment2) → [k21](#elt-k21)
```xml
<k21
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
    mean=double
  />
```
#### Documentation (element)
**Units:** day^-1
**Min:** 0


Absorption rate from the first periphery compartment
(2) to the central compartment.

It is sampled per-patient when CV > 0.

#### Documentation (type)

A parameter with optional log-normal heterogeneity.

The mean value must be specified. Optionally, a distribution ("distr")
and coefficient of variation ("CV") may be specified.

#### Documentation (base type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
#### mean
```xml
mean=double
```

The (linear) mean value.
# <a name="elt-compartment3"></a> Third compartment parameters
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment3](#elt-compartment3)
```xml
<compartment3>
IN ANY ORDER:
|   <k13 ... /> 
|   <k31 ... /> 
</compartment3>
```
*  [k13](#elt-k13)
*  [k31](#elt-k31)

#### Documentation (element)

Optional element specifying conversion parameters to- and
from- a third compartment.

# <a name="elt-k13"></a> Absorption rate to compartment 3 (k13)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment3](#elt-compartment3) → [k13](#elt-k13)
```xml
<k13
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
    mean=double
  />
```
#### Documentation (element)
**Units:** day^-1
**Min:** 0


Absorption rate from the central compartment to the
second periphery compartment (3).

It is sampled per-patient when CV > 0.

#### Documentation (type)

A parameter with optional log-normal heterogeneity.

The mean value must be specified. Optionally, a distribution ("distr")
and coefficient of variation ("CV") may be specified.

#### Documentation (base type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
#### mean
```xml
mean=double
```

The (linear) mean value.
# <a name="elt-k31"></a> Absorption rate from compartment 3 (k31)
→ [scenario](#elt-scenario) → [pharmacology](#elt-pharmacology) → [drugs](#elt-drugs) → [drug](#elt-drug) → [PK](#elt-PK) → [compartment3](#elt-compartment3) → [k31](#elt-k31)
```xml
<k31
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
    mean=double
  />
```
#### Documentation (element)
**Units:** day^-1
**Min:** 0


Absorption rate from the second periphery compartment
(3) to the central compartment.

It is sampled per-patient when CV > 0.

#### Documentation (type)

A parameter with optional log-normal heterogeneity.

The mean value must be specified. Optionally, a distribution ("distr")
and coefficient of variation ("CV") may be specified.

#### Documentation (base type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
#### mean
```xml
mean=double
```

The (linear) mean value.
# <a name="elt-diagnostics"></a> Diagnostic parameters
→ [scenario](#elt-scenario) → [diagnostics](#elt-diagnostics)
```xml
<diagnostics>
IN THIS ORDER:
| ( <diagnostic ... /> )*
</diagnostics>
```
*  [diagnostic](#elt-diagnostic-3)

#### Documentation (element)

Diagnostic model parameters

# <a name="elt-diagnostic-3"></a> diagnostic
→ [scenario](#elt-scenario) → [diagnostics](#elt-diagnostics) → [diagnostic](#elt-diagnostic-3)
```xml
<diagnostic
    name=string
  [ units=("Other" or "Garki" or "Malariatherapy") ]
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <deterministic ... /> 
| |   <stochastic ... /> 
</diagnostic>
```
*  [deterministic](#elt-deterministic)
*  [stochastic](#elt-stochastic)

### Attributes
#### Name of diagnostic
```xml
name=string
```

Name of this diagnostic (parameterisation). May be used elsewhere in
the XML document to refer to this set of diagnostic parameters.
#### Parasite density units / methodology
```xml
units=("Other" or "Garki" or "Malariatherapy")
```

Parasite densities, as estimated according to standard microscopy
methods, the Garki method, and as derived from Malariatherapy data
are not equivalent. Internally, a "bias" factor is used to convert
values estimated by one methods to values comparable with another
(see AJTMHv75 supplement 2 pp20-21).
This option allows specification of which methodology the density
given in the diagnostic specification is measured with. Values
allowed are: Malariatherapy, Garki and Other. If not specified,
Other is assumed, unless the GARKI_DENSITY_BIAS model option is used,
in which case this option must be specified.
# <a name="elt-deterministic"></a> Deterministic detection
→ [scenario](#elt-scenario) → [diagnostics](#elt-diagnostics) → [diagnostic](#elt-diagnostic-3) → [deterministic](#elt-deterministic)
```xml
<deterministic
    minDensity=double
  />
```
#### Documentation (element)

Specify that an artificial deterministic test is used: outcome is
positive if parasite density is at least the minimum given.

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
→ [scenario](#elt-scenario) → [diagnostics](#elt-diagnostics) → [diagnostic](#elt-diagnostic-3) → [stochastic](#elt-stochastic)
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
*  [human](schema-40-human#elt-human-2)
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
model/util/ModelOptions.h and should also be in the wiki.

# <a name="elt-clinical"></a> clinical
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical)
```xml
<clinical
    healthSystemMemory=string
  >
IN ANY ORDER:
| [ <NeonatalMortality ... /> ]
| [ <NonMalariaFevers ... /> ]
</clinical>
```
*  [NeonatalMortality](#elt-NeonatalMortality)
*  [NonMalariaFevers](#elt-NonMalariaFevers-2)

#### Documentation (type)

Description of clinical parameters that are related to the health-system description, but which contain data
that cannot be changed as part of an intervention and that are not restricted to treatment.

### Attributes
#### Follow-up period during which recurrence is considered a treatment failure
```xml
healthSystemMemory=string
```
**Units:** User-defined (defaults to steps)


Follow-up period during which a recurrence is
considered to be a treatment failure
Can be specified in steps (e.g. 6t) or days (e.g. 28d).
# <a name="elt-NeonatalMortality"></a> Neonatal mortality parameters
→ [scenario](#elt-scenario) → [model](#elt-model) → [clinical](#elt-clinical) → [NeonatalMortality](#elt-NeonatalMortality)
```xml
<NeonatalMortality
    diagnostic=string
  />
```
### Attributes
#### Diagnostic used to parameterise model
```xml
diagnostic=string
```

The name of a diagnostic used to parameterise the model.
Neonatal mortality is derived from malaria patency of a certain
sub-population of humans. This is the diagnostic used to asses
patency for this purpose.
If this is not specified, the monitoring diagnostic is used.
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
*  [group](schema-40-intervs#elt-group-3)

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
*  [group](schema-40-intervs#elt-group-3)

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
*  [group](schema-40-intervs#elt-group-3)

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
# <a name="elt-vivax"></a> Vivax model parameters
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax)
```xml
<vivax>
IN ANY ORDER:
|   <probBloodStageInfectiousToMosq ... /> 
|   <hypnozoiteRelease ... /> 
|   <bloodStageProtectionLatency ... /> 
|   <bloodStageLengthDays ... /> 
|   <clinicalEvents ... /> 
</vivax>
```
*  [probBloodStageInfectiousToMosq](#elt-probBloodStageInfectiousToMosq)
*  [hypnozoiteRelease](#elt-hypnozoiteRelease)
*  [bloodStageProtectionLatency](#elt-bloodStageProtectionLatency)
*  [bloodStageLengthDays](#elt-bloodStageLengthDays)
*  [clinicalEvents](#elt-clinicalEvents)

#### Documentation (element)

This describes Vivax model parameters, and is required when using the
VIVAX_SIMPLE_MODEL model option.

# <a name="elt-probBloodStageInfectiousToMosq"></a> Probability of mosquito infection
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [probBloodStageInfectiousToMosq](#elt-probBloodStageInfectiousToMosq)
```xml
<probBloodStageInfectiousToMosq
    value=double
  />
```
#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


The chance of a feeding mosquito becoming infected, given that the
host is patent. (This may be adjusted by transmission-blocking vaccines.)

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-hypnozoiteRelease"></a> Hypnozoite releases
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [hypnozoiteRelease](#elt-hypnozoiteRelease)
```xml
<hypnozoiteRelease
  [ pSecondRelease=double ] DEFAULT VALUE 0
  >
IN ANY ORDER:
|   <numberHypnozoites ... /> 
|   <firstReleaseDays ... /> 
| [ <secondReleaseDays ... /> ]
</hypnozoiteRelease>
```
*  [numberHypnozoites](#elt-numberHypnozoites)
*  [firstReleaseDays](#elt-firstReleaseDays)
*  [secondReleaseDays](#elt-secondReleaseDays)

#### Documentation (element)

Describes the number and times of hypnozoite releases.

#### Documentation (type)

This element defines probabilites when and how many hypnozoites are released from the liverstage into the blood.

The gap between the start of a new brood of hypnozoites and its release are defined as follows:

latentP + latentRelapse + randomReleaseDelay

randomReleaseDelay is based on one or two lognormal distributions, which are defined in firstRelease and optionally secondRelease.

You can define 2 release distributions, which get added together and represent the probability of hypnozoites which get released before winter (first release) or after (second release).

You can omit the secondRelease element if no release to the blood happens after winter.

### Attributes
#### latent relapse days
```xml
pSecondRelease=double
```
**Default value:** 0

Probability of a second release. If undefined it is zero.
# <a name="elt-numberHypnozoites"></a> Number of Hypnozoites
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [hypnozoiteRelease](#elt-hypnozoiteRelease) → [numberHypnozoites](#elt-numberHypnozoites)
```xml
<numberHypnozoites
    max=int
    base=double
  />
```
#### Documentation (element)

numberHypnozoites calculates the number of hypnozoites in the liver stage based on a base which is between 0 and 1.

This number is random based on the following distribution and normalized:

max
∑ (base ^ n)
n = 0

### Attributes
#### max
```xml
max=int
```
#### base
```xml
base=double
```
# <a name="elt-firstReleaseDays"></a> firstReleaseDays
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [hypnozoiteRelease](#elt-hypnozoiteRelease) → [firstReleaseDays](#elt-firstReleaseDays)
```xml
<firstReleaseDays
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
    mean=double
    latentRelapse=double
  />
```
#### Documentation (type)

Hypnozoites are released after a delay, calculated as:
roundToTSFromDays(delay + latentRelapse)

Here, roundToTSFromDays rounds the input (in days) to the nearest timestep,
delay is sampled from a log-normal, and latentRelapse is the
parameter specified here.

The delay is sampled from a log-normal distribution, parameterised via
the (linear) mean and CV (coefficient of variation) given here.

#### Documentation (base type)

A parameter with optional log-normal heterogeneity.

The mean value must be specified. Optionally, a distribution ("distr")
and coefficient of variation ("CV") may be specified.

#### Documentation (base type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
#### mean
```xml
mean=double
```

The (linear) mean value.
#### latent relapse days
```xml
latentRelapse=double
```

Usually between 10 and 15 days.
# <a name="elt-secondReleaseDays"></a> secondReleaseDays
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [hypnozoiteRelease](#elt-hypnozoiteRelease) → [secondReleaseDays](#elt-secondReleaseDays)
```xml
<secondReleaseDays
  [ CV=double ]
  [ distr=("const" or "lognormal") ] DEFAULT VALUE const
    mean=double
    latentRelapse=double
  />
```
#### Documentation (type)

Hypnozoites are released after a delay, calculated as:
roundToTSFromDays(delay + latentRelapse)

Here, roundToTSFromDays rounds the input (in days) to the nearest timestep,
delay is sampled from a log-normal, and latentRelapse is the
parameter specified here.

The delay is sampled from a log-normal distribution, parameterised via
the (linear) mean and CV (coefficient of variation) given here.

#### Documentation (base type)

A parameter with optional log-normal heterogeneity.

The mean value must be specified. Optionally, a distribution ("distr")
and coefficient of variation ("CV") may be specified.

#### Documentation (base type)

A parameter with optional heterogeneity.

The mean cannot be specified (unless this type is extended).
Optionally, a distribution ("distr") and coefficient of variation ("CV") may be specified.

### Attributes
#### Coefficient of variation
```xml
CV=double
```
**Units:** unitless


The (linear) coefficient of variation.
This value must be specified when a (non-constant) distribution is used.
Note that specifying CV="0" has the same effect as distr="const" and
disables sampling of this parameter, even if distr is not "const". 
#### Distribution
```xml
distr=("const" or "lognormal")
```
**Default value:** const

To allow heterogeneity, a distribution must be specified.
Valid options are as follows.
"const": no variation or sampling. Specifying distr="const" has the
same effect as not specifying distr at all.
"lognormal": the parameter is sampled from a log-normal distribution.
Note that the "mean" and "CV" values are linear (arithmetic) properties
of the distribution and not log-space properties.
#### mean
```xml
mean=double
```

The (linear) mean value.
#### latent relapse days
```xml
latentRelapse=double
```

Usually between 10 and 15 days.
# <a name="elt-bloodStageProtectionLatency"></a> Blood stage protection latency
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [bloodStageProtectionLatency](#elt-bloodStageProtectionLatency)
```xml
<bloodStageProtectionLatency
    value=double
  />
```
#### Documentation (element)
**Min:** 0


The length of time after expiry of a blood-stage infection during
which relapses from the same brood are supressed by the immune
system.

This is rounded to the nearest time-step.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-bloodStageLengthDays"></a> Blood stage length
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [bloodStageLengthDays](#elt-bloodStageLengthDays)
```xml
<bloodStageLengthDays
    scale=double
    shape=double
    distr=("weibull")
  />
```
#### Documentation (element)
**Units:** Days


Parameters used to sample the length of blood-stage infections from
a Weibull distribution (scale parameter lambda, shape parameter k).

#### Documentation (type)

Parameters of a Weibull distribution.

### Attributes
#### Scale
```xml
scale=double
```

The Weibull scale parameter (λ).
#### shape
```xml
shape=double
```

The Weibull shape parameter (k).
#### Distribution
```xml
distr=("weibull")
```

To allow heterogeneity, a distribution must be specified.
In this case, only "weibull" is allowed.
# <a name="elt-clinicalEvents"></a> clinicalEvents
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [clinicalEvents](#elt-clinicalEvents)
```xml
<clinicalEvents>
IN THIS ORDER:
|   <pPrimaryInfection ... /> 
|   <pRelapseOne ... /> 
|   <pRelapseTwoPlus ... /> 
|   <pEventIsSevere ... /> 
</clinicalEvents>
```
*  [pPrimaryInfection](#elt-pPrimaryInfection)
*  [pRelapseOne](#elt-pRelapseOne)
*  [pRelapseTwoPlus](#elt-pRelapseTwoPlus)
*  [pEventIsSevere](#elt-pEventIsSevere)

#### Documentation (type)

This elements holds all information about probabilites for clinical events from infections and relapses.

# <a name="elt-pPrimaryInfection"></a> pPrimaryInfection
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [clinicalEvents](#elt-clinicalEvents) → [pPrimaryInfection](#elt-pPrimaryInfection)
```xml
<pPrimaryInfection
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
# <a name="elt-pRelapseOne"></a> pRelapseOne
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [clinicalEvents](#elt-clinicalEvents) → [pRelapseOne](#elt-pRelapseOne)
```xml
<pRelapseOne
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
# <a name="elt-pRelapseTwoPlus"></a> pRelapseTwoPlus
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [clinicalEvents](#elt-clinicalEvents) → [pRelapseTwoPlus](#elt-pRelapseTwoPlus)
```xml
<pRelapseTwoPlus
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
→ [scenario](#elt-scenario) → [model](#elt-model) → [vivax](#elt-vivax) → [clinicalEvents](#elt-clinicalEvents) → [pEventIsSevere](#elt-pEventIsSevere)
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
    latentp=string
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
latentp=string
```
**Units:** User defined (default: steps)
**Min:** 0
**Max:** 20


Pre-erythrocytic latent period
Can be specified in steps (e.g. 3t) or days (e.g. 15d).
# <a name="elt-parameter"></a> parameter
→ [scenario](#elt-scenario) → [model](#elt-model) → [parameters](#elt-parameters) → [parameter](#elt-parameter)
```xml
<parameter
  [ name=string ]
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
