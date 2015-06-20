# Preventive Interventions #

**OpenMalaria** aims to contain functionality for simulating a comprehensive set of existing and hypothetical  interventions against malaria.  Interventions may be either preventive or curative (though curative interventions also have a preventive effect by reducing onward transmission).

This page describes how to implement simulations of preventive interventons. Curative interventions (case Management) are described separately.

Preventive interventions include:
  * Interventions targeting malaria in humans (mass drug deployment (MDA/MSAT), vaccines (PEV/BSV/TBV))
  * Vector control interventions (ITN/LLIN), indoor spraying (IRS), larviciding, zoo-prophylaxis, odour-baited traps (OBTs) etc.

All These interventions are simulated by including sub-elements in the `<interventions/>' element of the XML.
Up to and including version 32, **OpenMalaria** each intervention was separately specified within the `<interventions/>` element of the XML. From version 33, all these different interventions applied to humans (and also other assignments to simulated humans, e.g. sub-populations) are specified within the `<human/>` sub-element of the `<interventions/>` element.  

From Version 33 onwards, the primary distinction in the description of interventions is between those that are allocated to individual humans
  * [those allocated to individual humans](ModelInterventions#human-allocated-interventions),
  * [those that act at the human population level with effects specific to the vector type](ModelInterventions#host-independent-vector-interventions),
  * [the rest](ModelInterventions#other-interventions).
These are specified as follows.


  * [special/pseudo interventions](ModelIntervMisc): recruitment only, clear immunity

The following table lists interventions which have been implemented in OpenMalaria, and which deployment methods are available:

| Intervention | XML element | applicable | timed deployment | age-based deployment |
|:-------------|:-------------|:-----------|:-----------------|:---------------------|
| Case Management | [healthSystem](ScenarioHealthSystem) | all versions | yes | no |
|  | [decisionTree](ModelInterventions#decisiontree) | from version 33 | yes | yes |
| Change case management | [changeHS](ScenarioHealthSystem#change-heath-system) | all versions | yes | no |
| Vaccination | [vaccine](ModelInterventions#vaccines) | all versions | yes | yes ([see notes](ModelIntervHuman#doses-and-schedules)) |
| Intermittent Preventive Treatment | [IPT](ModelInterventions#intermittent-preventive-treatment-ipt) | up to version 31 | yes | yes |
| Mass drug administration | [MDA](ModelInterventions#mass-drug-administration) | up to version 32 | yes | from version 32 |
| Mass drug administration | [MDA1D](ModelInterventions#mda1d) | up to version 32, 1 day time step only | yes | yes |
| Population Treatment | [treatSimple](ModelInterventions#treatsimple) | from version 33 | yes | yes |
| Population Treatment | [treatPKPD](ModelInterventions#treatpkpd) | from version 33 | yes | yes |
| Population Screening | [screen](ModelInterventions#screen) | from version 33 | yes | yes |
 


```xml
<interventions name="example of intervention descriptions">
  <human>
    ...
  </human>
  <vectorPop>
    ...
  </vectorPop>
  ...
</interventions>
```

The models available are described on these pages (along with interventions not targeting individual humans). 









Multiple parameterisations of a single model (using a different `component` element and `id`) are allowed:

An intervention is a method used to bring about a _change_ in the state of the simulation (e.g. to reduce transmission). Some are designed to simulate a real-world malaria control device (e.g. a bed net) but there are also several with no real-world equivalent (e.g. "uninfect vectors").

The initial case-management system functions during the warm-up period of the simulation and therefore does not bring about a _change_ in this sense, however, a change to the health system is considered to be an intervention.

Some models can be used to simulate established strategies (e.g. mass drug administration), while some have effects that do not correspond to any currently known intervention (e.g. "uninfect vectors"). Some do not directly affect malaria dynamics, but instead change the status of the simulated hosts in some other way (e.g. sub-population recruitment).

The interventions and assignments are grouped into components, with the detailed characteristics of each intervention specified using `<component/>` elements. Packages of interventions can be associated by grouping them into the same `<component/>` elements ). Each `<component/>` element is assigned a specific `<deployment/>` that specifies which simulated individuals receive the intervention package and when it is applied during the intervention phase of the simulation. Mass treatment, test and treat, and intermittent preventive therapy are thus simulated by assembling components comprising distinct treating and screening (if necessary) interventions. 


## Human allocated interventions ##

From schema 32, human-targeting interventions are described in terms of "components" and "deployment programmes". Terminology:

  * A "component" is one of an intervention (e.g. LLIN), a component of an intervention (e.g. the blood-stage effect of a vaccine), or a psuedo-intervention (e.g. recruitment); it encompasses an effect of the intervention, the decay of the intervention (component), and meta-data such as the sub-population name and coverage status
  * A "deployment programme" describes how one or more components are deployed; these components are deployed simultaneously within the campaign; it is however possible for a separate programme to deploy any of the same components independently

These are described in the XML like this, where all `component` elements must come before `deployment` elements:

```xml
<human>
  <component id="effect1">...</component>
  <component id="effect2">...</component>
  <component id="effect3">...</component>
  ...
  <deployment name="some deployment programme">
    <!-- deploy these components: -->
    <component id="effect1"/>
    <component id="effect3"/>
    <!-- via these deployment lists: -->
    <continuous>...</continuous>
    <timed>...</timed>
  </deployment>
  ...
</human>
```

### Parameterisation of components ###

Each `component` element contains necessary parameters (since other components may use the same intervention model, e.g. GVI, but with different parameters). It also contains an `id` attribute (a textual identifier), and may contain a `name` (for documentation purposes).

```xml
<component id="imm-suppress" name="Model complete loss of immunity">
  <clearImmunity/>
</component>
```

### Deployment programmes ###

`deployment` elements describe the deployment of a set of intervention components. Deployment happens by selecting a set of humans on age criteria or at a certain time, then deploying components to all selected humans. The elements look something like:

```xml
<deployment name="example intervention">
  <component id="effect1"/>
  <component id="effect3"/>
  <continuous>...</continuous>
  <timed>...</timed>
</deployment>
```

where:

  * `component` elements list the components which are deployed when a deployment happens; the `id` references a component described above
  * `continuous` elements control the selection of humans for deployment by potentially recruiting humans who reach a certain exact age
  * `timed` elements control the selection of humans for deployment by potentially recruiting humans at a certain time during the simulation
  * `component` elements must come before `continuous` elements which must come before `timed` elements

Deployment times and coverage details are described by the `continuous` and `timed` elements. Multiple `continuous` and `timed` elements may be used (useful if not all deployments should use the same sub-population or cumulative coverage rules), but all `continuous` elements must come first. These elements take the following form:

```xml
<continuous>
  <restrictToSubPop id="subpop1"/> <!-- optional -->
  <deploy targetAgeYrs="0.833" coverage="0.8"/>
  <deploy targetAgeYrs="0.166" coverage="0.7"/>
  <deploy targetAgeYrs="0.25" coverage="0.7"/>
</continuous>
<timed>
  <restrictToSubPop id="subpop2"/> <!-- optional -->
  <cumulativeCoverage .../> <!-- optional -->
  <deploy time="0" coverage="0.6"/>
  <deploy time="73" coverage="0.6"/>
