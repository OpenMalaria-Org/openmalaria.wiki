## Subpopulations ##

### Applications ###

**Cohort studies**: field trials of interventions generally enroll only a defined sub-group of the human population (a cohort) into a study, and consider only data collected on those individuals (even though events in other individuals will affect transmission to the cohort, so equivalent functionality is needed for simulation models.  A special case of such cohort studies are time-to-first event studies, which can be simulated as described [here](Subpopulations#time-to-first-event)  

**Heterogeneity of deployment**: when multiple interventions are deployed at a given coverage level or are renewed at a later date, it is possible that either the same subset of the population or a different, randomly chosen subset receive the intervention.  This can be achieved by defining different sub-populations with different intervention patterns.

**Interventions targetting animals or physical objects**: many interventions targetting humans (such as repellent or insecticide treatment) can be applied to animal mosquito hosts or to physical objects (e.g. synthetic baits). **OpenMalaria** currently supports explicit modeling of only a limited set of interventions applied to non-human hosts but this functionality can be achieved by assigning the required characteristics and interventions to a sub-population of simulated `humans` (while adjusting the characteristics of the rest of the population accordingly). 

To address these issues, **OpenMalaria** (from version 32) supports definition of multiple **sub-populations**.  This section describes the corresponding specification of sub-population [recruitment](SubPopulations#recruitment-of-subpopulations-version-32-on), [expiry](Subpopulations#expiry-of-subpopulation-membership),[restriction of intervention deployment to existing sub-populations])(Subpopulations#restriction-of-intervention-deployment), and links to information on [Monitoring of outputs](Monitoring#monitoring-of-sub-populations-and-cohorts) by sub-population.

### Recruitment of subpopulations (Version 32 on) ###

Sub-populations are declared within the `<human>` element of the XML as part of the specification of [human-targeting intervention](ModelInterventions#human-targeting-interventions).  
 
The [`restrictToSubPop` pseudo-intervention](ModelIntervMisc#recruitment-only) can be used to specify sub-populations without changing any of their other properties. In addition, every human-targeting intervention component defines a sub-population which is identified by the same `id` (identifier) as the intervention component. Corresponding to each of these sub-populations is its complement (i.e. the sub-population of individuals who did not receive the intervention). 

Members are assigned to sub-populations when the associated interventions are [deployed](
ModelInterventions#deployment-programmes). Each human receiving an intervention (or explicitly assigned by deployment of `restrictToSubPop`) within the `human` element automatically becomes a member of the associated sub-population. 

### Expiry of subpopulation membership ###

A human's membership in the sub-population _expires_ when any of the following happens:
  * Attrition of bed-nets: when owners dispose of nets using the [ITN model](ModelIntervVector#insecticide-treated-nets-itns), they also lose membership in the linked sub-population
  * Intervention age: if the time since the last deployment of the associated intervention component exceeds a given number of years, membership expires. This only applies if configured for the intervention component.
  * On first bout/treatment/infection: an intervention component can also be configured to expire membership the first time some event happens to the target human since intervention deployment.

_expiry of sub-population membership_ does not imply _cessation of intervention effect_ (excepting the attrition rule above).

Of the above membership expiry rules, only the attrition rule is active by default. The others require configuration, attached to the `<component .../>` configuration in the XML:

```xml
<component id="xyz">
  <PEV>...</PEV> <!-- or whatever -->
  <subPopRemoval afterYears="1" onFirstBout="true" onFirstTreatment="true" onFirstInfection="true"/>
</component>
```

Following the intervention model parameters (in this case, `PEV`, but the same applies to all intervention models), the `<subPopRemoval>` element can appear with configuration applying to this component `id`. Any of the attributes (`afterYears`, `onFirst...`) can be omitted. If present (and "true" in the case of the latter attributes), the have the following effects:

  * _After x years:_ remove individuals from the sub-population when the time since the last deployment of this cohort to this human exceeds x years.
  * _First bout only:_ remove individuals from the sub-population at the start of the first episode (start of a clinical bout) since they were recruited into the sub-population. This is intended for cohort studies that intend to measure time to first episode, using active case detection.
  * _First treatment only:_ remove individuals from the sub-population when they first seek treatment since they were recruited into the sub-population. This is intended for cohort studies that intend to measure time to first episode, using passive case detection.
  * _First infection only:_ remove individuals from the sub-population at completion of the first survey in which they present with a patent infection since they were recruited into the sub-population. This intended for cohort studies that intend to measure time to first infection, using active case detection.

None of these options prevent re-recruitment in the case that recruitment settings could conceivably recruit the same individual twice.

### Restriction of intervention deployment ###

`restrictToSubPop` can be used to restrict deployment to a sub-population. Example:

```xml
<continuous>
  <restrictToSubPop id="subpop1" complement="false"/>
  <deploy targetAgeYrs="0.833" coverage="0.8"/>
  <deploy targetAgeYrs="0.166" coverage="0.7"/>
  <deploy targetAgeYrs="0.25" coverage="0.7"/>
</continuous>
```

Here, only members of `subpop1` will receive the intervention, with coverage specified relative to the sub-population (i.e. only 80% or 70% of the members of the sub-population in this example). **Negation**: in this case `complement="false"` and deployment is to members of the `subpop1` sub-population (it is the same if `complement` is not specified); if instead `complement="true"` is specified, then deployment is to the complement of `subpop1` (i.e. all humans who are not members).

`cumulativeCoverage` can be used with timed deployment to bring the overall coverage of some intervention up to some target level; normally `coverage` specifies the portion of the target population selected randomly at _each_ deployment, but with this option `coverage` instead specifies a target coverage level. If coverage is already above the target level, nothing is done; if coverage is below, the necessary increase in coverage is calculated and this is used to randomly select unprotected humans. The element has one attribute: `component`, which should be the `id` of a sub-population (respectively an intervenvion component) for which membership is tested.

```xml
<component id="LLIN">
  <ITN>...</ITN>
  <subPopRemoval afterYears="3"/><!-- membership expires 3 years after deployment -->
</component>
<deployment name="LLIN programme">
  <component id="LLIN"/>
  <timed>
    <cumulativeCoverage component="LLIN"/><!-- calculate coverage by membership in the LLIN sub-pop -->
    <deploy time="0" coverage="0.8"/>
    <deploy time="73" coverage="0.8"/>
    <deploy time="146" coverage="0.8"/>
    <deploy time="219" coverage="0.8"/>
  </timed>
</deployment>
```

## Time to first event ##

Prior to Version 32 three options exist to allow measuring _time-to-first-event_:

| firstBoutOnly | Remove individuals from the cohort at the start of their first episode (clinical bout) | Intended for measuring time to first episode with active case detection |
|:--------------|:---------------------------------------------------------------------------------------|:------------------------------------------------------------------------|
| firstTreatmentOnly | Remove individuals from the cohort when they first seek treatment | Intended for measuring time to first episode with passive case detection |
| firstInfectionOnly | Remove individuals from the cohort at completion of the first survey in which they present with a patent infection | Intended for measuring time to first infection, using active case detection |

These are enabled by adding an attribute to the `monitoring` element, for example (here also enabling `cohortOnly`):

```xml
<monitoring name="..." cohortOnly="true" firstBoutOnly="true">
  ...
</monitoring>
```
From Version 33, the same functionality can be achieved via the `onFirstBout`,`onFirstTreatment`, or `onFirstInfection` options of [`subPopRemoval`](SubPopulations#expiry-of-subpopulation-membership).
