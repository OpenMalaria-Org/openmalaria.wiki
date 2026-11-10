# Antimalarial drug modelling #

There are three different ways of modelling antimalarial drug action in OpenMalaria:

  1. [A simple success/failure model](ScenarioHealthSystem#immediateoutcomes-case-management-model) in which drug treatment either clears all infections in the host or does nothing. This can be extended to include a prophylactic effect which simply removes all new infections for a configurable number of steps in the future.
  2. Clearing infections via above method then using [Pre-erythrocytic vaccines](ModelInterventions#vaccines) to probabilistically prevent reinfection (this allows a slightly more realistic prophylactic effect than the above).
  3. Explicit pharmacokinetic and pharmacodynamic (PK/PD) modelling of drugs (v33 onwards).  A complete xml configuration file using much of this functionality is [available](http://github.com/OpenMalaria-org/openmalaria/blob/master/test/scenarioKK_20150612.xml). This is required if the objective is detailed studies of effects of drug dynamics on infection, transmission, or drug resistance.

## Simple treatment model

This is compatible with all within-host models and can be used simultaneously with PK/PD modelled treatment.

Where treatment is possible (e.g. [health system decision tree](https://OpenMalaria-org.github.io/openmalaria/schema-latest.html#elt-treeUCOfficial) or [human intervention components](https://OpenMalaria-org.github.io/openmalaria/schema-latest.html#elt-component-2)), use the `treatSimple` element:

```xml
<treatSimple durationLiver="0" durationBlood="1t" />
```
More documentation can be found [in the schema docs](https://OpenMalaria-org.github.io/openmalaria/schema-latest.html#elt-treatSimple).

## Explicit pharmacokinetic and pharmacodynamic (PK/PD) models   

### Required parasite dynamics and health system options ###

A dynamic model of the course of parasite densities during an infection is required for explicit PK/PD modeling. This is possible only for a limited set of model and health system options.  Currently the [Molineaux et al (2001)](http://journals.cambridge.org/action/displayAbstract?aid=76599) (implemented in the `MolineauxInfection` class) is the only such model that has been parameterised for these purposes. 

Within the `<model>` element the following options must be used (as well as [appropriate parameter values](http://github.com/OpenMalaria-org/openmalaria/blob/master/test/scenarioKK_20150612.xml) from a functioning xml file):  
  
```xml  
    <ModelOptions>
      <option name="MOLINEAUX_WITHIN_HOST_MODEL" value="true"/>
      <option name="INCLUDES_PK_PD" value="true"/>
    </ModelOptions>  
```

### Treatment specification

Within the health system / intervention component a `treatPKPD` option must be set e.g. to ensure routine treatment uses a dynamic PKPD model (in this example with drug CQ): 

```xml
  <healthSystem>
    <DecisionTree5Day name="example">
      <pSeekOfficialCareUncomplicated1 value="0.0006"/>
      <pSelfTreatUncomplicated value="0"/>
      <pSeekOfficialCareUncomplicated2 value="0.0006"/>
      <pSeekOfficialCareSevere value="0.48"/>
      <treeUCOfficial>
        <!-- treatment description -->
        <!-- If needed, a decision tree can be used here: -->
        <!-- https://OpenMalaria-org.github.io/openmalaria/schema-latest.html#elt-treeUCOfficial -->
        <treatPKPD schedule="CQ_3_dose" dosage="CQ"/>
      </treeUCOfficial>
      <!-- optionally, also for unofficial treatment:
      <treeUCSelfTreat>
        <treatPKPD ... />
      </treeUCSelfTreat>
      -->
    </DecisionTree5Day>
  <healthSystem>
```

and to carry out mass drug administration (in this example with drug AL) using a dynamic PKPD model the following intervention component is required: 

```xml
      <component id="MDA">
        <decisionTree>
          <treatPKPD schedule="AL_treat" dosage="AL_dosages"/>
        </decisionTree>
      </component>
```

### Pharmacology data

For this to function, drug-specific [treatment schedules](#treatment-schedules), [dosage tables] (#dosage-tables), [PK](#pk-models) and [PD](#pd-models) parameterisations must be specified in the 
the `<pharmacology>` element. This has the following structure:

```xml
<pharmacology>
  <treatments>
    <schedule name="..."> ... </schedule>
    <schedule name="..."> ... </schedule>
    ...
    <dosages name="..."> ... </dosages>
    <dosages name="..."> ... </dosages>
    ...
  <treatments/>
  <drugs>
    <drug abbrev="..."> ... </drug>
    <drug abbrev="..."> ... </drug>
    ...
  </drugs>
</pharmacology>
```

### Treatment schedules ###

The treatment schedules determine when drugs are given, relative to the time that treatment is initiated.  They are specified by name, and in turn specify the drug, time and "mg" triplets to specify doses. The "mg" value is usually not the total amount of drug given; this is determined in conjunction with a dosage table (the "mg" value may be multiplied, e.g. 1 pill for an infant and 4 for an adult, or multiplied directly by the patient's mass in kg).
```xml
	<schedule name="CQ_3_dose"> 
      <medicate drug="CQ" hour="0" mg="10"/>
      <medicate drug="CQ" hour="24" mg="10"/>
      <medicate drug="CQ" hour="48" mg="5"/>
	</schedule>
```

Drugs are administered according to the specified schedule, but the dosage table may modify the quantity of drug given; for example "CQ\_3\_dose" may specify three daily administrations of CQ. Poor drug quality and poor adherence may be modelled indirectly by using a dosage table with lower than expected quantities of active ingredient and using a schedule which misses certain doses.

### Dosage tables ###

Dosage tables are also specified by name in the `<pharmacology>` element. For example, the code below configures one schedule of three doses over three days (using a base amount of active ingredient) and a dosage table multiplying the base quantities in the schedule to get a final quantity (based on body mass in this case, but optionally based on age):

```xml
<pharmacology>
  <treatments>
    <schedule name="CQ_3_dose">
      <!-- This is recommend dose per kg (KK) -->
      <medicate drug="CQ" hour="0" mg="10"/>
      <medicate drug="CQ" hour="24" mg="10"/>
      <medicate drug="CQ" hour="48" mg="5"/>
    </schedule>
    <dosages name="CQ">
      <multiply by="kg"/>
    </dosages>
  </treatments>
  <drugs>
  </drugs>
</pharmacology>
```

Doses can be determined in one of three ways:

1.  According to age. In this case the `mg` specified in the schedule is a base amount (e.g. one pill or 1/4 pill) and is multiplied according to the relevant age group from the table, e.g. 2: `<age lowerbound="5" dose_mult="2"/>` (`lowerbound` is an age in years; multiple `age` elements should be used).
2.  According to weight (mass) in kg. This is the same as for age, except that `lowerbound` is now a mass in kg and `age` is replaced with `bodymass`: `<bodymass lowerbound="20" dose_mult="3"/>`.  Weight (mass) is computed using a [function mapping mass onto age in a piece-wise linear manner](ModelTransmission#host-weight-and-availability-to-mosquitoes). (This function does not allow for any variation between hosts or between samples).
3.  In terms of mg active ingredient per kg body mass (versions 34 and later). In this case a single `multiply` element is used: `<multiply by="kg"/>` and the `mg` specified in the schedule is mg/kg.

Thus, a dosage tables using age instead of body mass might read:

```xml
<dosages name="standard_dosages">
  <age lowerbound="0" dose_mult="5"/>
  <age lowerbound="2" dose_mult="20"/>
  <age lowerbound="6" dose_mult="60"/>
</dosages>
```

To multiply directly by body-mass (thus making the dose specified in "mg" to be mg/kg), the xml reads:

```xml
<dosages name="perkilo">
  <multiply by="kg"/>
</dosages>
```

#### Delayed dosing ####

It is also possible to delay all doses relative to a standard schedule by some number of hours, without creating a new schedule:
```xml
<treatPKPD schedule="AL_treat" dosage="AL_dosages" delay_h="84"/>
```

### PK models ###

The specific PK/PD drug description depends on the structural PK model for the drug.  From v34 this can be chosen from any of the following: 

1. One-compartment PK model, assuming instantaneous absorption, linear elimination and multiple doses (without lag time) [Winter & Hastings (2011)](http://aac.asm.org/content/55/7/3380.full.pdf+html). 
2. One-compartment absorption-conversion PK model as described in [Kay & Hastings (2013)](http://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1003151). This allows for absorption of a drug from the gut at a user-defined rate, into the unconverted parent form in the serum where it is either eliminated (unconverted) or converted into an active metabolite form at a user-defined rate. The active metabolite is then eliminated at a user-defined rate.The [equations used and their derivations](docs/absorptionconversionPKPDequations.pdf) are available in .pdf format. 
3. Three-compartment PK model with first-order absorption, linear elimination and multiple doses (without lag time) as described by [Bertrand & Mentré (2008)](http://www.facm.ucl.ac.be/cooperation/Vietnam/WBI-Vietnam-October-2011/Modelling/Monolix32_PKPD_library.pdf) (Equation 1.72). The equations were subsequently edited for inclusion into the OpenMalaria code ([edited equations](docs/pkpd3compeq.pdf) ).
4. A two-compartment PK model can be simulated by setting the inter-compartment clearance between the central and peripheral compartment two to zero. 

XML and pharmacokinetic/pharmacodynamic (PK/PD) parameter values are available within the [pharmacology library](https://github.com/SwissTPH/openmalaria.snippets/tree/master/pharmacology) as follows:


|  Drug        | One compartment | One Comp. absorption-conversion | Two compartment | Three compartment  | 
|:-------------|:--------------- |:------------------------------- |:--------------- |:-------------------|
|artemether    |(available: AR1) | available and recommended: AR   |                 |                    |
|artesunate    |(available: AS1) | available and recommended: AS   |                 |                    |
|DHA           |available: DHA   |                                 |                 |                    | 
|chloroquine   |available: CQ    |                                 |                 |                    |
|lumefantrine  |available: LF    |                                 |                 |                    |
|mefloquine    |available: MQ    |                                 |                 |                    | 
|piperaquine   |(available: PPQ1)|                                 | available and recommended: PPQ | available and recommended: PPQ3 | 

In general, the PK parameters of a drug are specified within the `<drug>` element. Each `<drug>` element must contain one `<PK>` element.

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

Some of these parameters are required for only a subset of the four different PK models. 
More documentation is given below separately for each of the the models.  The [automatically generated documentation](https://openmalaria-org.github.io/openmalaria/schema-latest.html) also provides additional details.

#### One-compartment PK model 

A drug with a one-compartment PK model can be specified as follows:
```xml
<drug abbrev="MQ">
  <PD>
    <phenotype>
      <max_killing_rate>3.45</max_killing_rate>
    <IC50 mean="0.027"/>
      <slope>5</slope>
    </phenotype>
  </PD>
  <PK>
    <negligible_concentration>0.005</negligible_concentration>
    <half_life>13.078</half_life>
    <vol_dist mean="20.8"/>
  </PK>
</drug>
```

Where the PK parameters are:
*  `negligible_concentration` Concentration (mg/l) below which drug's effects are deemed negligible and can be removed from simulation
*  `half_life` time (in days since dosing) at which half the initial concentration remains. Used to calculate elimination rate (which is: ln(2) / half_life). Alternatively, elimination rate can be explicitly specified via k
and m_exponent.
*  `k` Constant or distribution associated with elimination rate (k) used to calculate the elimination rate λ, which is calculated as λ = k / (body_mass ^ m_exponent), where body_mass is the patient's weight in kg and m_exponent is
the next parameter (an alternative to specifying elimination rate via half_life). The basic form of decay is C(t) = C0 * exp(-λ*t), where t is time in days. If `sigma` > 0, k is sampled per-human from the log-normal distribution (see [below](#sampling-pkpd-parameters-from-log-normal-distributions-v34)).
*  `m_exponent` Constant used to calculate the elimination rate λ. In the case of a conversion model, this is applied to *both* the elimination and the conversion rates.
*  `vol_dist` Volume of Distribution in litres/kg. The volume of distribution can be sampled per-human from a log-normal distribution by specifying an additional parameter, `sigma` (see [below](#sampling-pkpd-parameters-from-log-normal-distributions-v34)).

#### One-compartment PK model with drug absorption and conversion ####

Drug absorption and conversion (to an active metabolite) can be incorporated into the one-compartment model by including PK/PD estimates for both the parent drug and active metabolite.
To model artemether (AR) with the active metabolite DHA, the PK element would have the following structure:

```xml
  <drug abbrev="DHA_AR">
    <PD> ... </PD>
    <PK>
      <k>44.15</k>
      <m_exponent>0.0</m_exponent>
      <vol_dist mean="15"/>
    </PK>
  </drug>
  <drug abbrev="AR">
    <PD> ... </PD>
    <PK>
      <k>0.0</k>
      <m_exponent>0.0</m_exponent>
      <k_a>23.98</k_a> <!-- absorption rate -->
      <conversion>
        <metabolite>DHA_AR</metabolite>
        <rate>11.98</rate> <!-- conversion rate -->
        <molRatio>0.9547587</molRatio> <!-- mol. weight ratio -->
      </conversion>
      <vol_dist mean="46.6" />
    </PK>
  </drug>
```

The parameterisation of the conversion model requires:

* the half-life or k defined as in the simple one compartment model. k may be set to zero for drugs with no direct elimination.
* k_a the absorption rate; this may be large. This also required for two and three compartment models.
* A `<conversion>` element for the parent drug.  This contains: 
    	
	* A `<metabolite>` element which gives the abbreviation of the metabolite (e.g. "DHA" or "DHA_AR").  The metabolite in turn needs to be specified as a separate drug.
	The specification of the metabolite includes parameters for the half-life or k (elimination of metabolite) (as for the single compartment model), 
	but not k_a (absorption rate). It is not possible for the metabolite to itself undergo conversion with the current models.
	* `<rate>` is the rate of conversion of parent drug to metabolite. 
	* `<molRatio>` is the ratio of the molecular weight of the metabolite to the molecular weight of the parent.


#### Two or three-compartment PK models (v34 and later) ####

To describe a two or three-compartment PK model the `<PK>`element needs to include estimates of the drugs elimination rate parameter _k_ (see below) and the [_m_exponent_] (schema-34#elt-m_exponent).

Two new elements, `<compartment2>` and `<compartment3>`, are also required to describe the rate (per day) that the drugs move between the PK compartments. 
* _a12_ from central to first peripheral compartment
* _a21_ from first peripheral compartment to central compartment
* _a13_ from central to second peripheral compartment
* _a31_ from second peripheral compartment to central compartment

For example, a two-compartment PK model requires:

```xml
<drug abbrev="PPQ"> 
  <PD> ... </PD>
  <PK>
    <negligible_concentration>0.005</negligible_concentration>
    <k mean="0.6242774566473989" sigma="0"/>
    <m_exponent>0.25</m_exponent>
    <vol_dist>173</vol_dist>
    <compartment2>
      <k12 mean="8.46242774566474"/>
      <k21 mean="3.3058064516129035"/>
    </compartment2>
  </PK>
</drug>
```

while a three-compartment PK model also requires:

```xml
<PK>
  <compartment3>
    <k13 mean="43.36156351791531"/>
    <k31 mean="3.8155414012738853"/>
  </compartment3>
</PK>
```

### PD models ###

The pharmacodynamic (PD) effects of drugs are captured by calculating drug killing factors (1 - parasite survival), which are applied at each time-step to determine how the parasite density at the next step depends on the drug concentration determined from the PK model. Parasite growth modulation is also captured by immunity model external to the parasite growth model. The survival factor from the PD model, and that from the immunological model are multiplied to give an overall impact on parasite survival at each time step.  These survival factors can only be used with a [dynamic within host model](ModelWithinHost#asexual-infection-models) and do not translate directly into effects on average parasite densities because of the non-linearity of the overall model for parasite densities.  

The killing factor for each drug is input as a rate (in units of per-day) and is converted into the survival factor by numerical integration over the duration of the time-step of the model. 

#### Combining drug factors from independent drugs ####

If multiple drugs act independently and simultaneously, each drug is tracked separately. In order to calculate a combined killing factor, the survival factor (one minus the killing factor) is calculated separately for each drug, then these are multiplied to give an overall killing factor.

#### Combining drug factors in the conversion model ####

The killing factor is calculated from the parent-metabolite conversion model by taking the maximum killing factor from each drug. 

Given factors `fP(t)` and `fM(t)` at time `t`, where a `P` suffix denotes the
parent drug and `M` the metabolite,

    fP(t) = (VP * cP(t) ^ nP) / (cP(t) ^ nP + KnP)
    fM(t) = (VM * cM(t) ^ nM) / (cM(t) ^ nM + KnM)

(where V is the max killing rate, c(t) the concentration and `Kn = IC50^n`).

OpenMalaria calculates the drug survival factor for some duration as:

    exp( -intg[ max(fP(t), fM(t)) ] )

this is slightly different from:

    exp( -max( intg[fP(t)], intg[fM(t)] ) )

(the version used by [Kay & Hastings (2013)](http://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1003151) but leads to very similar results and is presumably more computationally efficient because only one numerical integration is required. The duration over which this is calculated may be less than the length of a time step in **OpenMalaria** (in the case that dosing occurs during the time step); in this case the overall survival factor is the product of the factors for each interval making up the whole time-step. 

#### Specification of PD parameters

The PD parameters of a drug are specified within the `<drug>` element, for example:

```xml
      <drug abbrev="PPQ">
        <PD>
          <phenotype name="sensitive">
            <max_killing_rate>3.45</max_killing_rate>
            <IC50>0.020831339</IC50>
            <slope>6</slope>
          </phenotype>
        </PD>
        <PK ... />
      </drug>
```

Multiple *phenotypes* can be used to model resistance ([see Genotypes page](DrugResistanceGenotypes)), but if this is not required, a single phenotype is sufficient.
The required PD parameters (for each phenotype) are:

|  XML element | Symbol | Name          |  Units | Description   | 
|:-------------|:-------|:------------- |:------ |:------------- |
| `<max_killing_rate>` | k1  | Maximum killing rate | per day  |             | 
| `<IC50>` | IC50  | IC50  | mg/l  | Drug concentration at which half the maximum killing rate is achieved. The IC50 can be sampled per-human from a log-normal distribution by specifying an additional parameter, `sigma` (see [below](#sampling-pkpd-parameters-from-log-normal-distributions-v34)). |
| `<slope>` | n  | slope |  | Slope of effect curve   |   |

## Sampling PK/PD parameters from log normal distributions (v34+) ##

In versions 34 and later of OpenMalaria parameter variability per-human can be added to the following PKPD parameters:

`IC50, k, vol_dist, k12, k21, k13, k31`.

Since version 40, covariance of IC50 for metabolites is possible, and the syntax has been adjusted.
This newer version is documented here.

Variation is achieved via two attributes: `distr="lognormal"` and `CV="..."` (where mean and CV
are the linear mean and coefficient of variation of the distribution). For example, for `k`:

```xml
<k mean="1.2345" CV="6789" distr="lognormal"/>
```

To enable correlation of IC50 values in the conversion model, add the `<IC50_log_correlation>`
parameter as follows. This accepts a real value between 0 and 1, where 0 implies no correlation
and 1 implies full correlation (usage of the same z-score). Values between 0 and 1 are possible.
Correlation is measured on the log-scale, thus for samples `x` and `y`, the correlation is
`cor(log(x), log(y))`.

```xml
      <conversion>
        <metabolite>DHA_AR</metabolite>
        <rate>11.98</rate> <!-- conversion rate -->
        <molRatio>0.9547587</molRatio> <!-- mol. weight ratio -->
        <IC50_log_correlation>0.5</IC50_log_correlation>
      </conversion>
```

## Drug resistance ##

When explicit PK/PD modeling is implemented, the parasite population can be divided into [multiple genotypes](DrugResistanceGenotypes) with different drug resistance phenotypes, for modeling of the spread of drug resistance and its effects.