</timed>
```

**Timed** (mass-deployment) campaigns: at each time given (units: time steps from start of intervention period), humans are selected from the target population with probability `coverage`. Age-based **continuous** deployment: from the start of the intervention period, humans are selected from the target population at exact age `targetAgeYrs` (years, converted to timesteps, rounding down (i.e. 0.5 years becomes 36 timesteps)) with probability `coverage`. Selected humans are then deployed all effects listed (with one exception: [vaccine schedules may block deployment of vaccines](ModelIntervHuman#doses-and-schedules), though not of other effects deployed by the intervention). Note that at each time step timed deployments happen before continuous deployments, and that it is technically possible for a single human to be selected and receive deployments two or more times in a single timestep.

The target population is normally the entire simulated population, but attributes of the `deploy` elements and the `restrictToSubPop` element (see below) can change this. Attributes allowed in `deploy` elements:

| attribute | unit (type) | description | applicability |
|:----------|:------------|:------------|:--------------|
| `begin` | timestep (integer) | Time from the beginning of the intervention period at which deployment starts | continuous |
| `end` |  timestep (integer) | Time from the beginning of the intervention period at which deployment stops, plus 1 (previous timestep is the last on which deployment occurs) | continuous |
| minAge | years (floating-point) | Minimum age (inclusive) at which humans are considered eligible in years | timed |
| maxAge | years (floating-point) | Maximum age (exclusive) at which humans are considered eligible in years | timed |
| vaccMinPrevDoses | doses (integer) | See [vaccine schedules](ModelIntervHuman#doses-and-schedules); only affects vaccines | both |
| vaccMaxCumDoses | doses (integer) | See [vaccine schedules](ModelIntervHuman#doses-and-schedules); only affects vaccines | both |

`restrictToSubPop` and `cumulativeDeployment`: see below. Note that both apply to all `deploy` times/ages within the `continuous`/`timed` list they appear, but that multiple `continuous` and `timed` lists may be used.
#### Order of deployments ####

In most cases where multiple interventions are deployed at the same time, the exact order in which they are deployed does not matter, but in some cases it does, e.g. where intervention deployment is restricted to members of a sub-population who are recruited on the same timestep.

Timed intervention deployments always happen before continuous intervention deployments. Within each of these sets, deployments happen in the order the `<deploy>` elements occur in the XML. Each deployment ("campaign" or ...) may include multiple intervention components (e.g. ITN, vaccine). The [order in which these components are deployed is fixed](https://github.com/SwissTPH/openmalaria/blob/master/model/interventions/Interfaces.hpp), but note that selection happens before any effects are deployed.


## Host-independent vector interventions ##

Certain vector interventions not targeting individual human hosts can be described as `vectorPop` interventions. This element takes one or more `intervention` elements:

```xml
<interventions>
  ...
  <vectorPop>
    <intervention .../>
    <intervention .../>
  </vectorPop>
  ...
</interventions>
```

Each `intervention` element describes effects per species and deployment times, as follows:
```xml
<intervention name="some name">
  <description>
    <anopheles mosquito="mosq id">
      ...
    </anopheles>
    ...
  </description>
  <timed>
    <deploy time="0"/>
    <deploy time="18"/>
    ...
  </timed>
</intervention>
```

Deployment times are given in time steps; unlike human targeting deployments there are no additional details like coverage levels or age-based restrictions to include.

Effects are described per anopheles species; there must be exactly one `anopheles` element for each `anopheles` described in the vector model. The effects may be described at most once per intervention, may be described for some anopheles sub-species but not others, and may be described within more than one intervention. Where not described, the effect is nil.

[Several effects are available: adjust seeking death rate, the probability of death while ovipositing, and emergence reduction.](ModelInterventions#vector-population-interventions) An example of their configuration is below:

```xml
<anopheles mosquito="arabiensis">
  <!-- the following elements are all optional and can appear in any order -->
  <seekingDeathRateIncrease initial="0.2">
    <decay .../>
  </seekingDeathRateIncrease>
  <probDeathOvipositing initial="0.6">
    <decay .../>
  </probDeathOvipositing>
  <emergenceReduction initial="0.1">
    <decay .../>
  </emergenceReduction>
</anopheles>
```

## Vaccines ##

These are [[human-targeting interventions|ModelInterventions#human-targeting-interventions]].

Three vaccine types are simulated. Prior to schema 32, all configured vaccine types are administered simultaneously; from version 32, multiple descriptions for each vaccine type are allowed and each vaccine description may be administered independently. Types of vaccine:

  * Pre-erythrocytic vaccine (vaccineType `PEV`): prevents a proportion of infections from commencing.
  * Blood-stage vaccine (vaccineType `BSV`): acts as a killing factor on blood-stage parasites
  * Transmission-blocking vaccine (vaccineType `TBV`): one minus this scales the probability of transmission to mosquitoes

### Efficacy ###

Vaccine efficacy is calculated as `initialEff * decayFactor`, where `initialEff` is sampled from a Beta distribution, and `decayFactor` is described by the `decay` element and time since last deployment (see `DecayFunction` [[configuration|ModelDecayFunctions#configuration]]).

The Beta distribution takes two parameters: β, set by `efficacyB`, and α, set as "β × μ / (1 - μ)". `μ` is set to one of the given `initialEfficacy` values: the first value the first time this vaccine component is administered, the second the second time, etc. (repeating the last value if necessary). Any number of `initialEfficacy` values can be given.

Note: the mean initial efficacy is μ (`initialEfficacy`), and the variance is "m × (1 - m)^2 / (1 - m + β)" (thus a large β=efficacyB can be used to minimise variance).

### Doses and schedules ###

Use standard [[continuous|ModelInterventions#continuous-descriptions]] and [[mass deployment|ModelInterventions#timed-descriptions]] descriptions.

Prior to schema 32, mass deployments select a different portion of the population each time according to the coverage given, as with any other intervention. Continuous deployments work in the same way, except that after selecting individuals according to the coverage described, any individuals who either missed a previous continuous dose (unless receiving a campaign dose to catch up) or have already received this scheduled dose (through campaign) will not receive their dose. (Thus true coverage may be less than the coverage requested.)

From schema 32, both mass and continuous deployments act, by default, like any other intervention: select the target population randomly according to coverage, then deliver. This behaviour can be changed via options within the <deploy/> element (e.g. to simulate the old behaviour) by specifying `vaccMaxCumDoses` and/or `vaccMinPrevDoses`. These attributes are specified per deployment. After selecting an individual, the vaccine is administered only if the total number of doses will not exceed `vaccMaxCumDoses` and the number of doses prior to this administration is at least `vaccMinPrevDoses`. If not specified, `vaccMinPrevDoses` defaults to 0 and `vaccMaxCumDoses` to a very large number (> 10^9), and thus have no effect. Use of these attributes can cause fewer doses to be deployed than the number implied by the specified coverage.

### Description in XML (from version 32) ###

For each of these vaccine types, any positive number of doses can be simulated.  Vaccine efficacy is assigned to the host depending on how many previous vaccinations they have received and the time since the last of these vaccinations (with efficacy decaying as described in [[ModelDecayFunctions|ModelDecayFunctions]]).

Vaccines need to be configured per-scenario. From schema 32, each vaccine effect is described separately, then deployed within one or more interventions:

```xml
<interventions name="...">
  <human>
    ...
    <component id="my_TBV_effect">
      <TBV>
        <decay L="10.0" function="exponential"/>
        <efficacyB value="10"/>
        <initialEfficacy value="0.512"/>
        <initialEfficacy value="0.64"/>
        <initialEfficacy value="0.8"/>
      </TBV>
    </component>
    <component id="some_PEV">
      <PEV>
        <decay L="10.0" function="exponential" mu="0" sigma="0.2"/>
        <efficacyB value="10"/>
        <initialEfficacy value="0.512"/>
        <initialEfficacy value="0.64"/>
        <initialEfficacy value="0.8"/>
      </PEV>
    </component>
    ...
    <deployment>
      <component id="my_TBV_effect"/>
      <component id="some_PEV"/>
      <continuous>
        <deploy coverage="0.95" targetAgeYrs="0.0833" vaccMaxCumDoses="1" vaccMinPrevDoses="0"/>
        <deploy coverage="0.95" targetAgeYrs="0.17" vaccMaxCumDoses="2" vaccMinPrevDoses="1"/>
        <deploy coverage="0.95" targetAgeYrs="0.25" vaccMaxCumDoses="3" vaccMinPrevDoses="2"/>
      </continuous>
      <timed>
        <deploy coverage="0.95" time="1" vaccMaxCumDoses="3"/>
        <deploy coverage="0.95" time="7" vaccMaxCumDoses="3"/>
        <deploy coverage="0.95" time="13" vaccMaxCumDoses="3"/>
        <deploy coverage="0.95" time="366" vaccMaxCumDoses="3"/>
        <deploy coverage="0.95" time="731" vaccMaxCumDoses="3"/>
        <deploy coverage="0.95" time="1096" vaccMaxCumDoses="3"/>
      </timed>
    </deployment>
    ...
  </human>
