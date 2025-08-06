**From version 47 onward.**

Infections now have an _origin_ type which can be either _imported_, _introduced_ or _indigenous_.

## Monitoring

The code has been updated to track introduced and indigenous infections separately in the Host, WithinHost and InfectionIncidence model. 

The VectorModel has also been updated to track the population of mosquitoes infected from an imported infection and mosquitoes infected from an introduced or indigenous infection separately.

The new equations are detailed in the attached document:[OpenMalariaElimination.pdf](https://github.com/SwissTPH/openmalaria/files/15126901/OpenMalariaElimination.pdf)

Currently, the following monitoring measures can be used to track **Imported**, **Introduced** and **Indigenous** infections or cases:
- nInfect
- nPatent
- nUncomp
- totalInfs
- totalPatentInf
- nNewInfections
- SimulatedEIR (only Introduced and Indigenous)

It is done by adding the corresponding suffix to the named measure: `_Imported`, `_Introduced` or `_Indigenous`.

Note that the corresponding output numbers in the outfile file are defined as follows: Imported: +1000, Introduced: +2000 and Indigenous: +3000. This is NOT in the age-group column, but in the column reserved for the measure id.
   
For example **nPatent** (output measure number 3) can now be tracked as four separate values:
- nPatent: 3
- nPatent_Imported: 1003
- nPatent_Introduced: 2003
- nPatent_Indigenous: 3003

Tracking is done by adding the corresponding monitoring options:

```xml
            <option name="nHost"/>          <!-- id 0 -->
            <option name="nInfect"/>        <!-- id 1 -->
            <option name="nInfect_Imported"/>        <!-- id 1001 -->
            <option name="nInfect_Introduced"/>        <!-- id 2001 -->
            <option name="nInfect_Indigenous"/>        <!-- id 3001 -->
            <option name="nPatent"/>        <!-- id 3 -->
            <option name="nPatent_Imported"/>        <!-- id 1003 -->
            <option name="nPatent_Introduced"/>        <!-- id 2003 -->
            <option name="nPatent_Indigenous"/>        <!-- id 3003 -->
            <option name="totalInfs"/>      <!-- id 6 -->
            <option name="totalInfs_Imported"/>      <!-- id 1006 -->
            <option name="totalInfs_Introduced"/>      <!-- id 2006 -->
            <option name="totalInfs_Indigenous"/>      <!-- id 3006 -->
            <option name="totalPatentInf"/> <!-- id 8 -->
            <option name="totalPatentInf_Imported"/> <!-- id 1008 -->
            <option name="totalPatentInf_Introduced"/> <!-- id 2008 -->
            <option name="totalPatentInf_Indigenous"/> <!-- id 3008 -->
            <option name="totalPatentInf"/> <!-- id 8 -->
            <option name="nUncomp"/>        <!-- id 14 -->
            <option name="nUncomp_Imported"/>        <!-- id 1014 -->
            <option name="nUncomp_Introduced"/>        <!-- id 2014 -->
            <option name="nUncomp_Indigenous"/>        <!-- id 3014 -->
            <option name="nNewInfections_Imported"/>        <!-- id 1043 -->
            <option name="nNewInfections_Introduced"/>        <!-- id 2043 -->
            <option name="nNewInfections_Indigenous"/>        <!-- id 3043 -->
```

Hosts can multiple infections of different origin at the same time. The following rule is used to classify a host with multiple infections (relevant for nPatent and nUncomp): if a human has an indigenous infection, the human is classified as an indigenous case. If a human does have an indigenous infection but has an introduced infection, the human is classified as an introduced case. If a human only has imported infections, the human is classified as an imported case.

Note that imported and introduced cases only exist when imported infections are enabled. This is done via the `<importedInfections>` intervention, for example:

```xml
<importedInfections name="5 infections per individuals per year">
<timed>
  <rate time="0" value="1000"/> <!-- infections per 1000 individuals per year -->
</timed>
</importedInfections>
```

Example:

![Prevalence](https://github.com/SwissTPH/openmalaria/assets/2157755/89649f30-cbf5-4a98-83da-1765136e8d0a)
![Clinical Incidence](https://github.com/SwissTPH/openmalaria/assets/2157755/d9d4065f-eda4-4faa-bace-a1a23c887c6e)
The simulation in this example lasts 20 years, with a constant importation rate of 1 infection per person per year and a GVI intervention is deployed after 5 years.

**Note that these changes have no impact and predictions will be identical to previous versions as long as there is no imported infection. If imported infections are in place then the model will output slightly different results because of an additional rng call in the code.** 

The expected results of three tests (which use imported infections) had to be updated because of this.

## Interventions

`<infectionOrigin>` has been to the DecisionTree, with support for `<imported>`, `<introduced>` and `<indigenous>` sub-branches. Different treatments or interventions can be deployed depending on if the host classifies as _imported_, _introduced_ or _indigenous_ based on the _origin_ of its current infection(s). 

Example of DecisionTree used in an intervention with a diagnostic (here, using only a 'treatSimple' treatment):
```xml
<component id="MSAT">
  <decisionTree>
    <diagnostic diagnostic="deterministic">
      <positive>
        <infectionOrigin>
            <imported>
                 <treatSimple durationLiver="0" durationBlood="1t"/>
            </imported>
            <introduced>
                 <treatSimple durationLiver="0" durationBlood="1t"/>
            </introduced>
            <indigenous>
                 <treatSimple durationLiver="0" durationBlood="1t"/>
            </indigenous>
        </infectionOrigin>
      </positive>
      <negative>
        <noTreatment/>
      </negative>
    </diagnostic>
  </decisionTree>
</component>
```