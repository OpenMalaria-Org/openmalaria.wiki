## Subpopulations ##

### Motivations ###

**Cohort studies**: field trials of interventions generally enroll only a defined sub-group of the human population (a cohort) into a study, and consider only data collected on those individuals (even though Events in other individuals will affect transmission to the cohort, so equivalent functionality is needed for simulation models.

**Heterogeneity of deployment**: when multiple interventions are deployed at a given coverage level or are renewed at a later date, it is possible that either the same subset of the population or a different, randomly chosen subset receive the intervention.  This can be achieved by defining different sub-populations with different intervention patterns.

**Interventions targetting animals or physical objects**: many interventions targetting humans (such as repellent or insecticide treatment) can be applied to animal mosquito hosts or to physical objects (e.g. synthetic baits). **OpenMalaria** does not currently support explicit modeling of interventions applied to non-human hostsn but this functionality can be achieved by assigning the required characteristics and interventions to a sub-population of simulated `humans` (while adjusting the characteristics of the rest of the population accordingly). 

### Concepts ###

To address these issues, OpenMalaria (from version 32) supports definition of multiple subpopulations, features the following concepts:

  * **sub-population**: sub-populations of humans which has received some intervention recently, as well as the inverse. Sub-populations
  * **cohort**: survey outputs can be divided between cohort sets (and combinations and inverses)

### Sub-populations, recruitment and expiry ###

Sub-populations are declared within the `human` element of the XML in the same way as [human-targeting intervention](ModelInterventions#human-targeting-interventions).  The `<human>` element of the XML
 
Every human-targeting intervention component defines a sub-population which is identified by the same `id` (identifier) as the intervention component.

The members of a sub-population are determined by recruitment and expiry rules; each sub-population initially has no members. _Recruitment_ is tied to intervention deployment: each human receiving this intervention automatically becomes a member of the associated sub-population. A human's membership to the sub-population _expires_ when any of the following happens:
  * Attrition of bed-nets: when owners dispose of nets using the [ITN model](ModelIntervVector#insecticide-treated-nets-itns), they also lose membership in the linked sub-population
  * Intervention age: if the time since the last deployment of the associated intervention component exceeds a given number of years, membership expires. This only applies if configured for the intervention component.
  * On first bout/treatment/infection: an intervention component can also be configured to expire membership the first time some event happens to the target human since intervention deployment.

Note however that _expiry of sub-population membership_ does not imply _cessation of intervention effect_ (excepting the attrition rule above).

#### Configuration of expiry ####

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
### Monitoring of sub-populations and cohorts ###

When a survey measure is specified as specific for a particular sub-population, the `measure` value in the `output.txt` file is incremented by a value of 1000* Getting output from sub-populations independently is now possible.


deployments are sub-population recruitments while cohorts are a derived
concept only used in monitoring. Deployments can be restricted to
sub-populations (and their complements) instead of cohorts and cumulative
deployment mode uses sub-populations.

Getting output from multiple cohorts and/or cohort complements independently is
now possible.

Sub-population removal of membership on age of intervention (time since
deployment), first bout/infection/treatment event and ITN attrition.

Health system memory resets (reporting events which could have a relapse) on
remove-on-first-event sub-population removals (same as before), but not on
recruitment (which did used to happen). 

## Monitoring of cohorts (prior to version 32 ##

By default, survey data comes from the whole simulated population. Prior to Version 32, there was a Monitoring option to restrict human measures of all surveys only to a cohort, by setting `cohortOnly="true"`:

```xml
<monitoring name="..." cohortOnly="true">
  ...
</monitoring>
```

If `cohortOnly` is set to `true`, then the output of most measures are restricted to the cohort (although not quite all; see the [list of measures](XmlMonitoring) for details); if it is set to `false` or omitted, then these measures act on the entire simulated population. It is currently not possible to get outputs for both the cohort and the entire population except by running the simulation twice; this will be addressed in the future.

A cohort must also be selected. To do this, (pseudo-)interventions have been added to select individuals either from a proportion of the population at some time point, and to continuously select some proportion of individuals as they reach a set age. See [cohort-selecting pseudo interventions](ModelIntervMisc#cohort-selection).

Note: as of schema 32, multiple cohorts may be used, but the output format has not been updated to handle per-cohort outputs. In this version, `cohortOnly="true"` is not allowed. Instead, the element "cohorts" can be used in version 32     
```xml
    <cohorts>
      <subPop id="Studycohort" number="1"/>
    </cohorts>
```
TODO: Explain further how this works in Version 32 based on the Schema documentation pasted below:
```xml
      <xs:element minOccurs="0" name="cohorts" type="om:Cohorts">
        <xs:annotation>
          <xs:documentation>
            Allows the configuration of multiple cohorts (output segregated
            according to membership within specific sub-populations).
            
            If this element is omitted, monitoring surveys cover the entire
            simulated human population.
            
            It does not affect the &quot;continuous&quot; outputs (these never take
            cohorts into account).
          </xs:documentation>
          <xs:appinfo>name:Cohorts;</xs:appinfo>
        </xs:annotation>
      </xs:element>
```

and

```xml
  <xs:complexType name="Cohorts">
    <xs:sequence>
      <xs:element maxOccurs="unbounded" name="subPop" type="om:CohortSubPop">
        <xs:annotation>
          <xs:documentation>
            Consider a certain sup-population a cohort, and segregate outputs
            according to membership. Where multiple sub-populations are listed,
            segregate output according to all combinations of membership: e.g.
            if sub-populations A and B are listed, there will be outputs for
            &quot;member of A and B&quot;, &quot;member of A but not B&quot;, &quot;B but not A&quot; and
            &quot;not a member of A or B&quot;. Listing n sub-populations implies 2^n
            sets of outputs (each is further segregated by age groups, survey
            times and enabled output measures, which could lead to excessive
            program memory usage and output file size).
            
            To identify outputs, each sub-population has a power of two number
            as identifier (see &quot;number&quot; attribute). Each of the 2^n output sets
            is identified by a number: the output set is the output from humans
            who are members in some set of sub-populations (S1, S2, ...) and
            not members in some others (T1, T2, ...); the number identifying
            the set is the sum of the numbers identifying the sets S1, S2, etc.
            
            In the output file, the output set is identified by multiplying
            this number by 1000 then adding it to the age group column.
          </xs:documentation>
          <xs:appinfo>name:Sub-population;</xs:appinfo>
        </xs:annotation>
      </xs:element>
    </xs:sequence>
  </xs:complexType>
  <xs:complexType name="CohortSubPop">
    <xs:attribute name="id" type="xs:string" use="required">
      <xs:annotation>
        <xs:documentation>
          Textual identifier for the sub-population (i.e. for an intervention
          component, since sub-populations are defined as the hosts an
          intervention component is deployed to).
        </xs:documentation>
        <xs:appinfo>name:Sub-population identifier;</xs:appinfo>
      </xs:annotation>
    </xs:attribute>
    <xs:attribute name="number" type="xs:integer" use="required">
      <xs:annotation>
        <xs:documentation>
          Number identifying a sub-population; used to define identifiers of
          output sets. This number must be a power of 2 (i.e. 1, 2, 4, 8, ...).
          See documentation of subPop element.
        </xs:documentation>
        <xs:appinfo>name:Sub-population number;units:dimensionless;min:1;max:2097152;</xs:appinfo>
      </xs:annotation>
    </xs:attribute>
  </xs:complexType>
```


#### Time to first event ####

Three options exist to allow measuring _time-to-first-event_:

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