</interventions>
```

For schemas (?) up to 31, a `description` element is given for each enabled vaccine type within the `vaccine` element:

```xml
<vaccine>
  <description vaccineType="TBV">
    <decay L="0.5" function="exponential"/>
    <efficacyB value="10"/>
    <initialEfficacy value="0.4"/>
    <initialEfficacy value="0.46"/>
    <initialEfficacy value="0.52"/>
  </description>
  <description vaccineType="BSV">
    <decay L="0.5" function="exponential"/>
    <efficacyB value="10"/>
    <initialEfficacy value="0.4"/>
    <initialEfficacy value="0.46"/>
    <initialEfficacy value="0.52"/>
  </description>
  <description vaccineType="PEV">
    <decay L="0.5" function="exponential"/>
    <efficacyB value="10"/>
    <initialEfficacy value="0.4"/>
    <initialEfficacy value="0.46"/>
    <initialEfficacy value="0.52"/>
  </description>
  <continuous coverage="0.95" targetAgeYrs="0.0833"/>
  <continuous coverage="0.95" targetAgeYrs="0.17"/>
  <continuous coverage="0.99" targetAgeYrs="0.25"/>
  <continuous coverage="0.99" targetAgeYrs="1.25"/>
  <continuous coverage="0.99" targetAgeYrs="2.25"/>
  <continuous coverage="0.99" targetAgeYrs="3.25"/>
  <continuous coverage="0.99" targetAgeYrs="4.25"/>
</vaccine>
```

Note: prior to schema version 25, the vaccine type codes were 1, 2, 3 instead of `PEV, BSV, TBV`.

## Mass Drug Administration ##

There are several ways of simulating Mass Drug Administration in **OpenMalaria**.

From Version 32, MDA and MSAT are simulated as [[human-targeting intervention|ModelInterventions#human-targeting-interventions]], requiring specification mass deployment of drugs, with or without screening; i.e. MDA, MSAT (Mass Screen And Treat), T&T (Test and Treat) via 'component' sub-elements of the human element. 
Each component has a corresponding 'deployment' element. e.g.

```xml
<human>
  <component id="AS MSAT">
         <decisionTree> 
           <diagnostic diagnostic="RDT"> 
           <positive> 
               <treatPKPD schedule="AS" dosage="AS"/> 
            </positive> 
             <negative> 
               <noTreatment/> 
             </negative> 
           </diagnostic> 
         </decisionTree> 
       </component> 
       <deployment> 
         <component id="AS MSAT"/> 
         <timed> 
           <deploy coverage="0.85" time="1484"/> 
           <deploy coverage="0.85" time="1849"/> 
           <!-- enable if extending the time span: 
           <deploy coverage="0.85" time="2214"/> 
           <deploy coverage="0.85" time="2579"/> 
           <deploy coverage="0.85" time="2944"/> 
           <deploy coverage="0.85" time="3309"/> 
           <deploy coverage="0.85" time="3674"/> 
           <deploy coverage="0.85" time="4039"/> --> 
         </timed> 
       </deployment> 
</human>
```
The treatment regimen can be specified via either [treatSimple](ModelIntervHuman#treatsimple) elements or [treatPKPD](ModelIntervHuman#treatPKPD) elements.  The latter requires specification of the PKPD model corresponding to the chosen drug schedule and dosage, which are specified in the [pharmacology](ScenarioPharmacology) elements, and is compatible only with specific within-host models.
The diagnostic used for screening is declared as part of the diagnostics element.

Details of the components applicable starting from schema version 33 are as follows. For rough equivalents in older versions, see lower down.

#### treatSimple ####

`treatSimple` This component uses a simple treatment model to clear infections from humans to whom it is deployed. Example:

```xml
<component id="MDA">
  <treatSimple durationBlood="1t" durationLiver="0"/>
</component>
```

[[Description of duration parameters|ScenarioHealthSystem#treatment-actions]] (note that the syntax is slightly different).

#### treatPKPD ####

This component uses [[PK & PD modeling of treatment|ScenarioHealthSystem#pkpd-models]] (only available on a 1-day time step). Example:
```xml
<component id="MDA">
  <treatPKPD schedule="MQ1" dosage="MQ1"/>
</component>
```

#### screen ####

This component does not directly affect humans, but simulates usage of a diagnostic then deploys one or more other components dependent on the outcome. Example:
```xml
<component id="treat">
  <!-- legacy effect -->
  <treatSimple durationLiver="-1t" durationBlood="-1t"/>
</component>
<component id="MSAT">
  <screen diagnostic="deterministic">
    <positive id="treat"/>
  </screen>
</component>
```
To deploy more than one component, or deploy on negative outcome:
```xml
<screen ...>
  <positive id="componentA"/>
  <positive id="componentB"/>
  <negative id="componentC"/>
  <negative id="componentD"/>
</screen>
```

#### decisionTree ####

This is similar to the MDA1D component described below, but with different syntax and also available on a 5-day time step (so long as PK/PD treatment is not used). Example:
```xml
<component id="MDA">
  <decisionTree>
    <diagnostic diagnostic="RDT">
      <positive>
        <treatPKPD schedule="AL_treat" dosage="AL_dosages"/>
      </positive>
      <negative>
	<noTreatment/>
      </negative>
    </diagnostic>
  </decisionTree>
