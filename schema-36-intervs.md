# Generated schema 36 documentation (interventions)
This page is automatically generated from the following schema file: `scenario_36.xsd`.
I recommend against editing it because edits will likely be lost later.

Key:
```
  abc           required (one)
[ def ]         optional (zero or one)
( ghi )*        any number (zero or more)
( jkl )+        at least one
( mno ){2,inf}  two or more occurrences
```
# <a name="elt-interventions"></a> Preventative interventions
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions)
```xml
<interventions
    name=string
  >
IN ANY ORDER:
| [ <changeHS ... /> ]
| [ <changeEIR ... /> ]
| [ <importedInfections ... /> ]
| [ <insertR_0Case ... /> ]
| [ <uninfectVectors ... /> ]
| [ <vectorPop ... /> ]
| [ <vectorTrap ... /> ]
| [ <human ... /> ]
</interventions>
```
*  [changeHS](#elt-changeHS)
*  [changeEIR](#elt-changeEIR)
*  [importedInfections](#elt-importedInfections)
*  [insertR_0Case](#elt-insertR_0Case)
*  [uninfectVectors](#elt-uninfectVectors)
*  [vectorPop](#elt-vectorPop)
*  [vectorTrap](#elt-vectorTrap)
*  [human](schema-36-human#elt-human)

#### Documentation (element)

List of interventions. Generally these are either point-time
distributions of something to some subset of the population, or
continuous-time distribution targetting individuals when they
reach a certain age.

### Attributes
#### Name of intervention set
```xml
name=string
```

Name of set of interventions
# <a name="elt-changeHS"></a> Change health system
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [changeHS](#elt-changeHS)
```xml
<changeHS
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</changeHS>
```
*  [timedDeployment](#elt-timedDeployment)

#### Documentation (element)

Changes to the health system

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-timedDeployment"></a> timedDeployment
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [changeHS](#elt-changeHS) → [timedDeployment](#elt-timedDeployment)
```xml
<timedDeployment
    time=string
  >
IN THIS ORDER:
| EXACTLY ONE OF:
| |   <EventScheduler ... /> 
| |   <ImmediateOutcomes ... /> 
| |   <DecisionTree5Day ... /> 
|   <CFR ... /> 
|   <pSequelaeInpatient ... /> 
</timedDeployment>
```
*  [EventScheduler](schema-36#elt-EventScheduler)
*  [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes)
*  [DecisionTree5Day](schema-36#elt-DecisionTree5Day)
*  [CFR](schema-36#elt-CFR-2)
*  [pSequelaeInpatient](schema-36#elt-pSequelaeInpatient)

#### Documentation (type)

A complete replacement health system. Replaces all previous properties.
(Health system can be replaced multiple times if necessary.)

#### Documentation (base type)

Description of case management system, used to specify the initial model
or a replacement (an intervention). Encompasses case management
data and some other data required to derive case outcomes.

Contains a sub-element describing the particular health-system in use.
Health system data is here defined as data used to decide on a treatment
strategy, given a case requiring treatment.

### Attributes
#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this replacement occurs. See doc on
intervention period and on monitoring/startDate for
details of how times work.
Can be specified in steps, days, years, or as a date
(examples: 15t, 75d, 0.2y, 2000-03-16).
# <a name="elt-uncomplicated"></a> uncomplicated
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [uncomplicated](#elt-uncomplicated)
```xml
<uncomplicated
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</uncomplicated>
```
*  [multiple](schema-36-human#elt-multiple)
*  [caseType](schema-36-human#elt-caseType-2)
*  [diagnostic](schema-36-human#elt-diagnostic)
*  [random](schema-36-human#elt-random)
*  [age](schema-36-human#elt-age)
*  [noTreatment](schema-36-human#elt-noTreatment)
*  [treatFailure](schema-36-human#elt-treatFailure)
*  [treatPKPD](schema-36-human#elt-treatPKPD)
*  [treatSimple](schema-36-human#elt-treatSimple)
*  [deploy](schema-36-human#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-caseType"></a> caseType
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [caseType](#elt-caseType)
```xml
<caseType
  [ name=string ]
  >
IN ANY ORDER:
|   <firstLine ... /> 
|   <secondLine ... /> 
</caseType>
```
*  [firstLine](#elt-firstLine)
*  [secondLine](#elt-secondLine)

#### Documentation (type)

A switch which choses a branch deterministically, based on whether the
patient was treated recently (second line) or not (first line).

For uncomplicated cases only.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-firstLine"></a> firstLine
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [caseType](#elt-caseType) → [firstLine](#elt-firstLine)
```xml
<firstLine
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</firstLine>
```
*  [multiple](schema-36-human#elt-multiple)
*  [caseType](schema-36-human#elt-caseType-2)
*  [diagnostic](schema-36-human#elt-diagnostic)
*  [random](schema-36-human#elt-random)
*  [age](schema-36-human#elt-age)
*  [noTreatment](schema-36-human#elt-noTreatment)
*  [treatFailure](schema-36-human#elt-treatFailure)
*  [treatPKPD](schema-36-human#elt-treatPKPD)
*  [treatSimple](schema-36-human#elt-treatSimple)
*  [deploy](schema-36-human#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-secondLine"></a> secondLine
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [caseType](#elt-caseType) → [secondLine](#elt-secondLine)
```xml
<secondLine
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</secondLine>
```
*  [multiple](schema-36-human#elt-multiple)
*  [caseType](schema-36-human#elt-caseType-2)
*  [diagnostic](schema-36-human#elt-diagnostic)
*  [random](schema-36-human#elt-random)
*  [age](schema-36-human#elt-age)
*  [noTreatment](schema-36-human#elt-noTreatment)
*  [treatFailure](schema-36-human#elt-treatFailure)
*  [treatPKPD](schema-36-human#elt-treatPKPD)
*  [treatSimple](schema-36-human#elt-treatSimple)
*  [deploy](schema-36-human#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-positive"></a> positive
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [diagnostic](#elt-diagnostic-2) → [positive](#elt-positive)
```xml
<positive
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</positive>
```
*  [multiple](schema-36-human#elt-multiple)
*  [caseType](schema-36-human#elt-caseType-2)
*  [diagnostic](schema-36-human#elt-diagnostic)
*  [random](schema-36-human#elt-random)
*  [age](schema-36-human#elt-age)
*  [noTreatment](schema-36-human#elt-noTreatment)
*  [treatFailure](schema-36-human#elt-treatFailure)
*  [treatPKPD](schema-36-human#elt-treatPKPD)
*  [treatSimple](schema-36-human#elt-treatSimple)
*  [deploy](schema-36-human#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-outcome"></a> outcome
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [random](#elt-random-2) → [outcome](#elt-outcome)
```xml
<outcome
  [ name=string ]
    p=double
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</outcome>
```
*  [multiple](schema-36-human#elt-multiple)
*  [caseType](schema-36-human#elt-caseType-2)
*  [diagnostic](schema-36-human#elt-diagnostic)
*  [random](schema-36-human#elt-random)
*  [age](schema-36-human#elt-age)
*  [noTreatment](schema-36-human#elt-noTreatment)
*  [treatFailure](schema-36-human#elt-treatFailure)
*  [treatPKPD](schema-36-human#elt-treatPKPD)
*  [treatSimple](schema-36-human#elt-treatSimple)
*  [deploy](schema-36-human#elt-deploy)

#### Documentation (base type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
#### Probability
```xml
p=double
```
**Units:** None
**Min:** 0
**Max:** 1


Probability of selecting this outcome. The sum of
probabilities across all outcomes must be 1.
# <a name="elt-age-2"></a> Age range
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [age](#elt-age-3) → [age](#elt-age-2)
```xml
<age
  [ name=string ]
    lb=double
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</age>
```
*  [multiple](schema-36-human#elt-multiple)
*  [caseType](schema-36-human#elt-caseType-2)
*  [diagnostic](schema-36-human#elt-diagnostic)
*  [random](schema-36-human#elt-random)
*  [age](schema-36-human#elt-age)
*  [noTreatment](schema-36-human#elt-noTreatment)
*  [treatFailure](schema-36-human#elt-treatFailure)
*  [treatPKPD](schema-36-human#elt-treatPKPD)
*  [treatSimple](schema-36-human#elt-treatSimple)
*  [deploy](schema-36-human#elt-deploy)

#### Documentation (element)

Describes a branch, selected for patients of a certain age.

#### Documentation (base type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
#### Lower bound (inclusive)
```xml
lb=double
```
**Min:** 0

# <a name="elt-negative"></a> negative
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [diagnostic](#elt-diagnostic-2) → [negative](#elt-negative)
```xml
<negative
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</negative>
```
*  [multiple](schema-36-human#elt-multiple)
*  [caseType](schema-36-human#elt-caseType-2)
*  [diagnostic](schema-36-human#elt-diagnostic)
*  [random](schema-36-human#elt-random)
*  [age](schema-36-human#elt-age)
*  [noTreatment](schema-36-human#elt-noTreatment)
*  [treatFailure](schema-36-human#elt-treatFailure)
*  [treatPKPD](schema-36-human#elt-treatPKPD)
*  [treatSimple](schema-36-human#elt-treatSimple)
*  [deploy](schema-36-human#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-diagnostic-2"></a> diagnostic
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [diagnostic](#elt-diagnostic-2)
```xml
<diagnostic
    diagnostic=string
  [ name=string ]
  >
IN ANY ORDER:
|   <positive ... /> 
|   <negative ... /> 
</diagnostic>
```
*  [positive](#elt-positive)
*  [negative](#elt-negative)

#### Documentation (type)

A switch which choses a branch deterministically, based on the outcome
of some type of diagnostic.

### Attributes
#### Name of diagnostic
```xml
diagnostic=string
```

Should match the name of some parameterised diagnostic (see
scenario/diagnostics).
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-random-2"></a> random
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [random](#elt-random-2)
```xml
<random
  [ name=string ]
  >
IN THIS ORDER:
| ( <outcome ... /> )+
</random>
```
*  [outcome](#elt-outcome)

#### Documentation (type)

A switch which choses a branch randomly.

Each branch must be listed with a probability; the sum of all these
probabilities must equal 1.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-age-3"></a> age
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [age](#elt-age-3)
```xml
<age
  [ name=string ]
  >
IN THIS ORDER:
| ( <age ... /> )+
</age>
```
*  [age](#elt-age-2)

#### Documentation (type)

A switch which choses a branch deterministically, based on the
patient's age (in years).

Categories must uniquely cover all ages from birth, with no upper
bound. Categories must be listed in order of age, increasing; the first
must have lower bound 0. Upper bounds are equal to the lower bound of
the next category, (but are exclusive where lower bounds are
inclusive); the last category has no upper bound.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-treatPKPD-2"></a> treatPKPD
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [treatPKPD](#elt-treatPKPD-2)
```xml
<treatPKPD
    schedule=string
    dosage=string
  [ delay_h=double ] DEFAULT VALUE 0
  />
```
#### Documentation (type)

A command to administer drugs according to a given schedule and
dosage table, optionally with a delay.

### Attributes
#### Name of treatment schedule
```xml
schedule=string
```

The name of a schedule to use for treatment.
#### Name of dosage table
```xml
dosage=string
```

The name of a dosage table to use for treatment.
#### Delay (hours)
```xml
delay_h=double
```
**Default value:** 0

Optionally, this can be given to delay the start of treatment by a
given number of hours. If not specified, treatment is not delayed. If
a delay is given, all medications within the treatment schedule used
are delayed by this number of hours.
# <a name="elt-treatSimple-2"></a> treatSimple
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [treatSimple](#elt-treatSimple-2)
```xml
<treatSimple
    durationLiver=string
    durationBlood=string
  />
```
#### Documentation (type)

Simple treatment model, targetting liver- and/or blood-stage
infections. This is all-or-nothing treatment which, when deploymed,
completely clears all infections of the targetted stages. This makes it
unsuitable for modeling resistance, but suitable for use with simple
infection models.

Infections are considered liver-stage when less than five days old and
blood-stage after that. Effects are described independently for the two
stages.

### Attributes
#### Length of liver-stage effect
```xml
durationLiver=string
```
**Units:** User defined


Controls action on liver-stage infections. 0 means no action, -1 step
is a compatibility option to act like treatment before schema version
32 (which removed infections retrospectively), 1 step or any duration
which equals some whole number of steps n>0 means to clear all
liver-stage infections found on the next 1 or n steps.
Note on -1 compatibility option: the main difference to 1 step
(clearing on the next timestep) is that parasite densities will be
reduced immediately, and thus from the point of view of surveys and
mass screen and treat interventions a peak in density which is
immediately treated through case management will not be seen.
Can be specified in steps (e.g. 1t, -1t) or days (e.g. 5d).
#### Length of blood-stage effect
```xml
durationBlood=string
```
**Units:** User defined


Controls action on blood-stage infections. 0 means no action, -1 step
is a compatibility option to act like treatment before schema version
32 (which removed infections retrospectively), 1 step or any duration
which equals some whole number of steps n>0 means to clear all
blood-stage infections found on the next 1 or n steps.
Note on -1 compatibility option: the main difference to 1 step
(clearing on the next timestep) is that parasite densities will be
reduced immediately, and thus from the point of view of surveys and
mass screen and treat interventions a peak in density which is
immediately treated through case management will not be seen.
Can be specified in steps (e.g. 1t, -1t) or days (e.g. 5d).
# <a name="elt-deploy-2"></a> deploy
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [human](schema-36-human#elt-human) → [component](schema-36-human#elt-component-2) → [decisionTree](schema-36-human#elt-decisionTree) → [multiple](schema-36-human#elt-multiple) → [deploy](#elt-deploy-2)
```xml
<deploy
    component=string
  />
```
#### Documentation (type)

Deploy one or more intervention components.

### Attributes
#### Component identifier
```xml
component=string
```

The identifier (short name) of a component.
# <a name="elt-complicated"></a> complicated
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [complicated](#elt-complicated)
```xml
<complicated
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</complicated>
```
*  [multiple](schema-36-human#elt-multiple)
*  [caseType](schema-36-human#elt-caseType-2)
*  [diagnostic](schema-36-human#elt-diagnostic)
*  [random](schema-36-human#elt-random)
*  [age](schema-36-human#elt-age)
*  [noTreatment](schema-36-human#elt-noTreatment)
*  [treatFailure](schema-36-human#elt-treatFailure)
*  [treatPKPD](schema-36-human#elt-treatPKPD)
*  [treatSimple](schema-36-human#elt-treatSimple)
*  [deploy](schema-36-human#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-ClinicalOutcomes"></a> ClinicalOutcomes
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes)
```xml
<ClinicalOutcomes>
IN THIS ORDER:
|   <maxUCSeekingMemory ... /> 
|   <uncomplicatedCaseDuration ... /> 
|   <complicatedCaseDuration ... /> 
|   <complicatedRiskDuration ... /> 
| ( <dailyPrImmUCTS ... /> )+
</ClinicalOutcomes>
```
*  [maxUCSeekingMemory](#elt-maxUCSeekingMemory)
*  [uncomplicatedCaseDuration](#elt-uncomplicatedCaseDuration)
*  [complicatedCaseDuration](#elt-complicatedCaseDuration)
*  [complicatedRiskDuration](#elt-complicatedRiskDuration)
*  [dailyPrImmUCTS](#elt-dailyPrImmUCTS)

#### Documentation (type)

Description of base parameters of the clinical model.

# <a name="elt-maxUCSeekingMemory"></a> Max UC treatment-seeking memory
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [maxUCSeekingMemory](#elt-maxUCSeekingMemory)
```xml
<maxUCSeekingMemory>
    int
</maxUCSeekingMemory>
```
#### Documentation (element)
**Units:** Days
**Min:** 0
**Max:** unbounded


Maximum number of timesteps (including first day of case) that an individual with an uncomplicated case of
malaria will remember he/she was sick before resetting. 

# <a name="elt-uncomplicatedCaseDuration"></a> Uncomplicated case duration
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [uncomplicatedCaseDuration](#elt-uncomplicatedCaseDuration)
```xml
<uncomplicatedCaseDuration>
    int
</uncomplicatedCaseDuration>
```
#### Documentation (element)
**Units:** Days
**Min:** 1
**Max:** unbounded


Fixed length of an uncomplicated case of malarial or non-malarial
sickness (from treatment seeking until return to life-as-usual).
Usually 3.

# <a name="elt-complicatedCaseDuration"></a> Complicated case duration
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [complicatedCaseDuration](#elt-complicatedCaseDuration)
```xml
<complicatedCaseDuration>
    int
</complicatedCaseDuration>
```
#### Documentation (element)
**Units:** Days
**Min:** 1
**Max:** unbounded


Fixed length of a complicated or severe case of malaria
(from treatment seeking until return to life-as-usual).

# <a name="elt-complicatedRiskDuration"></a> Complicated risk duration
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [complicatedRiskDuration](#elt-complicatedRiskDuration)
```xml
<complicatedRiskDuration>
    int
</complicatedRiskDuration>
```
#### Documentation (element)
**Units:** Days
**Min:** 1
**Max:** unbounded


Number of days for which humans are at risk of death during a severe
or complicated case of malaria. Cannot be greater than the duration
of a complicated case or less than 1 day.

# <a name="elt-dailyPrImmUCTS"></a> Daily probability of immediate treatment seeking for uncomplicated cases
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [ClinicalOutcomes](#elt-ClinicalOutcomes) → [dailyPrImmUCTS](#elt-dailyPrImmUCTS)
```xml
<dailyPrImmUCTS>
    double
</dailyPrImmUCTS>
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


It is sometimes desirable to model delays to treatment-seeking in
uncomplicated cases. While treatment of drugs can be delayed within
case management trees to provide a similar effect, this doesn't
delay any of the decisions, including diagnostics using the current
parasite density.

Instead a list of dailyPrImmUCTS elements can be used, describing
successive daily probabilities of treatment (sum must be 1). For
example, with a list of two elements with values 0.8 and 0.2, for
80% of UC cases the decision tree is evaluated immediately, and for
20% of cases evaluation is delayed by one day.

For no delay, use one element with a value of 1.

# <a name="elt-NonMalariaFevers"></a> NonMalariaFevers
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers)
```xml
<NonMalariaFevers>
IN THIS ORDER:
|   <prTreatment ... /> 
|   <effectNegativeTest ... /> 
|   <effectPositiveTest ... /> 
|   <effectNeed ... /> 
|   <effectInformal ... /> 
|   <CFR ... /> 
|   <TreatmentEfficacy ... /> 
</NonMalariaFevers>
```
*  [prTreatment](#elt-prTreatment)
*  [effectNegativeTest](#elt-effectNegativeTest)
*  [effectPositiveTest](#elt-effectPositiveTest)
*  [effectNeed](#elt-effectNeed)
*  [effectInformal](#elt-effectInformal)
*  [CFR](#elt-CFR)
*  [TreatmentEfficacy](#elt-TreatmentEfficacy)

#### Documentation (type)

Description of non-malaria fever health-system modelling (treatment,
outcomes and costing). Incidence is described by the 
model->clinical->NonMalariaFevers element. Non-malaria fevers are only
modelled if the NON_MALARIA_FEVERS option is used.

As further explanation of the parameters below, we first take:
β₀ = logit(P₀) - β₃·P(need),
and then calculate the probability of antibiotic administration, P(AB),
dependent on treatment seeking location.
No seeking: P(AB) = 0
Informal sector: logit(P(AB)) = β₀ + β₄
Health facility: logit(P(AB)) = β₀ + β₁·I(neg) + β₂·I(pos) + β₃·I(need)
(where I(X) is 1 when event X is true and 0 otherwise,
logit(p)=log(p/(1-p)), event "need" is the event that death may occur
without treatment, events "neg" and "pos" are the events that a malaria
parasite diagnositic was used and indicated no parasites and parasites
respectively).

# <a name="elt-prTreatment"></a> P(treatment|no diagnostic)
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [prTreatment](#elt-prTreatment)
```xml
<prTreatment>
    double
</prTreatment>
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability of a non-malaria fever being treated with an antibiotic
given that no malaria diagnostic was used but independent of need.
Symbol: P₀.

# <a name="elt-effectNegativeTest"></a> Effect of a negative test
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectNegativeTest](#elt-effectNegativeTest)
```xml
<effectNegativeTest>
    double
</effectNegativeTest>
```
#### Documentation (element)

The effect of a negative malaria diagnostic on the odds ratio of
receiving antibiotics. Symbol: exp(β₁).

# <a name="elt-effectPositiveTest"></a> Effect of a positive test
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectPositiveTest](#elt-effectPositiveTest)
```xml
<effectPositiveTest>
    double
</effectPositiveTest>
```
#### Documentation (element)

The effect of a positive malaria diagnostic on the odds ratio of
receiving antibiotics. Symbol: exp(β₂).

# <a name="elt-effectNeed"></a> Effect of need
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectNeed](#elt-effectNeed)
```xml
<effectNeed>
    double
</effectNeed>
```
#### Documentation (element)

The effect of needing antibiotic treatment on the odds ratio of
receiving antibiotics. Symbol: exp(β₃).

# <a name="elt-effectInformal"></a> Effect of informal provider
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [effectInformal](#elt-effectInformal)
```xml
<effectInformal>
    double
</effectInformal>
```
#### Documentation (element)

The effect of seeking treatment from an informal provider (i.e.
a provider untrained in NMF diagnosis) on the odds ratio of
receiving antibiotics. Symbol: exp(β₄)

# <a name="elt-CFR"></a> Case fatality rate
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [CFR](#elt-CFR)
```xml
<CFR
  [ interpolation=("none" or "linear") ]
  >
IN THIS ORDER:
| ( <group ... /> )+
</CFR>
```
*  [group](#elt-group-3)

#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Base case fatality rate for non-malaria fevers (probability of
death from a fever requiring antibiotic treatment given that no
antibiotic treatment is received, per age-group).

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
# <a name="elt-group-3"></a> age group
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [CFR](schema-36#elt-CFR-2) → [group](#elt-group-3)
```xml
<group
    value=double
    lowerbound=double
  />
```
#### Documentation (element)

A series of values according to age groups, each specified with
a lower-bound and a value. The first lower-bound specified must be
zero; a final upper-bound of infinity is added to complete the last
age group. At least one age group is required. Normally these are
interpolated by a continuous function (see interpolation attribute).

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
#### Lower bound
```xml
lowerbound=double
```
**Units:** Years
**Min:** 0
**Max:** 100


Lower bound of age group
# <a name="elt-TreatmentEfficacy"></a> Treatment efficacy
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [EventScheduler](schema-36#elt-EventScheduler) → [NonMalariaFevers](#elt-NonMalariaFevers) → [TreatmentEfficacy](#elt-TreatmentEfficacy)
```xml
<TreatmentEfficacy>
    double
</TreatmentEfficacy>
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that treatment would prevent a death (i.e. CFR is
multiplied by one minus this when treatment occurs).

# <a name="elt-drugRegimen"></a> Description of drug regimen
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [drugRegimen](#elt-drugRegimen)
```xml
<drugRegimen
    firstLine=string
    secondLine=string
    inpatient=string
  />
```
#### Documentation (element)

Description of drug regimen.

### Attributes
#### First line drug
```xml
firstLine=string
```
**Units:** Drug code


Code for first line drug
#### Second line drug
```xml
secondLine=string
```
**Units:** Drug code


Code for second line drug
#### Drug use for treating inpatients
```xml
inpatient=string
```
**Units:** Drug code


Code for drug used for treating
inpatients
# <a name="elt-initialACR"></a> Initial cure rate
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR)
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
*  [CQ](#elt-CQ)
*  [SP](#elt-SP)
*  [AQ](#elt-AQ)
*  [SPAQ](#elt-SPAQ)
*  [ACT](#elt-ACT)
*  [QN](#elt-QN)
*  [selfTreatment](#elt-selfTreatment)

#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Initial cure rate

# <a name="elt-CQ"></a> Chloroquine
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [CQ](#elt-CQ)
```xml
<CQ
    value=double
  />
```
#### Documentation (element)
Chloroquine
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-SP"></a> Sulphadoxine-pyrimethamine
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SP](#elt-SP)
```xml
<SP
    value=double
  />
```
#### Documentation (element)

Sulphadoxine-pyrimethamine

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-AQ"></a> Amodiaquine
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [AQ](#elt-AQ)
```xml
<AQ
    value=double
  />
```
#### Documentation (element)
Amodiaquine
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-SPAQ"></a> Sulphadoxine-pyrimethamine/Amodiaquine
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [SPAQ](#elt-SPAQ)
```xml
<SPAQ
    value=double
  />
```
#### Documentation (element)

Sulphadoxine-pyrimethamine/Amodiaquine

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-ACT"></a> Artemisinine based combination therapy
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [ACT](#elt-ACT)
```xml
<ACT
    value=double
  />
```
#### Documentation (element)

Artemisinine combination therapy

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-QN"></a> Quinine
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [QN](#elt-QN)
```xml
<QN
    value=double
  />
```
#### Documentation (element)
Quinine
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-selfTreatment"></a> selfTreatment
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [initialACR](#elt-initialACR) → [selfTreatment](#elt-selfTreatment)
```xml
<selfTreatment
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0
**Max:** 1name:P(self-treat)


Probability of self-treatment

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-compliance"></a> Adherence to treatment
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [compliance](#elt-compliance)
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
*  [CQ](#elt-CQ)
*  [SP](#elt-SP)
*  [AQ](#elt-AQ)
*  [SPAQ](#elt-SPAQ)
*  [ACT](#elt-ACT)
*  [QN](#elt-QN)
*  [selfTreatment](#elt-selfTreatment)

#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Adherence to treatment

# <a name="elt-nonCompliersEffective"></a> Effectiveness of treatment in non-adherent patients
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [nonCompliersEffective](#elt-nonCompliersEffective)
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
*  [CQ](#elt-CQ)
*  [SP](#elt-SP)
*  [AQ](#elt-AQ)
*  [SPAQ](#elt-SPAQ)
*  [ACT](#elt-ACT)
*  [QN](#elt-QN)
*  [selfTreatment](#elt-selfTreatment)

#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Effectiveness of treatment for non-compliant patients

# <a name="elt-treatmentActions"></a> treatmentActions
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions)
```xml
<treatmentActions>
IN ANY ORDER:
| [ <CQ ... /> ]
| [ <SP ... /> ]
| [ <AQ ... /> ]
| [ <SPAQ ... /> ]
| [ <ACT ... /> ]
| [ <QN ... /> ]
</treatmentActions>
```
*  [CQ](#elt-CQ-2)
*  [SP](#elt-SP-2)
*  [AQ](#elt-AQ-2)
*  [SPAQ](#elt-SPAQ-2)
*  [ACT](#elt-ACT-2)
*  [QN](#elt-QN-2)

# <a name="elt-CQ-2"></a> CQ
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [CQ](#elt-CQ-2)
```xml
<CQ
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</CQ>
```
*  [deploy](#elt-deploy-3)
*  [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.

#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.

### Attributes
#### Name
```xml
name=string
```

Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).
# <a name="elt-deploy-3"></a> deploy
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [CQ](#elt-CQ-2) → [deploy](#elt-deploy-3)
```xml
<deploy
  [ maxAge=double ]
  [ minAge=double ] DEFAULT VALUE 0
  [ p=double ] DEFAULT VALUE 1
  >
IN THIS ORDER:
| ( <component ... /> )+
</deploy>
```
*  [component](#elt-component)

### Attributes
#### Maximum age of eligible humans
```xml
maxAge=double
```
**Units:** Years
**Min:** 0


Maximum age of eligible humans (defaults to no limit).
Input is rounded to the nearest time step.
#### Minimum age of eligible humans
```xml
minAge=double
```
**Units:** Years
**Min:** 0

**Default value:** 0

Minimum age of eligible humans (defaults to 0).
Input is rounded to the nearest time step.
#### Probability of delivery to eligible humans
```xml
p=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1

**Default value:** 1

Probability of this list of components being deployed, given
that other constraints are met.
# <a name="elt-component"></a> component
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [CQ](#elt-CQ-2) → [deploy](#elt-deploy-3) → [component](#elt-component)
```xml
<component
    id=string
  />
```
#### Documentation (type)

The list of components deployed to eligible humans.

### Attributes
#### Identifier
```xml
id=string
```

The identifier (short name) of a component.
# <a name="elt-clearInfections"></a> Prophylactic treatment
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [DecisionTree5Day](schema-36#elt-DecisionTree5Day) → [treatmentSevere](#elt-treatmentSevere) → [clearInfections](#elt-clearInfections)
```xml
<clearInfections
    timesteps=string
    stage=("liver" or "blood" or "both")
  />
```
#### Documentation (element)

This clears infections according to several options: it can clear
all blood stage infections, all liver stage infections or both, and
it can act on multiple timesteps. To have a probability of no
action add another treatment option (which does nothing) and set
the probabilities of selection appropriately.

This allows immediate (legacy) or delayed action, a prophylactic
period, and selection of which stages are targeted. It is a simple
model but appropriate enough for use with the five day timestep
when assuming no resistance and that drug
failure is mainly caused by bad drugs or compliance.

The old treatment action for the five-day timestep model is
essentially this, with immediateAction (timesteps=-1) and
stage=both, except for the IPT model's SP action, which was more
like with timesteps>1 and stage=blood.

### Attributes
#### Length of effect
```xml
timesteps=string
```
**Units:** User defined (defaults to steps)


The number of timesteps during which this action remains
in effect (e.g. 2 means clear infections during the next
two timestep updates). Full clearance of the targeted stages
occurs during this time.
A special value of -1 means act immediately (retrospectively);
this the old behaviour. A value of 1 means act on the next
timestep only.
Both of these can be thought of as a model for short-acting
effective drug treatment; the main differences are that the
latter means parasite densities will remain high from the point
of view of surveys and diagnostics (i.e. mass screen and treat)
used before the next timestep and that the latter will also
remove infections starting the next timestep. Arguably the
latter is a better model, but the differences are perhaps
small, excepting where immediate treatment of fevers (i.e.
through the health system) can hide high parasite densities
from reporting and mass-screen-and-treat diagnostics. For
use by interventions, the latter model has nicer behaviour in
that the order of deployment of multiple interventions
deployed at the same time does not matter, and that the former
model retrospectively treats infections which may already have
caused fever, thus may have a lower health impact than it
should.
It is recommended to use the new model (value 1, or greater
than 1 if prophylactic effect is desired) unless wanting to
emulate the old behaviour.
Values of 0 or less than -1 are not allowed.
Can be specified in steps (e.g. 1t, -1t) or days (e.g. 5d).
#### Target stage
```xml
stage=("liver" or "blood" or "both")
```

Controls whether liver-stage or blood-stage infections
are cleared, or both.
Infections are considered liver-stage for one 5-day timestep,
blood-stage but pre-patent for some number of timesteps
(latentp - 1), then start the patent blood stage. If stage is
set to "liver", infections are only cleared during their first
timestep; if stage is set to "blood", infections are cleared
during pre-patent and patent blood stages; if stage is set to
"both" all infections are cleared.
The old behaviour (oddly considering the drugs it is meant to
emulate) is to clear both stages, except for the IPT model of
SP action, which cleared only patent blood-stage infections.
# <a name="elt-SP-2"></a> SP
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [SP](#elt-SP-2)
```xml
<SP
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</SP>
```
*  [deploy](#elt-deploy-3)
*  [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.

#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.

### Attributes
#### Name
```xml
name=string
```

Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).
# <a name="elt-AQ-2"></a> AQ
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [AQ](#elt-AQ-2)
```xml
<AQ
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</AQ>
```
*  [deploy](#elt-deploy-3)
*  [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.

#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.

### Attributes
#### Name
```xml
name=string
```

Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).
# <a name="elt-SPAQ-2"></a> SPAQ
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [SPAQ](#elt-SPAQ-2)
```xml
<SPAQ
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</SPAQ>
```
*  [deploy](#elt-deploy-3)
*  [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.

#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.

### Attributes
#### Name
```xml
name=string
```

Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).
# <a name="elt-ACT-2"></a> ACT
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [ACT](#elt-ACT-2)
```xml
<ACT
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</ACT>
```
*  [deploy](#elt-deploy-3)
*  [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.

#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.

### Attributes
#### Name
```xml
name=string
```

Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).
# <a name="elt-QN-2"></a> QN
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [treatmentActions](#elt-treatmentActions) → [QN](#elt-QN-2)
```xml
<QN
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</QN>
```
*  [deploy](#elt-deploy-3)
*  [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.

#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.

### Attributes
#### Name
```xml
name=string
```

Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).
# <a name="elt-pSeekOfficialCareUncomplicated1"></a> Probability that a patient with uncomplicated disease seeks official care immediately.
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1)
```xml
<pSeekOfficialCareUncomplicated1
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with newly incident
uncomplicated disease seeks official care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSelfTreatUncomplicated"></a> Probability that a patient with uncomplicated disease will self-treat.
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated)
```xml
<pSelfTreatUncomplicated
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with uncomplicated disease without
recent history of disease (i.e. first line) will self-treat.

Note that in second line cases there is no probability of self-treatment.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSeekOfficialCareUncomplicated2"></a> Probability that a recurring patient seeks official care
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2)
```xml
<pSeekOfficialCareUncomplicated2
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with recurrence of
uncomplicated disease seeks official care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSeekOfficialCareSevere"></a> Probability that a patient with severe disease obtains appropriate care
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere)
```xml
<pSeekOfficialCareSevere
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with severe disease
obtains appropriate care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-liverStageDrug"></a> liverStageDrug
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [liverStageDrug](#elt-liverStageDrug)
```xml
<liverStageDrug>
IN ANY ORDER:
|   <pHumanCannotReceive ... /> 
| [ <ignoreCannotReceive ... /> ]
| [ <pUseUncomplicated ... /> ]
|   <effectivenessOnUse ... /> 
</liverStageDrug>
```
*  [pHumanCannotReceive](#elt-pHumanCannotReceive)
*  [ignoreCannotReceive](#elt-ignoreCannotReceive)
*  [pUseUncomplicated](#elt-pUseUncomplicated)
*  [effectivenessOnUse](#elt-effectivenessOnUse)

#### Documentation (type)

Parameters for drug treatment which have an effect on the liver-stage of parasites (Primaquine and potentially Tafenoquine); for use with the Vivax model only.

Note: if this section is not listed, the following default values are
assumed: pHumanCannotReceive=0, pUseUncomplicated=0,
effectivenessOnUse=1.

# <a name="elt-pHumanCannotReceive"></a> Probability that human is incompatible with liver-stage drug treatment
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [liverStageDrug](#elt-liverStageDrug) → [pHumanCannotReceive](#elt-pHumanCannotReceive)
```xml
<pHumanCannotReceive
    value=double
  />
```
#### Documentation (element)
**Units:** Probability
**Min:** 0
**Max:** 1


Chance that a human is determined to be unable to receive liver-stage drug
treatment. Treatment is neither reported or given for such humans.

This is sampled once per human at birth.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-ignoreCannotReceive"></a> Ignore liver-stage drug treatment incompatibility
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [liverStageDrug](#elt-liverStageDrug) → [ignoreCannotReceive](#elt-ignoreCannotReceive)
```xml
<ignoreCannotReceive
    value=boolean
  />
```
#### Documentation (element)

If true, ignore pHumanCannotReceive and consider all humans eligible
for treatment; if false (or not specified), do not treat those demed
incompatible with liver-stage drug treatment.

The point of this is that pHumanCannotReceive cannot be altered by
changeHS interventions, but this property can be.

### Attributes
#### Input parameter value
```xml
value=boolean
```

A boolean value.
# <a name="elt-pUseUncomplicated"></a> Prob use in UC case
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [liverStageDrug](#elt-liverStageDrug) → [pUseUncomplicated](#elt-pUseUncomplicated)
```xml
<pUseUncomplicated
    value=double
  />
```
#### Documentation (element)
**Units:** Probability
**Min:** 0
**Max:** 1


This feature is deprecated; it is suggested to use the "simple
treatment" feature configured to clear liver-stage parasites,
leaving this option unset or zero.

Chance of liver-stage drug treatment being used for routine treatment of an
uncomplicated case.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-effectivenessOnUse"></a> Effectiveness
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [ImmediateOutcomes](schema-36#elt-ImmediateOutcomes) → [liverStageDrug](#elt-liverStageDrug) → [effectivenessOnUse](#elt-effectivenessOnUse)
```xml
<effectivenessOnUse
    value=double
  />
```
#### Documentation (element)
**Units:** Probability
**Min:** 0
**Max:** 1


Chance that liver-stage drug treatment is effective.

On application, a random variable is sampled against this probability.
If false, the treatment does nothing; if true, the treatment clears all
liver stage parasites. Where effectiveness is longer than a single
time step (prophylactic effect), this sample still only happens once
(thus either no effect or all liver stages cleared over multiple steps).

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSeekOfficialCareUncomplicated1-2"></a> Probability that a patient with uncomplicated disease seeks official care immediately.
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [DecisionTree5Day](schema-36#elt-DecisionTree5Day) → [pSeekOfficialCareUncomplicated1](#elt-pSeekOfficialCareUncomplicated1-2)
```xml
<pSeekOfficialCareUncomplicated1
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with newly incident
uncomplicated disease seeks official care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSelfTreatUncomplicated-2"></a> Probability that a patient with uncomplicated disease will self-treat.
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [DecisionTree5Day](schema-36#elt-DecisionTree5Day) → [pSelfTreatUncomplicated](#elt-pSelfTreatUncomplicated-2)
```xml
<pSelfTreatUncomplicated
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with uncomplicated disease without
recent history of disease (i.e. first line) will self-treat.

Note that in second line cases there is no probability of self-treatment.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSeekOfficialCareUncomplicated2-2"></a> Probability that a recurring patient seeks official care
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [DecisionTree5Day](schema-36#elt-DecisionTree5Day) → [pSeekOfficialCareUncomplicated2](#elt-pSeekOfficialCareUncomplicated2-2)
```xml
<pSeekOfficialCareUncomplicated2
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with recurrence of
uncomplicated disease seeks official care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-pSeekOfficialCareSevere-2"></a> Probability that a patient with severe disease obtains appropriate care
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [DecisionTree5Day](schema-36#elt-DecisionTree5Day) → [pSeekOfficialCareSevere](#elt-pSeekOfficialCareSevere-2)
```xml
<pSeekOfficialCareSevere
    value=double
  />
```
#### Documentation (element)
**Units:** Dimensionless
**Min:** 0.0
**Max:** 1.0


Probability that a patient with severe disease
obtains appropriate care

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-liverStageDrug-2"></a> liverStageDrug
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [DecisionTree5Day](schema-36#elt-DecisionTree5Day) → [liverStageDrug](#elt-liverStageDrug-2)
```xml
<liverStageDrug>
IN ANY ORDER:
|   <pHumanCannotReceive ... /> 
| [ <ignoreCannotReceive ... /> ]
| [ <pUseUncomplicated ... /> ]
|   <effectivenessOnUse ... /> 
</liverStageDrug>
```
*  [pHumanCannotReceive](#elt-pHumanCannotReceive)
*  [ignoreCannotReceive](#elt-ignoreCannotReceive)
*  [pUseUncomplicated](#elt-pUseUncomplicated)
*  [effectivenessOnUse](#elt-effectivenessOnUse)

#### Documentation (type)

Parameters for drug treatment which have an effect on the liver-stage of parasites (Primaquine and potentially Tafenoquine); for use with the Vivax model only.

Note: if this section is not listed, the following default values are
assumed: pHumanCannotReceive=0, pUseUncomplicated=0,
effectivenessOnUse=1.

# <a name="elt-treeUCOfficial"></a> treeUCOfficial
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [DecisionTree5Day](schema-36#elt-DecisionTree5Day) → [treeUCOfficial](#elt-treeUCOfficial)
```xml
<treeUCOfficial
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</treeUCOfficial>
```
*  [multiple](schema-36-human#elt-multiple)
*  [caseType](schema-36-human#elt-caseType-2)
*  [diagnostic](schema-36-human#elt-diagnostic)
*  [random](schema-36-human#elt-random)
*  [age](schema-36-human#elt-age)
*  [noTreatment](schema-36-human#elt-noTreatment)
*  [treatFailure](schema-36-human#elt-treatFailure)
*  [treatPKPD](schema-36-human#elt-treatPKPD)
*  [treatSimple](schema-36-human#elt-treatSimple)
*  [deploy](schema-36-human#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-treeUCSelfTreat"></a> treeUCSelfTreat
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [DecisionTree5Day](schema-36#elt-DecisionTree5Day) → [treeUCSelfTreat](#elt-treeUCSelfTreat)
```xml
<treeUCSelfTreat
  [ name=string ]
  >
EXACTLY ONE OF:
|   <multiple ... /> 
|   <caseType ... /> 
|   <diagnostic ... /> 
|   <random ... /> 
|   <age ... /> 
|   <noTreatment ... /> 
|   <treatFailure ... /> 
| ( <treatPKPD ... /> )+
|   <treatSimple ... /> 
| ( <deploy ... /> )+
</treeUCSelfTreat>
```
*  [multiple](schema-36-human#elt-multiple)
*  [caseType](schema-36-human#elt-caseType-2)
*  [diagnostic](schema-36-human#elt-diagnostic)
*  [random](schema-36-human#elt-random)
*  [age](schema-36-human#elt-age)
*  [noTreatment](schema-36-human#elt-noTreatment)
*  [treatFailure](schema-36-human#elt-treatFailure)
*  [treatPKPD](schema-36-human#elt-treatPKPD)
*  [treatSimple](schema-36-human#elt-treatSimple)
*  [deploy](schema-36-human#elt-deploy)

#### Documentation (type)

Describes how "decisions" are made, both probabilistically and
deterministically, and what actions are carried out.

Quantities may also be reported as a side effect of decisions made in
the tree, for example the number of diagnostics used.

### Attributes
#### Name
```xml
name=string
```

An optional piece of documentation attached to this node.
# <a name="elt-cureRateSevere"></a> Cure rate (severe cases)
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [DecisionTree5Day](schema-36#elt-DecisionTree5Day) → [cureRateSevere](#elt-cureRateSevere)
```xml
<cureRateSevere
    value=double
  />
```
#### Documentation (element)
**Min:** 0
**Max:** 1


The probability of clearing parasites given access to
appropriate (hospital) care, for a severe case.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-treatmentSevere"></a> treatmentSevere
→ [scenario](schema-36#elt-scenario) → [healthSystem](schema-36#elt-healthSystem) → [DecisionTree5Day](schema-36#elt-DecisionTree5Day) → [treatmentSevere](#elt-treatmentSevere)
```xml
<treatmentSevere
  [ name=string ]
  >
IN THIS ORDER:
| ( <deploy ... /> )*
</treatmentSevere>
```
*  [deploy](#elt-deploy-3)
*  [clearInfections](#elt-clearInfections)

#### Documentation (type)

Describes the effects of the treatment, assuming this
compliance/adherence/... option is selected. Effects are described
in terms of a list of options, each of which acts independently but
with all effects being activated simultaneously.

#### Documentation (base type)

Lists intervention components which are deployed according to some
external trigger (for example, screening with a negative patency
outcome or health-system treatment).

Components are referenced from one or more sub-lists. Each of these
lists is deployed independently if and only if its age constraints are
met by the human host and a random sample with the given probability of
a positive outcome is positive.

### Attributes
#### Name
```xml
name=string
```

Describes what this compliance option represents (e.g.
"good compliance", "poor compliance with good drugs", ...).
# <a name="elt-changeEIR"></a> Change transmission levels
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [changeEIR](#elt-changeEIR)
```xml
<changeEIR
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</changeEIR>
```
*  [timedDeployment](#elt-timedDeployment-2)

#### Documentation (element)

New description of transmission level for models not
supporting vector control interventions. Use of this overrides
previous transmission levels such that human infectiousness no
longer has any feedback effect on transmission. Supplied EIR
data must last until end of simulation.

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-timedDeployment-2"></a> timedDeployment
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [changeEIR](#elt-changeEIR) → [timedDeployment](#elt-timedDeployment-2)
```xml
<timedDeployment
    eipDuration=int
    time=string
  >
IN THIS ORDER:
| ( <EIRDaily ... /> )+
</timedDeployment>
```
*  [EIRDaily](schema-36#elt-EIRDaily)

#### Documentation (type)

Replacement transmission levels. Disables feedback of
human infectiousness to mosquitoes on further mosquito
to human transmission. Must last until end of simulation.

### Attributes
#### Duration of sporogony
```xml
eipDuration=int
```
**Units:** Days


The duration of sporogony in days
#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this replacement occurs. See doc on
intervention period and on monitoring/startDate for
details of how times work.
Can be specified in steps, days, years, or as a date
(examples: 15t, 75d, 0.2y, 2000-03-16).
# <a name="elt-importedInfections"></a> Imported infections
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections)
```xml
<importedInfections
  [ name=string ]
  >
IN THIS ORDER:
|   <timed ... /> 
</importedInfections>
```
*  [timed](#elt-timed)

#### Documentation (element)

Models importation of P. falciparum infections directly into humans
from an external source. This is infections, not inoculations or
EIR being imported.

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-timed"></a> Rate of importation
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections) → [timed](#elt-timed)
```xml
<timed
  [ period=string ] DEFAULT VALUE 0
  >
IN THIS ORDER:
| ( <rate ... /> )+
</timed>
```
*  [rate](#elt-rate)

#### Documentation (element)

Rate of case importation, as a step function. Each value is
valid until replaced by the next value.

### Attributes
#### Period of repetition
```xml
period=string
```
**Units:** User defined (default: steps)
**Min:** 0

**Default value:** 0

If period is 0 (or effectively infinite), the last specified
value remains indefinitely in effect, otherwise the times of
all values specified must be less than the period, and values
are repeated modulo period (the step at time 'period+2t'
has same value as the step at '2t', etc.).
Can be specified in steps (e.g. 1t) or days (e.g. 365d).
# <a name="elt-rate"></a> rate
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [importedInfections](#elt-importedInfections) → [timed](#elt-timed) → [rate](#elt-rate)
```xml
<rate
    value=double
    time=string
  />
```
#### Documentation (type)
**Units:** Imported cases per thousand people per year

A time-rate pair.
### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
#### Time of start
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this importation rate becomes active.
See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).
# <a name="elt-insertR_0Case"></a> Insert R_0 case
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [insertR_0Case](#elt-insertR_0Case)
```xml
<insertR_0Case
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</insertR_0Case>
```
*  [timedDeployment](#elt-timedDeployment-3)

#### Documentation (element)

Used to simulate R_0. First, infections should be eliminated,
immunity removed, and the population given an effective transmission-
blocking vaccine (not done by this intervention). Then this
intervention may be used to: pick one human, infect him, administer
a fully effective Preerythrocytic vaccine and remove
transmission-blocking vaccine effect on this human. Thus only this
one human will be a source of infections in an unprotected population,
and will not reinfected himself.

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-timedDeployment-3"></a> timedDeployment
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [insertR_0Case](#elt-insertR_0Case) → [timedDeployment](#elt-timedDeployment-3)
```xml
<timedDeployment
    time=string
  />
```
### Attributes
#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this intervention occurs.
See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).
# <a name="elt-uninfectVectors"></a> Uninfect vectors
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [uninfectVectors](#elt-uninfectVectors)
```xml
<uninfectVectors
  [ name=string ]
  >
IN THIS ORDER:
| ( <timedDeployment ... /> )*
</uninfectVectors>
```
*  [timedDeployment](#elt-timedDeployment-4)

#### Documentation (element)
**Units:** List of elements


Removes all infections from mosquitoes -- resulting in zero EIR to
humans, until such time that mosquitoes are re-infected and become
infectious. Only efficacious in dynamic EIR mode (when changeEIR was
not used).

Hypothetical, but potentially useful to simulate a setting starting
from no infections, but with enough mosquitoes to reach a set
equilibrium of exposure.

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention
# <a name="elt-timedDeployment-4"></a> timedDeployment
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [uninfectVectors](#elt-uninfectVectors) → [timedDeployment](#elt-timedDeployment-4)
```xml
<timedDeployment
    time=string
  />
```
### Attributes
#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this intervention occurs.
See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).
# <a name="elt-vectorPop"></a> Vector population intervention
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop)
```xml
<vectorPop>
IN THIS ORDER:
| ( <intervention ... /> )+
</vectorPop>
```
*  [intervention](#elt-intervention)

#### Documentation (element)
**Units:** List of elements

A list of parameterisations of generic vector host-inspecific interventions.
# <a name="elt-intervention"></a> intervention
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention)
```xml
<intervention
    name=string
  >
IN THIS ORDER:
|   <description ... /> 
| [ <timed ... /> ]
</intervention>
```
*  [description](#elt-description)
*  [timed](#elt-timed-2)

#### Documentation (type)
**Units:** List of elements


An intervention which may have various effects on the vector populations as a whole. (Not host specific.)

Multiple instances of this intervention class are allowed (multiple parameterisations, not just deployments).

Each instance may have multiple deployments. In this case the effects of each instance
are independent (effects are combined) but the effects of multiple deployments of a single
instance are not independent (only the latest deployment has any effect).

### Attributes
#### Name of intervention
```xml
name=string
```

Name of intervention (e.g. larviciding, sugar bait).
# <a name="elt-description"></a> description
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description)
```xml
<description>
IN THIS ORDER:
| ( <anopheles ... /> )+
</description>
```
*  [anopheles](#elt-anopheles)

# <a name="elt-anopheles"></a> anopheles
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles)
```xml
<anopheles
    mosquito=string
  >
IN ANY ORDER:
| [ <seekingDeathRateIncrease ... /> ]
| [ <probDeathOvipositing ... /> ]
| [ <emergenceReduction ... /> ]
</anopheles>
```
*  [seekingDeathRateIncrease](#elt-seekingDeathRateIncrease)
*  [probDeathOvipositing](#elt-probDeathOvipositing)
*  [emergenceReduction](#elt-emergenceReduction)

#### Documentation (type)
**Units:** dimensionless
**Min:** 0
**Max:** 1


Descriptions of the effects of vector interventions with per-species effects.

### Attributes
#### Species/subspecies/variant name
```xml
mosquito=string
```

Name of the species/subspecies/variant.
# <a name="elt-seekingDeathRateIncrease"></a> Proportional increase in deaths while host searching
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [seekingDeathRateIncrease](#elt-seekingDeathRateIncrease)
```xml
<seekingDeathRateIncrease
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</seekingDeathRateIncrease>
```
*  [decay](#elt-decay)

#### Documentation (element)
**Units:** dimensionless


Describe an effect on the increase in the death rate while host
seeking (mu_vA) due to this intervention.

Enter the rate increase (i.e. if rate increases to 120% of normal,
give 0.2). New death rate while seeking is old × (1 + increase)
where increase is this factor given. Must have increas ≥ -1.

### Attributes
#### Initial proportion increase
```xml
initial=double
```
**Units:** dimensionless
**Min:** -1
**Max:** inf

# <a name="elt-decay"></a> decay
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [seekingDeathRateIncrease](#elt-seekingDeathRateIncrease) → [decay](#elt-decay)
```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```
#### Documentation (type)

Specification of decay or survival of a parameter.

### Attributes
#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:
constant: 1
step: 1 for t less than L, otherwise 0
linear: 1 - t/L for t less than L, otherwise 0
exponential: exp( - t/L * log(2) )
weibull: exp( -(t/L)^k * log(2) )
hill: 1 / (1 + (t/L)^k)
smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0
#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).
This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.
#### k
```xml
k=double
```
**Units:** none
**Min:** 0

**Default value:** 1.0

Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.
#### μ (mu)
```xml
mu=double
```
**Min:** 0

**Default value:** 0

If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.
The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).
Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.
#### σ (sigma)
```xml
sigma=double
```
**Min:** 0

**Default value:** 0

If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.
The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).
# <a name="elt-probDeathOvipositing"></a> Proportion ovipositing mosquitoes killed
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [probDeathOvipositing](#elt-probDeathOvipositing)
```xml
<probDeathOvipositing
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</probDeathOvipositing>
```
*  [decay](#elt-decay-2)

#### Documentation (element)
**Units:** dimensionless


Describe an effect of increased mortality while ovipositing
due to this intervention. Enter the probability of dying due to
this intervention.

### Attributes
#### Initial probability of killing
```xml
initial=double
```
**Units:** dimensionless
**Min:** 0
**Max:** 1

# <a name="elt-decay-2"></a> decay
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [probDeathOvipositing](#elt-probDeathOvipositing) → [decay](#elt-decay-2)
```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```
#### Documentation (type)

Specification of decay or survival of a parameter.

### Attributes
#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:
constant: 1
step: 1 for t less than L, otherwise 0
linear: 1 - t/L for t less than L, otherwise 0
exponential: exp( - t/L * log(2) )
weibull: exp( -(t/L)^k * log(2) )
hill: 1 / (1 + (t/L)^k)
smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0
#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).
This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.
#### k
```xml
k=double
```
**Units:** none
**Min:** 0

**Default value:** 1.0

Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.
#### μ (mu)
```xml
mu=double
```
**Min:** 0

**Default value:** 0

If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.
The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).
Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.
#### σ (sigma)
```xml
sigma=double
```
**Min:** 0

**Default value:** 0

If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.
The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).
# <a name="elt-emergenceReduction"></a> Proportion of emerging pupa killed
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [emergenceReduction](#elt-emergenceReduction)
```xml
<emergenceReduction
    initial=double
  >
IN THIS ORDER:
|   <decay ... /> 
</emergenceReduction>
```
*  [decay](#elt-decay-3)

#### Documentation (element)
**Units:** dimensionless


Describe an effect on emergence of pupa into adults: this value is the
proportion of emerging pupa which are killed by this intervention.

This can be used as a crude way of modelling larviciding. It ca
also be used to increase emergence by giving a negative value.
The emergence rate is "old rate" × (1 - factor) where factor is the
value given here; thus, for example, using -1 will double emergence.

### Attributes
#### Initial proportion reduction
```xml
initial=double
```
**Units:** dimensionless
**Min:** -inf
**Max:** 1

# <a name="elt-decay-3"></a> decay
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [description](#elt-description) → [anopheles](#elt-anopheles) → [emergenceReduction](#elt-emergenceReduction) → [decay](#elt-decay-3)
```xml
<decay
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```
#### Documentation (type)

Specification of decay or survival of a parameter.

### Attributes
#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:
constant: 1
step: 1 for t less than L, otherwise 0
linear: 1 - t/L for t less than L, otherwise 0
exponential: exp( - t/L * log(2) )
weibull: exp( -(t/L)^k * log(2) )
hill: 1 / (1 + (t/L)^k)
smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0
#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).
This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.
#### k
```xml
k=double
```
**Units:** none
**Min:** 0

**Default value:** 1.0

Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.
#### μ (mu)
```xml
mu=double
```
**Min:** 0

**Default value:** 0

If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.
The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).
Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.
#### σ (sigma)
```xml
sigma=double
```
**Min:** 0

**Default value:** 0

If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.
The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).
# <a name="elt-timed-2"></a> Vector population intervention deployment
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [timed](#elt-timed-2)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )+
</timed>
```
*  [deploy](#elt-deploy-4)

#### Documentation (element)

List of timed vector population intervention deployment

# <a name="elt-deploy-4"></a> deploy
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorPop](#elt-vectorPop) → [intervention](#elt-intervention) → [timed](#elt-timed-2) → [deploy](#elt-deploy-4)
```xml
<deploy
    time=string
  />
```
### Attributes
#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this deployment occurs.
See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).
# <a name="elt-vectorTrap"></a> Baited trap
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap)
```xml
<vectorTrap>
IN THIS ORDER:
| ( <intervention ... /> )+
</vectorTrap>
```
*  [intervention](#elt-intervention-2)

#### Documentation (element)

Traps attract and kill mosquitoes. They are modelled as a
non-human-host where the probability of mosquitoes surviving
feeding is zero (since otherwise the simulator would assume
surviving mosquitoes have had a blood meal), and where this
"host" is initially not present.

Model: each type of trap has has an initial availability
relative to a human and a decay in availability. Each
deployment has a fixed maximum lifespan, after which the
traps from that deployment are removed (it is up to the
user whether this is after availability is effectively zero
or sooner, either coinciding with a redeployment or
causing a reduction in overall effectiveness of traps).

# <a name="elt-intervention-2"></a> intervention
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2)
```xml
<intervention
  [ name=string ]
  >
IN THIS ORDER:
| ( <description ... /> )+
| [ <timed ... /> ]
</intervention>
```
*  [description](#elt-description-2)
*  [timed](#elt-timed-3)

#### Documentation (type)

Parameters and deployment of one type of trap. In case multiple types
of trap are needed simultaneously, multiple elements can be used. Note
that different types of trap do not interact except that all will
attract mosquitoes.

### Attributes
#### Descriptive name for type of trap
```xml
name=string
```

Optional name for this type of trap
# <a name="elt-description-2"></a> Description
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2) → [description](#elt-description-2)
```xml
<description
    mosquito=string
  >
IN THIS ORDER:
|   <relativeAvailability ... /> 
|   <decayOfAvailability ... /> 
</description>
```
*  [relativeAvailability](#elt-relativeAvailability)
*  [decayOfAvailability](#elt-decayOfAvailability)

#### Documentation (element)

Parameters associated with a vector trap intervention, per
mosquito species.

### Attributes
#### Species/subspecies/variant name
```xml
mosquito=string
```

Name of the species/subspecies/variant.
# <a name="elt-relativeAvailability"></a> Initial relative availability
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2) → [description](#elt-description-2) → [relativeAvailability](#elt-relativeAvailability)
```xml
<relativeAvailability
    value=double
  />
```
#### Documentation (element)
**Units:** Proportion
**Min:** 0
**Max:** inf


Describes the availiability of a trap to a
host-seeking mosquito relative to an average
unprotected adult.

I.e. if this parameter is 2, then each trap will on
average attract twice as many mosquitoes as
unprotected adults.

This is the initial availability; it may decay
towards zero depending on the configured
decay function.

### Attributes
#### Input parameter value
```xml
value=double
```

A double-precision floating-point value.
# <a name="elt-decayOfAvailability"></a> Decay of availability
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2) → [description](#elt-description-2) → [decayOfAvailability](#elt-decayOfAvailability)
```xml
<decayOfAvailability
    function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
  [ L=string ]
  [ k=double ] DEFAULT VALUE 1.0
  [ mu=double ] DEFAULT VALUE 0
  [ sigma=double ] DEFAULT VALUE 0
  />
```
#### Documentation (element)

Describes how availability decays to zero.

If decay heterogeneity/variance is used, there will be a
sample once-per-deployment (i.e. all traps of the same
deployment will be affected the same way). There is no
support for variances between traps (except in this crude
way, between deployments).

#### Documentation (type)

Specification of decay or survival of a parameter.

### Attributes
#### function
```xml
function=("constant" or "step" or "linear" or "exponential" or "weibull" or "hill" or "smooth-compact")
```
**Units:** None
**Min:** 0
**Max:** 1


Determines which decay function to use. Available decay functions,
for age t in years:
constant: 1
step: 1 for t less than L, otherwise 0
linear: 1 - t/L for t less than L, otherwise 0
exponential: exp( - t/L * log(2) )
weibull: exp( -(t/L)^k * log(2) )
hill: 1 / (1 + (t/L)^k)
smooth-compact: exp( k - k / (1 - (t/L)^2) ) for t less than L, otherwise 0
#### L
```xml
L=string
```
**Units:** User-defined (defaults to years)
**Min:** 0


(Time) scale parameter of distribution: this is either the age of
complete decay (smooth-compact, step and linear functions) or the age
at which the parameter has decayed to half its original value
(exponential, weibull and hill). Not used when function="constant"
(i.e. no decay).
This value can be specified in years, days or steps (e.g. 2y, 180d or
100t). When the unit is not specified years are assumed. The value is
used without rounding except when sampling an age of decay, when the
rounding happens as late as possible.
#### k
```xml
k=double
```
**Units:** none
**Min:** 0

**Default value:** 1.0

Shape parameter of distribution. If not specified, default value of
1 is used. Meaning depends on function; not used in some cases.
#### μ (mu)
```xml
mu=double
```
**Min:** 0

**Default value:** 0

If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.
The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).
Note that with m=0, the median of the variable and the median value of
L is unchanged, and thus the time at which the median decay amongst the
population of decaying objects reaches half (assuming exponential,
Weibull or Hill decay) is L. With m=-½σ² (negative half sigma squared)
the mean of the variable will be 1 and mean of the half-life L, but the
time at which mean decay of the population has reached half may not be
L.
#### σ (sigma)
```xml
sigma=double
```
**Min:** 0

**Default value:** 0

If sigma is non-zero, heterogeneity of decay is introduced via a random
variable sampled from the log-normal distribution with mu and sigma as
specified. Both mu and sigma default to zero when not specified.
The decay rate is multiplied by this variable (effectively, the
half-life is divided by it).
# <a name="elt-timed-3"></a> Vector trap intervention deployment
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2) → [timed](#elt-timed-3)
```xml
<timed>
IN THIS ORDER:
| ( <deploy ... /> )*
</timed>
```
*  [deploy](#elt-deploy-5)

#### Documentation (element)

List of timed vector trap intervention deployment

# <a name="elt-deploy-5"></a> deploy
→ [scenario](schema-36#elt-scenario) → [interventions](#elt-interventions) → [vectorTrap](#elt-vectorTrap) → [intervention](#elt-intervention-2) → [timed](#elt-timed-3) → [deploy](#elt-deploy-5)
```xml
<deploy
    time=string
    ratioToHumans=double
    lifespan=string
  />
```
### Attributes
#### Time
```xml
time=string
```
**Units:** User defined (defauls to steps)
**Min:** 0


Time at which this deployment occurs.
See doc on intervention period and on monitoring/startDate for
details of how times work. Can be specified in steps, days,
years, or as a date (examples: 15t, 75d, 0.2y, 2000-03-16).
#### Ratio to humans
```xml
ratioToHumans=double
```
**Min:** 0
**Max:** inf


The number of traps deployed, by this
deployment, per adult human.
E.g. if there are currently 100 traps and 1000
humans, then a ratio of 0.1 will increase the
number of traps to 200.
#### Lifespan
```xml
lifespan=string
```
**Units:** Steps or Days or Years


Life of the trap until replaced or removed, e.g.
"73t" or "1y". After this time period, these traps
will be removed from the simulation.
New deployments do not automatically remove old
traps. Existing traps cannot be refurbished in the
model. It may make sense to make the end-of-life
coincide with a new deployment.