</component>
```

Note that this example is no more complex than that done with a `screen` component above, but that many more decisions are available. TODO: link to description of trees.

#### Treatment ####

From schema 32, treatment is configurable. This allows the same actions as [[health system treatment|ScenarioHealthSystem#treatment-actions]], but adding stochastic selection from multiple options. A simple example:
```xml
<component id="mda" name="example with screening">
  <MDA>
    <!-- optional diagnostic here (see above) -->
    <effects>
      <option pSelection="1">
        <clearInfections timesteps="1" stage="blood"/>
      </option>
    </effects>
  </MDA>
</component>
```
Stage should be one of:
  * _blood_: clear infections which are at least one 5-day timestep old (this may include pre-patent infections, since the latent period as set by `latentp` is usually 15 days)
  * _liver_: clear infections during their first 5-day timestep
  * _both_: clear all infections
**Note**: it remains to be determined how blood or liver stage clearance applies when the timestep is not 5 days.
The `timesteps` attribute can be:
  * -1: retrospectively clear infections
  * 1: clear infections on the next update (recommended over -1)
  * _n_: clear infections on the next _n_ updates (where _n_ ≥ 1)
Prior to schema 32 this configuration was not available, and treatment acted as if `timesteps="-1" stage="both"` was used.

As the `pSelection` parameter hints, multiple options can be used with different probabilities, e.g. to have a chance of no action. A (silly) example (showing what's possible):
```xml
<component id="mda" name="example with screening">
  <MDA>
    <!-- optional diagnostic here (see above) -->
    <effects>
      <option pSelection="0.2">
        <clearInfections timesteps="1" stage="blood"/>
        <clearInfections timesteps="3" stage="liver"/>
      </option>
      <option pSelection="0.3">
      </option>
      <option pSelection="0.5">
        <clearInfections timesteps="10" stage="both"/>
      </option>
    </effects>
  </MDA>
</component>
```

Since less configuration was available prior to schema 32, the `<MDA>` element would just contain deployment times and optionally a diagnostic:

```xml
<MDA>
  <!-- optionally a diagnostic here -->
  <timed coverage="1" maxAge="999" minAge="0" time="0"/>
  <timed coverage="1" maxAge="999" minAge="0" time="14"/>
  <timed coverage="1" maxAge="999" minAge="0" time="28"/>
</MDA>
```

### MDA1D ###

This is a [[human-targeting intervention|ModelInterventions#human-targeting-interventions]]. It uses 1-day health system code to simulate MDA, thus allowing decision trees and PK/PD deployment. The description here is for version 32, but the intervention was available before this (see note below).

With the 1-day time-step model MDA interventions are more flexible and can, for example, be configured as short-action anti-malarial deployment, deployment of SP-like drugs with a long prophylactic effect and mass screen and treat.

Configuration: an MDADescription element must be included, as, for example, below:
```xml
<component id="mda" name="example of MSAT with a 1-day health system model configuration">
  <MDA1D>
    <decisions>
      <decision depends="result" name="treatment" values="MQ,none">
        result(negative): none
        result(none): none
        result(positive): MQ
      </decision>
      <decision depends="" name="test" values="none,microscopy,RDT">
        RDT
      </decision>
    </decisions>
    <treatments>
      <treatment name="MQ">
        <schedule>
          <medicate drug="MQ" hour="0" mg="1200"/>
        </schedule>
      </treatment>
      <treatment name="none">
        <schedule/>
      </treatment>
    </treatments>
  </MDA1D>
</component>
```

This has the same format as part of the [[EventScheduler complicated/uncomplicated trees|ScenarioHealthSystem#1-day-timestep-eventscheduler]]. The above example is fairly minimal: the `test` decision indicates that no malaria diagnostic is used, and the `treatment` decision indicates that the treatment schedule called `1` is used. Note that it may be preferable to specify dosing by age as with health-system treatment of uncomplicated malaria.

Note: prior to schema version 32, the `<MDA1D>` element was just `<MDA>`:
```xml
<MDA>
  <description>
    <decisions>
      ...
    </decisions>
    <treatments>
      ...
    </treatments>
  </description>
  <timed coverage="0.6" time="160"/>
  <timed coverage="0.6" time="860"/>
</MDA>
```
### MDA (versions <= 32) ###

Applicable to 5-day and 1-day time step models, up to schema version 32.

#### Diagnostic ####

From schema version 29, a diagnostic can be used with the 5-day time-step model to simulate mass screen-and-treat. For example, the below uses a diagnostic simulating an RDT for Plasmodium falciparum in Africa [source: Murray et al (Clinical Microbiological Reviews, Jan. 2008)](data):
```xml
<component id="mda" name="example with screening">
  <MDA>
    <diagnostic>
      <stochastic dens_50="50" specificity="0.942"/>
    </diagnostic>
    <effects .../>
  </MDA>
</component>
```
Some parameters for simulating microscopy (source: expert opinion): `dens_50="20" specificity="0.75"`. Deterministic tests are also supported:
```xml
<diagnostic>
  <deterministic minDensity="40"/>
</diagnostic>
```
Here the test outcome is positive if the density is at least the minimum given (in parasites/µL, relative to malaria theropy data rather than densities estimated from Garki/non-Garki slides). If a minimum density of 0 is given, the test outcome is always positive.

MDA using Coartem:

```xml
<human>
  <effect id="Coartem">
  <MDA>
    <diagnostic>
      <stochastic specificity="0.942" dens_50="50"/>
    </diagnostic>
  <drugEffect>
    <compliance pCompliance="0.75" nonCompliersMultiplier="0"/>
    <compliersEffective>
    <timestep pClearance="0.8"/>
    <timestep pClearance="0.3"/>
    </compliersEffective>
  </drugEffect>
</MDA>
</effect>
```

MDA using DHP (note effective coverage of 75%){TODO, check this}

```xml
<effect id="DHP_MDA">
-<MDA>
-<drugEffect>
<compliance pCompliance="0.75" nonCompliersMultiplier="0"/>
<compliersEffective>
<timestep pClearance="0.8"/>
<timestep pClearance="0.5"/>
<timestep pClearance="0.3"/>
<timestep pClearance="0.1"/>
</compliersEffective>
</drugEffect>
</MDA>
</effect>
```
Mass screen and treat can be simulated by adding a diagnostic test into the XML for MDA: e.g. for DHP 

```xml
<effect id="DHP_MSAT">
<MDA>
<diagnostic>
<stochastic specificity="0.942" dens_50="50"/>
</diagnostic>
<drugEffect>
<compliance pCompliance="0.75" nonCompliersMultiplier="0"/>
<compliersEffective>
<timestep pClearance="0.8"/>
<timestep pClearance="0.5"/>
<timestep pClearance="0.3"/>
<timestep pClearance="0.1"/>
</compliersEffective>
</drugEffect>
</MDA>
</effect>
```

Primaquine acts by blocking transmission stages.  This effect is equivalent to that of a transmission blocking vaccine (TBV) (though the duration may be very different) and can thus be parameterised as such.

```xml
-<effect id="Primaquine">
-<TBV>
<!-- Actual half-life of Primaquine is 8 hours. Use 2 days in order to accurately simulate gametocyte clearance -->
<decay function="exponential" L="0.005555556"/>
<efficacyB value="0.001"/>
<initialEfficacy value="1"/>
</TBV>
</effect>
```

## Intermittent Preventive Treatment (IPT) ##

This model is no longer available from schema version 32.

IPTi and IPTc: Intermittent Preventive Treatment for infants or children.
Antimalarial drugs are given at specified ages in infants according to the routine vaccination schedule (IPTi) or at regular intervals in children for whom delivery may be timed to coincide with the malaria season (IPTc).

IPT is compatible with the 5-day timestep model. The drug action is similar to that of the mass drug administration but can have a longer lasting (prophylactic) effect and can affect individual infections with different levels of drug resistance differently.
There is currently no equivalent for 1-day time-step models, since the PKPD model used for mass-drug administration already allows prophylactic effects and the 1-day within-host models allow more sophisticated effects of the drugs on parasite dynamics.

```xml
<IPT>
  <description iptiEffect="18">
    <infGenotype ACR="1.0" atten="1" freq="0.8" name="wt" proph="10" tolPeriod="4"/>
    <infGenotype ACR="1.0" atten="1" freq="0.1" name="double" proph="2" tolPeriod="4"/>
    <infGenotype ACR="0.5" atten="1" freq="0.1" name="triple" proph="0" tolPeriod="4"/>
  </description>
  <continuous coverage="0.95" targetAgeYrs="0.25"/>
  <continuous coverage="0.95" targetAgeYrs="0.33"/>
  <continuous coverage="0.95" targetAgeYrs="0.75"/>
  <timed time="7" coverage=".8"/>
  <timed time="79" coverage=".8"/>
</IPT>
```

In this example, IPTi is given at 2, 3 and 9 months of age with a coverage of 95% for each dose.  The drug in this example is sulphadoxine-pyrimethamine (SP) and new infections are randomly assigned one of three specified genotypes (`wt`,`108`,`triples`) which correspond to different degrees of SP resistance and have frequencies `freq`. Existing wildtype infections (`wt`) are cleared with a cure rate (`ACR`) of 100%, and incoming wildtype infections are cleared for a prophylactic period (`proph`) of 10\*5 days. The intervention can also be timed to simulate seasonal delivery. `iptieffect` refers to whether the IPT or placebo group should be simulated (>=10 are IPT groups) and the choice of treatment drug in those who present with malaria fevers. `atten` and `tolperiod` are not used except with alternative models for IPT described in Ross et al, 2008 PLoS ONE e2661.

# Mosquito-stage interventions #

The following table lists vector control interventions that can be implemented in **OpenMalaria**, the different ways in which deployment may be simulated and where to find the XML for doing this.  In some cases there is more than one way of simulating the intervention: for details of each follow the links under 'Implementation'   

|Intervention                                   | Implementation | Deployment method | [Transmission model(s)](ModelTransmission) |
|:----------------------------------------------|:---------------|:------------------|:----------------------------------------------|
| Insecticide Treated Nets (ITNs)              | [ITN](ModelIntervVector#insecticide-treated-nets-itns) | [human targeting](ModelInterventions#human-targeting-interventions) | [vector](ModelTransmission#vector-transmission) |
|                                              | [GVI](ModelIntervVector#generic-vector-intervention-gvi) | [human targeting](ModelInterventions#human-targeting-interventions) | [vector](ModelTransmission#vector-transmission) |
| Long-Lasting Insecticide Treated Nets (LLINs)| [ITN](ModelIntervVector#insecticide-treated-nets-itns) | [human targeting](ModelInterventions#human-targeting-interventions) | [vector](ModelTransmission#vector-transmission) |
|                                              | [GVI](ModelIntervVector#generic-vector-intervention-gvi) | [human targeting](ModelInterventions#human-targeting-interventions) | [vector](ModelTransmission#vector-transmission) |
| Indoor Residual Spraying (IRS)               | [IRS](ModelIntervVector#indoor-residual-spraying-irs) | [human targeting](ModelInterventions#human-targeting-interventions) | [vector](ModelTransmission#vector-transmission) | 
|                                              | [GVI](ModelIntervVector#generic-vector-intervention-gvi) | [human targeting](ModelInterventions#human-targeting-interventions) | [vector](ModelTransmission#vector-transmission) |
|Deterrents                                    | [GVI](ModelIntervVector#generic-vector-intervention-gvi) | [human targeting](ModelInterventions#human-targeting-interventions) | [vector](ModelTransmission#vector-transmission) |
|Ivermectin Treatment of humans                | [GVI](ModelIntervVector#generic-vector-intervention-gvi) | [human targeting](ModelInterventions#human-targeting-interventions) | [vector](ModelTransmission#vector-transmission) |
|Zoo-prophylaxis| [Animal/trap](ModelIntervVector#interventions-using-animals-or-mosquito-traps) | [vector](ModelTransmission#vector-transmission) |
|Insecticidal baits| [Animal/trap](ModelIntervVector#interventions-using-animals-or-mosquito-traps) | [vector](ModelTransmission#vector-transmission) |
|Odour-baited traps| [Animal/trap](ModelIntervVector#interventions-using-animals-or-mosquito-traps) | [vector](ModelTransmission#vector-transmission) |
  


Source reduction
|Larviciding| [changeEIR](ModelIntervVector#change-eir) | timed | [non-vector](ModelTransmission#non-vector-transmission) |

Zoo-prophylaxis
Insecticidal baits
Repellents
Environmental change

Note that simulation of interventions without inclusion of the life-cycle vector models or which use the `non-vector` model variant, cannot capture cumulative effects over time on vector populations.  Conversely, simulations that do include larval dynamics depend on very uncertain calibration and parameterisations. 
 
| [uninfectVectors](ModelIntervVector#uninfect-vectors) | timed | both |
| [vectorPop](ModelIntervVector#vector-population-interventions) | [vector population](ModelInterventions#host-independent-vector-interventions) | [vector](ModelTransmission#vector-transmission) |

## Change EIR ##

The `changeEIR` intervention is used to override the default transmission settings. It can only be used with the `non-vector` transmission model. It is used to simulate the impact of an intervention package with known impact on EIR, either on public health outcomes, or on as a factor modifying the impacts of interventions that can be simulated with the `non-vector` transmission model. It can be used, for example, to switch to EIR settings recorded during a trial, while retaining the main transmission description for the warm-up and pre-trial periods of the simulation. This intervention updates the transmission model with an entirely new description. It is described like:

```xml
<interventions>
  <changeEIR name="name of new transmission settings">
    <timedDeployment eipDuration="10" time="0">
        <EIRDaily origin="interpolate">0.00219</EIRDaily>
        <EIRDaily origin="interpolate">0.00210</EIRDaily>
        <EIRDaily origin="interpolate">0.00202</EIRDaily>
        ...
      </timedDeployment>
  </changeEIR>
  ...
</interventions>
```

The new EIR is always matched to the whole intervention period, thus must contain enough entries to cover from the _beginning_ of the intervention period to the _end_, even if not deployed at time 0 or replaced before the end of the simulation. Values are, however, only used from the time of deployment (with some values potentially going unused).

Any number of `timedDeployment` elements may be used, each of which specifies a `time` of deployment (in timesteps) and has the same type of content as the [nonVector](ScenarioTransmission#non-vector-parameters-nonvector) element used to describe the initial transmission.

Deploying a changeEIR intervention changes the transmission `mode` parameter to force EIR (human infectiousness to mosquitoes has no further effect on EIR).

## Net / indoor spraying interventions ##

The following interventions all work by multiplying [vector model](XmlEntoVector) parameters affecting individual humans:

  * `deterrency` describes a parameter _x_ such that the availability of a protected host to mosquitoes becomes (1 - _x_) × _preInterventionAvailability_
  * `preprandialKillingEffect` describes a parameter _y_ such that the probability of a mosquito successfully biting a chosen protected host (instead of dying) becomes (1 - _y_) × _preInterventionProbability_
  * `postprandialKillingEffect` describes a parameter _z_ such that the probability of a mosquito successfully escaping from a protected human after feeding (instead of dying) becomes (1 - _z_) × _preInterventionProbability_

The interventions use the generic [decay functions framework](ModelDecayFunctions) to describe decays — see [configuration](ModelDecayFunctions#configuration) (`DecayFunctionValue` elements).

They are deployed as [human-targeting interventions](ModelInterventions#human-targeting-interventions).

### Generic vector intervention (GVI) ###

This model can simulate the effects bed nets, IRS, deterrents, and ivermectin can have on mosquitoes. The dedicated [ITN](ModelIntervVector#insecticide-treated-nets-itns) and [ModelIntervVector#Indoor\_residual\_spraying\_(IRS)](ModelIntervVector#indoor-residual-spraying-irs) models interact with the vector transmission model in the same places but include more detailed models of decay of effects.

GVI effects are described like this:

```xml
<GVI name="DDT test" id="DDTtest">
  <decay L="0.5" function="exponential"/>
  <anophelesParams mosquito="gambiae_ss" propActive="1">
    <deterrency value="0.56"/>
    <preprandialKillingEffect value="0"/>
    <postprandialKillingEffect value="0.24"/>
  </anophelesParams>
</GVI>
```

GVI is a new name introduced in schema 32; prior to this IRS (v1) did the same thing and `vectorDeterrent` a sub-set of this. Both are now replaced by GVI. Examples of the old configuration:

```xml
    <IRS name="DDT test">
      <description>
        <decay L="0.5" function="exponential"/>
        <anophelesParams mosquito="gambiae_ss" propActive="1">
          <deterrency value="0.56"/>
          <preprandialKillingEffect value="0"/>
          <postprandialKillingEffect value="0.24"/>
        </anophelesParams>
        <anophelesParams mosquito="funestus" propActive="1">
          <deterrency value="0.56"/>
          <preprandialKillingEffect value="0"/>
          <postprandialKillingEffect value="0.24"/>
        </anophelesParams>
        <anophelesParams mosquito="arabiensis" propActive="1">
          <deterrency value="0.56"/>
          <preprandialKillingEffect value="0"/>
          <postprandialKillingEffect value="0.24"/>
        </anophelesParams>
      </description>
      <timed>
        <deploy coverage="0.95" time="7"/>
      </timed>
    </IRS>

    <vectorDeterrent name="hypothetical deterrency">
      <decay L="4" function="exponential"/>
      <anophelesParams mosquito="gambiae_ss">
        <deterrency value="0.2"/>
      </anophelesParams>
      <timed coverage="0.7" time="7"/>
    </vectorDeterrent>
```

The preprandialKillingEffect is only available as of schema 30, the other two previously (but the XML has a slightly different structure).

All effects decay to zero as described by the [decay function](ModelDecayFunctions) described (in the first case, exponential decay with a half-life of 0.5 years).

From schema 30 onwards, the propActive option indicates the proportion of bites for which the intervention has any action whatsoever on the mosquito. This is helpful for accounting for preferential biting times and location (indoors vs outdoors) (see also under ITNs).

### Insecticide treated nets (ITNs) ###

ITNs act via the same [three factors described above](ModelIntervVector#net--indoor-spraying-interventions), and are also deployed as [human-targeting interventions](ModelInterventions#human-targeting-interventions).

From schema 29 onwards, the ITN physical state (measured through a hole index) and chemical state (measured through insecticide concentration) decay with time. The hole index does this through formation of holes, the insecticide concentration through wear and aging. The effects of the net, depending on its state, are calculated using functions describing the relationship between effect and state.

The XML description looks like:

```xml
<component id="ITN" name="Extended ITNs">
  <ITN>
    <usage value="0.8"/>
    <holeRate mean=".9" sigma=".8"/>
    <ripRate mean=".7" sigma=".8"/>
    <ripFactor value="0.4"/>
    <initialInsecticide mu="70" sigma="20"/>
    <insecticideDecay L="2.2" function="exponential" mu="-0.32" sigma="0.8"/>
    <attritionOfNets L="12" function="smooth-compact" k="2"/>
    <anophelesParams mosquito="gambiae_ss" propActive="1">
      <deterrency holeFactor="0.5" holeScalingFactor="0.1" insecticideFactor="0.67" insecticideScalingFactor="0.1" interactionFactor="1.492537"/>
      <preprandialKillingEffect baseFactor="0.09" holeFactor="0.57" holeScalingFactor="0.1" insecticideFactor="0.604" insecticideScalingFactor="1" interactionFactor="-0.424"/>
      <postprandialKillingEffect baseFactor="0.10" holeFactor="0" holeScalingFactor="0.1" insecticideFactor="0.55" insecticideScalingFactor="0.1" interactionFactor="0"/>
    </anophelesParams>
    <anophelesParams mosquito="funestus" ...
  </ITN>
</component>
```

TODO: existing parameterisations?

Description of parameters:

| Parameter | Unit/type | description |
|:----------|:----------|:------------|
| usage: value | A proportion between 0 and 1 | Usage represents the proportion of time during the night that a net is used by the person. Because in the current model all mosquito species bite homogeneously throughout the night, usage value can also be seen as the πi value, the proportion of encounters out of all encounters with mosquitoes that an unprotected subject has during the time they would be under an ITN if they used one. If this value differs between mosquito species because of different preferential biting times and location (indoors vs outdoors), instead of through the `usage value` the πi has to be specified through the `propActive` for each species (available from schema 30 onwards, see below). |
| holeRate: mean | Holes per annum; min: 0; no max | Each new net is assigned a fixed rate of hole formation. Holes are formed according to a Poisson process with this rate as (only) parameter. |
| holeRate: sigma | Type: real; min: 0; no max | The value of the rate of hole formation is varied among nets by multiplying with a distribution factor which is log normally distributed. For the distribution factor, a sample is taken from a normal distribution with mean=0 and var=1. The sample is multiplied by sigma and summed with mu=-0.5sigma<sup>2</sup>, prior to exponentiation. Note that with mu=-0.5sigma<sup>2</sup>, then the mean of the lognormal distribution =1. |
| ripRate: mean | Units: rips per existing hole per annum; min: 0; no max | Each existing hole has a probability of being ripped bigger according to a Poisson process with this rate as (only) parameter. |
| ripRate: sigma | Type: real; min: 0; no max | See first under holeRate "sigma". The normal sample is the same as for holeRate distribution factor, sigma of the lognormal can be varied. |
| ripFactor: value | Type: real; min: 0; no max | This factor expresses how important rips are in increasing the hole. The hole index of a net is the count of holes plus the "ripFactor" multiplied with the cumulative number of rips. |
| initialInsecticide: mu, sigma | Units: mg/m²; min: 0 |
The insecticide concentration of new nets is Gaussian distributed. Negative sampled values are set to 0. The `insecticideScalingFactor` under `anophelesParams` should be adjusted depending on the size of mu. The deltamethrin declared content is 1.8 g/kg corresponding to 68.4 mg/msq for long-lasting (incorporated into filaments) insecticidal nets according to [WHO interim specification 333/LN/3 (August 2010)](http://www.who.int/whopes/quality/Deltamethrin_LN_incorporated_into_filaments_WHO_spec_eval_Aug_2010.pdf) 
| insecticideDecay | Units: years | A [decay function](ModelDecayFunctions) describing the decay of insecticide. "exponential" is suggested as a decay function. |
| attritionOfNets | Units: years | A [decay function](ModelDecayFunctions) describing how nets are discarded by users. Note also that humans who are ["outmigrated" by the demography model](ScenarioDesign#Demography) and humans who die **also** remove nets from the population since there is no redistribution or sharing of nets in the model. Currently, this is independent of net state, and the time until disappearance is predefined according to the decay function when a net is first distributed. |

Parameters described per anopheles species/subspecies:

| propActive | Proportion between 0 and 1 | This indicates the proportion of bites, when the intervention is in use, for which the intervention has any action whatsoever on the mosquito. This is helpful for accounting for preferential biting times and location (indoors vs outdoors) and factoring in the πi value for different species (see under 'usage value' above and under deterrency described below). |
|:-----------|:---------------------------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|

```xml
          <deterrency holeFactor="0.5" holeScalingFactor="0.10" insecticideFactor="0.67" insecticideScalingFactor="0.10" interactionFactor="1.492537"/>
```
`RelativeAttractiveness=exp(log(holeFactor)*exp(-HoleIndex*holeScalingFactor)+log(insecticideFactor)*(1-exp(-InsecticideConcentration*insecticideScalingFactor)))+log(interactionFactor)*exp(-HoleIndex*holeScalingFactor)*(1-exp(-InsecticideConcentration*insecticideScalingFactor))))`

NOTE: The exponential function prevents the RelativeAttractiveness from becoming negative. The `interactionFactor` can be calculated from experimental hut data: observed RelativeAttractiveness value for intact treated divided by the product of the observed RelativeAttractiveness values for intact untreated (`holeFactor`) and holed treated (`insecticideFactor`). If the `holeFactor`=1 `insecticideFactor`=1 and `interactionFactor`=1, the RelativeAttractiveness=1 and there is 0 effect of the net.

If the experimental hut data had subjects under ITNs during the whole biting period, and if the the πi value is to be factored in for each mosquito species (thus not via the `usage value`), the factors for `deterrency` change as follows:

`holeFactor=1-πi * (1-RelativeAttractiveness values for intact untreated nets)`

`insecticideFactor=1-πi * (1-RelativeAttractiveness values for holed treated nets)`

`interactionFactor=(1-πi * (1-RelativeAttractiveness values for intact treated nets))/holeFactor * insecticideFactor`

```xml
          <preprandialKillingEffect baseFactor="0.09" holeFactor="0.57" holeScalingFactor="0.10" insecticideFactor="0.604" insecticideScalingFactor="0.10" interactionFactor="-0.424"/>
```
`Relative pre-prandial survival=(1-(baseFactor+insecticideFactor * (1-exp(-InsecticideConcentration * insecticideScalingFactor))	  +holeFactor * exp(-HoleIndex.holeScalingFactor)+interactionFactor * exp(-HoleIndex * holeScalingFactor) * (1-exp(-InsecticideConcentration * insecticideScalingFactor))))/(1-baseFactor)`

Note: The factors can be calculated from data as follows:

`baseFactor = proportion killed by a badly holed untreated net`

`holeFactor = proportion killed by an intact untreated net - baseFactor`

`insecticideFactor = proportion killed by a badly holed treated net - baseFactor`

`interactionFactor = proportion killed by an intact treated net - baseFactor - holeFactor - insecticideFactor`

If the `holeFactor`=0 `insecticideFactor`=0 and `interactionFactor`=0, the relative pre-prandial survival=1 and there is 0 effect of the net.

If the experimental hut data had subjects under ITNs during the whole biting period, and if the the πi value is to be factored in for each mosquito species (thus not via the `usage value`), the factors for `preprandialKillingEffect` change as follows:

`holeFactor=πi * (proportion killed by intact untreated nets -baseFactor)`

`insecticideFactor=πi * (proportion killed by badly holed treated nets -baseFactor)`

`interactionFactor=πi * (proportion killed by intact treated nets)-baseFactor-holeFactor-insecticideFactor)`


```xml
          <postprandialKillingEffect baseFactor="0.10" holeFactor="0" holeScalingFactor="0.10" insecticideFactor="0.55" insecticideScalingFactor="0.10" interactionFactor="0"/>
```
The relative post-prandial survival is calculated similarly to the pre-prandial survival.
```xml
        </anophelesParams>
      </description>
        <continuous coverage="0.95" targetAgeYrs="0.0833"/>
```
Note that at a very young age (under 1 year), the current models may force unrealistically high outmigration (see also comment in demographics section). If the amount of nets allocated is relevant (e.g. for costing), this has to be taken into consideration, especially when nets are distributed continuously at a very young age.
The minimum targetAgeYrs has to be > timestep/365 in order to correspond to timestep=1, because timestep=0 is not allowed for continuous interventions.
```xml
      <timed coverage="0.785258112" maxAge="5" minAge="0" time="364"/>
     </ITN>
```


### Indoor residual spraying (IRS) ###

IRS acts via the same [three factors described above](ModelIntervVector#net--indoor-spraying-interventions), and is also deployed as a [human-targeting intervention](ModelInterventions#human-targeting-interventions).

IRS can be modelled via a simple model (see [GVI](ModelIntervVector#generic-vector-intervention-gvi)) or a model with indirect decay, similar to the ITN model but without hole factors. This is a description of the latter, previously called IRS version 2.

The description is as follows:
```xml
      <component id="IRS" name="new param">
        <IRS>
          <!-- Initial insecticide: units are μg/cm²; no variance here -->
          <initialInsecticide mu="118" sigma="0"/>
          <insecticideDecay L="0.15" function="exponential"/>
          <anophelesParams mosquito="gambiae_ss">
            <deterrency insecticideFactor="0.12" insecticideScalingFactor="0.05"/>
            <preprandialKillingEffect baseFactor="0.01" insecticideFactor="0.25" insecticideScalingFactor="0.008"/>
            <postprandialKillingEffect baseFactor="0.01" insecticideFactor="0.5" insecticideScalingFactor="0.006"/>
          </anophelesParams>
        </IRS>
      </component>
```
Prior to schema 32, the description looked like:
```xml
    <IRS name="DDT test v2">
      <description_v2>
        <!-- Initial insecticide: units are μg/cm²; no variance here -->
        <initialInsecticide mu="118" sigma="0"/>
        <insecticideDecay L="0.15" function="exponential"/>
        <anophelesParams mosquito="gambiae_ss">
          <deterrency insecticideFactor="0.12" insecticideScalingFactor="0.05"/>
          <preprandialKillingEffect baseFactor="0.01" insecticideFactor="0.25" insecticideScalingFactor="0.008"/>
          <postprandialKillingEffect baseFactor="0.01" insecticideFactor="0.5" insecticideScalingFactor="0.006"/>
        </anophelesParams>
      </description_v2>
      <timed>
        <deploy coverage="0.05775" cumulativeWithMaxAge="0.5" time="18"/>
        <deploy coverage="0.1155" cumulativeWithMaxAge="0.5" time="19"/>
        <deploy coverage="0.17325" cumulativeWithMaxAge="0.5" time="20"/>
        ...
      </timed>
    </IRS>
```
Insecticide content decays according to the decay function given. Effects are a function of the remaining insecticide content:
  * relative availability = exp( log(insecticideFactor) × [1-exp(-insecticideContent × insecticideScalingFactor)] )
  * killing effect = baseFactor + insecticideFactor × [1-exp(-insecticideContent × insecticideScalingFactor)]
  * survival factor = (1 - killing effect) / (1 - baseFactor)

Deployment has the same options as with the other model.

## Uninfect vectors ##

A special intervention which instantly uninfects all mosquitoes of malarial parasites (though doesn't prevent reinfection). If combining with mass drug administration to eliminate malaria from a scenario, note that humans can harbour gametocytes up to 20 days following "parasite clearance", hence vectors will need to be uninfected multiple times.

Example, clearing vector infections multiple times in line with above note about eliminating malaria:
```xml
<interventions name="uninfect population">
  <human>
    <component id="clearInfections">
      <MDA>
        <effects>
          <option pSelection="1">
            <clearInfections timesteps="5" stage="both"/>
          </option>
        </effects>
      </MDA>
    </component>
    <deployment name="clear human infections">
      <component id="clearInfections"/>
      <timed>
        <deploy coverage="1" time="73"/>
      </timed>
    </deployment>
  </human>
  <uninfectVectors name="clear mosquito infections">
    <timedDeployment time="73"/>
    <timedDeployment time="74"/>
    <timedDeployment time="75"/>
    <timedDeployment time="76"/>
    <timedDeployment time="77"/>
    <timedDeployment time="78"/>
  </uninfectVectors>
</interventions>
```


## Vector population interventions ##

The following interventions are all applied at the vector population level (not to specific human or non-human hosts). [Their description in the XML and deployment is described here.](ModelInterventions#host-independent-vector-interventions)

### Death rate increase (or decrease) while host seeking ###

The [vector model](ModelTransmission#vector-transmission) specifies a rate of mosquito death while host seeking; this intervention gives a temporary increase in that rate. The rate becomes `"old rate" × (1 + increase)`, where `increase` starts at `initial` and decays according to the [decay function given](ModelDecayFunctions) (thus with any decay function except `constant` the increase will decay towards 0). Example:

```xml
<anopheles mosquito="...">
  <seekingDeathRateIncrease initial="0.5">
    <decay function="exponential" L="0.1"/>
  </seekingDeathRateIncrease>
</anophelese>
```

Initial must be greater than or equal to -1; a (post-decay) value of -1 implies no death while host seeking, 0 implies no effect, 1 implies double the usual death rate, etc.

### Probability of death while ovipositing ###

The [vector model](ModelTransmission#vector-transmission) describes a base probability of a mosquito surviving ovipositing to return to the host seeking population; this intervention describes an additional killing factor. The probability of surviving ovipositing becomes `"old probability" × (1 − factor)`, where `factor` starts at `initial` and decays according to the [decay function given](ModelDecayFunctions) (thus with any decay function except `constant` the factor will decay towards 0). Example:

```xml
<anopheles mosquito="...">
  <probDeathOvipositing initial="0.6">
    <decay function="exponential" L="1"/>
  </probDeathOvipositing>
</anophelese>
```

Initial must be between 0 and 1; a (post-decay) value of 0 implies no additional risk of death while a value of 1 implies no mosquitoes survive ovipositing.

### Emergence reduction (or increase) ###

Each day, some population of new vectors emerge from water bodies to join the population of flying vectors; this increases the number of flying vectors if it exceeds the number which died since the previous day. There are multiple models to describe the rate at which new vectors emerge. Modifications of the emergence rate with the `EmergenceReduction` intervention can be used to simulate either short-term (e.g. larviciding) or long-term (e.g. environmental modification) interventions that modify these emergence rates, including weather, climate or other environmental changes that may increase transmission potential. 

This intervention acts on top of whichever emergence model is in use by specifying a killing factor; the emergence rate becomes `"old rate" × (1 − factor)`, where `factor` starts at `initial` and decays according to the [decay function given](ModelDecayFunctions) (thus with any decay function except `constant` the factor will decay towards 0). Example:

```xml
<anopheles mosquito="...">
  <emergenceReduction initial="-1">
    <decay function="constant"/>
  </emergenceReduction>
</anophelese>
```

Initial must be at most 1; a (post-decay) value of 1 implies no emergence, 0 implies no effect, -1 implies double the original emergence rate, etc.

### <a name="Animals/Traps"></a>Interventions using animals or mosquito traps ###

**OpenMalaria** has only limited functionality for explicit simulation of interventions that are targeted against non-human hosts or use static trapping methods.  Such interventions e.g. insecticidal baits, zoo-prophylaxis,  odour-baited traps, or insecticidal barriers can be simulated by either:
- simulating the effect as in increase in mosquito mortality at a specific stage in the oviposition cycle. i.e.[host-seeking](ModelIntervVector#death-rate-increase-or-decrease-while-host-seeking), or [ovipositing](ModelIntervVector#probability-of-death-while-ovipositing). TODO{Some of this appears [here](ModelInterventions#Host-independent-vector-interventions) too: this Information should just be in one place}
- including in the simulation a [sub-Population](ModelInterventions#subpopulations) of dummy hosts that have zero susceptibility to infection and to which a [generic vector intervention](ModelIntervVector#generic-vector-intervention-gvi) is applied.

## Other interventions ##

Besides `vectorPop` and `human`, the following interventions are available:

  * [Change the health system](ModelIntervHuman#change-heath-system)
  * [Change EIR (non-vector model)](ModelIntervVector#change-eir)
  * [Import infections](ModelIntervMisc#import-infections)
  * [Special R\_0 intervention](ModelIntervMisc#Insert_R_0_case)
  * [Uninfect vectors](ModelIntervVector#uninfect-vectors)
