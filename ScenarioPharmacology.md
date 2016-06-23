# Antimalarial drug modelling #

There are three different ways of modelling antimalarial drug action in OpenMalaria:

  1. A simple success/failure model in which drug treatment either clears all infections in the host ([`treatSimple`](ScenarioHealthSystem#decisiontree5day-programmable-model) in health system / intervention component) or does nothing. This can be extended to include a prophylactic effect which simply removes all new infections for a configurable number of steps in the future.
  2. Clearing infections via above method then using [Pre-erythrocytic vaccines](ModelIntervHuman#vaccines) to probabilistically prevent reinfection (this allows a slightly more realistic prophylactic effect than the above).
  3. Explicit pharmacokinetic and pharmacodynamic (PK/PD) modelling of drugs (v33 onwards): 
  
## Explicit pharmacokinetic and pharmacodynamic (PK/PD) models   

### Required parasite dynamics and health system options ###

A dynamic model of the course of parasite densities during an infection is required for explicit PK/PD modeling. This is possible only for a limited set of model and health system options as follows:

Within the `<model>` element the following options must be used (as well as appropriate parameter values):  
  
```xml  
    <ModelOptions>
      <option name="MOLINEAUX_WITHIN_HOST_MODEL" value="true"/>
      <option name="INCLUDES_PK_PD" value="true"/>
    </ModelOptions>  
```

Within the health system / intervention component a `treatPKPD` option must be set e.g. to ensure routine treatment uses a dynamic PKPD model (in this example with drug CQ): 

```xml
<healthSystem>
          <DecisionTree5Day name="example">
              <pSeekOfficialCareUncomplicated1 value="0.0006"/>
              <pSelfTreatUncomplicated value="0"/>
              <pSeekOfficialCareUncomplicated2 value="0.0006"/>
              <pSeekOfficialCareSevere value="0.48"/>
              <treeUCOfficial>
               <treatPKPD schedule="CQ_3_dose" dosage="CQ"/>
              </treeUCOfficial>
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

For this to function, drug-specific [#treatment-schedules], [#dosage-tables], [PK](#PK models) and [PD](#PD models) parameterisations must be specified in the 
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
      <!-- contrived multipliers by DH to give roughly a 1-per-kg multiplier,
      rounding up -->
      <bodymass lowerbound="0" dose_mult="5"/>
      <bodymass lowerbound="5" dose_mult="10"/>
      <bodymass lowerbound="10" dose_mult="20"/>
      <bodymass lowerbound="20" dose_mult="40"/>
      <bodymass lowerbound="40" dose_mult="70"/>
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

The specific PK/PD drug description depends on the structural PK model for the drug, which can be chosen from one of three PK models (described below). 


The methodology required to simulate a one-compartment PK model, assuming instantaneous absorption, linear elimination and multiple doses (without lag time) is described in [Winter & Hastings (2011)](http://aac.asm.org/content/55/7/3380.full.pdf+html). 
The methodology required to simulate a one-compartment absorption-conversion PK model was described in [Kay & Hastings (2013)](http://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1003151). It allows for absorption of a drug from the gut at a user-defined rate, into the unconverted parent form in the serum where it is either eliminated (unconverted) or converted into an active metabolite form at a user-defined rate. The active metabolite is then eliminated at a user-defined rate.
The methodology required to simulate a three-compartment PK model with first-order absorption, linear elimination and multiple doses (without lag time) was described by [Bertrand & Mentré (2008)](http://www.facm.ucl.ac.be/cooperation/Vietnam/WBI-Vietnam-October-2011/Modelling/Monolix32_PKPD_library.pdf) (Equation 1.72). The equations were subsequently edited for inclusion into the OpenMalaria code ([edited equations](docs/pkpd3compeq.pdf) ).
Note a two-compartment PK model can be simulated by setting the inter-compartment clearance between the central and peripheral compartment two to zero. 


The option to choose which PK model to use for each drug was added in version 34 (previous versions include include a one-compartment PK model only). A drugs PK structure can now (i.e. v34+) be described using either a one-compartment PK model, a three-compartment PK model or a one compartment absorption-conversion PK model.
For definitions of the PK/PD parameters see the following [reference](schema-33#elt-drug).
Pharmacokinetic/pharmacodynamic (PK/PD) parameters for specific drugs can be found in the pharmacology library. 

#### General specification of PK parameters

In general, the PK parameters of a drug are specified within the <drug> element. Each <drug> element must contain one <PK> element.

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

where the PK parameters are:

|  XML element | Symbol | Name          |  Units | Description   | 
|:-------------|:-------|:------------- |:------ |:------------- |
| `<negligible_concentration>` |   | Concentration at which negligible | Concentration below which drug's effects are deemed negligible and can
be removed from simulation |             | 
| `<half_life>` |   | drug half-life |   | Time point at which half the initial concentration remains. Used to calculate elimination rate (which is: ln(2) / half_life).Alternatively, elimination rate can be specified via k
and m_exponent.
 |
| `<k>` | k  |  |  | Constant or distribution associated with elimination rate (k)   | Variable used to calculate the elimination rate λ, which is calculated as λ = k / (body_mass ^ m_exponent), where body_mass is the patient's weight in kg and m_exponent is
the next parameter. The basic form of decay is C(t) = C0 * exp(-λ*t). If sigma > 0, k is sampled per-human from the log-normal distribution: ln N( ln(mean) - σ^2 / 2, σ^2). Alternatively, elimination rate can be specified via half_life.
 |
| `<m_exponent>` | n  |  |  | Constant used to calculate the elimination rate λ. In the case of a conversion model, this is applied to *both* the elimination and the conversion rates.|   |
| `<k_a>` | n  | slope |  | Constant or distribution used for absorption rate  |   |
| `<vol_dist>` | n  | slope |  | Volume of Distribution   |   |
| `<compartment2>` | n  | slope |  | Volume of Distribution   |   |
| `<compartment3>` | n  | slope |  | Volume of Distribution   |   |
| `<vol_dist>` | n  | slope |  | Volume of Distribution   |   |





#### One-compartment PK model ####

A drug with a one-compartment PK model can be specified as follows:
```xml
<drug abbrev="MQ">
  <PD>
    <phenotype>
      <max_killing_rate>3.45</max_killing_rate>
      <IC50>0.5</IC50>
      <slope>5</slope>
    </phenotype>
  </PD>
  <PK>
    <negligible_concentration>0.005</negligible_concentration>
    <half_life>13.078</half_life>
    <vol_dist>20.8</vol_dist>
  </PK>
</drug>
```
For more information on individual parameters see the following [reference](schema-34#-pk).

The OpenMalaria [snippets library](https://github.com/SwissTPH/openmalaria.snippets/blob/b786952e652bb9cdbabb46e11ff5e773828ff0e6/v34/pkpd.xml) for one-compartment drugs includes parameters for artemether, artesunate, DHA, chloroquine, lumefrantrine, mefloquine and piperaquine.

Note, if using version 34 or later, artemether and artesunate should be simulated using the absorption-conversion PK model and piperaquine PK should be described using either a two or three-compartment PK model (details below).

#### One-compartment PK model with drug absorption and conversion ####

Drug absorption and conversion (to an active metabolite) can be incorporated into the one-compartment model by including PK/PD estimates for both the parent drug and active metabolite.

To model artemether (AR) with the active metabolite DHA, the PK element would have the following structure:

```xml
  <drug abbrev="DHA_AR">
    <PD> ... </PD>
    <PK>
      <k>44.15</k>
      <m_exponent>0.0</m_exponent>
      <vol_dist>15</vol_dist>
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
      <vol_dist>46.6</vol_dist>
    </PK>
  </drug>
```

#### Two or three-compartment PK models (v34 and later) ####

To describe a two or three-compartment PK model the `<PK>`element needs to include estimates of the drugs elimination rate parameter _k_ (see below) and the [_m_exponent_] (schema-34#elt-m_exponent).

Two new elements, `<compartment2>` and `<compartment3>`, are also required to describe the rate (per day) antimalarial drugs move between the PK compartments. They requires estimates of the exchange rate between the central and first peripheral compartment (_a12_ and _a21_) and/or between the central and second peripheral compartment (_a13_ and _a31_).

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
      <a12 mean="8.46242774566474" sigma="0"/>
      <a21 mean="3.3058064516129035" sigma="0"/>
    </compartment2>
  </PK>
</drug>
```

while a three-compartment PK model also requires:

```xml
<PK>
  <compartment3>
    <a13 mean="43.36156351791531" sigma="0"/>
    <a31 mean="3.8155414012738853" sigma="0"/>
  </compartment3>
</PK>
```

Note if the _sigma_ parameter is > 0, the parameter is sampled per-human from the log-normal distribution: ln N( ln(mean) - σ^2 / 2, σ^2).

The OpenMalaria [snippets library](https://github.com/SwissTPH/openmalaria.snippets/blob/b786952e652bb9cdbabb46e11ff5e773828ff0e6/v34/pkpd.xml) includes PK parameters for piperaquine when described using a two or three-compartment PK model.

#### Sampling parameters with an associated `sigma` parameter (v34+) ####
In versions 34 and later of OpenMalaria parameter variability per-human can be added to certain PK parameters using the `sigma` (_σ_) parameter. 

If `sigma` is present and greater than 0, the parameter is sampled per-human from the log-normal distribution: ln N( ln(mean) - σ^2 / 2, σ^2).

#### Sampling the elimination rate `k` (v34+) ####

In versions 34 and later of OpenMalaria it is possible to specify the elimination rate `k` instead of a half-life, and to enable sampling per-human of this parameter (when sigma>0):
```xml
<k mean="0.053" sigma="0"/>
```
Here, `mean` is the untransformed mean and `sigma` is the standard deviation passed to the log-normal sampler. To get an equivalent sample in R:
```
mean <- 0.053
sigma <- 0.1
mu <- log(mean) - sigma*sigma / 2
hist(rlnorm(10000, mu, sigma), breaks=300)
```

### PD models ###

The pharmacodynamic (PD) effects of drugs are captured by calculating drug killing factors (1 - parasite survival), which are applied at each time-step to determine how the parasite density at the next step depends on the drug concentration determined from the PK model.
In general, immunity impedes parasite growth via an immunity model external to the parasite growth model, and the survival factor calculated from the immunological model is multiplied by the drug survival factor to give an overall impact on parasite survival at each time step.

#### Combining drug factors from independent drugs ####

If multiple drugs act independently and simultaneously, each drug is tracked separately. In order to calculate a combined killing factor, the survival factor (one minus the killing factor) is calculated separately for each drug, then these are multiplied to give an overall killing factor.

#### Combining drug factors in the conversion model ####

The killing factor is calculated from the parent-metabolite conversion model by taking the maximum killing factor from each drug. 

Given factors `fP(t)` and `fM(t)` at time `t`, where a `P` suffix denotes the
parent drug and `M` the metabolite,

    fP(t) = (VP * cP(t) ^ nP) / (cP(t) ^ nP + KnP)
    fM(t) = (VM * cM(t) ^ nM) / (cM(t) ^ nM + KnM)

(where V is the max killing rate, c(t) the concentration and `Kn = IC50^n`).

OpenMalaria calculates the survival factor for some duration as:

    exp( -intg[ max(fP(t), fM(t)) ] )

this is slightly different from:

    exp( -max( intg[fP(t)], intg[fM(t)] ) )

(the version used by [Kay & Hastings (2013)](http://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1003151) but leads to very similar results and is presumably more computationally efficient because only one numerical integration is required. The duration over which this is calculated may be less than the length of a time step in **OpenMalaria** 

(in the case that drugs are medicated within the time step); in this case the derived factor is taken as the product
of the factors for each duration.

From the values for``fP(t)` and `fM(t)` it is evident that the metabolite's factor is usually dominant, however very early on the parent's factor is dominant.
Some examples (t values taken from the integration and measured in days):

    t: 0.5  fP: 9.20111e-16        fM: 6.45989e-09
    t: 0.025446     fP: 27.6       fM: 27.6
    t: 0.974554     fP: 2.75989e-41        fM: 9.48623e-30
    t: 0.129234     fP: 27.5905    fM: 27.5999
    t: 0.870766     fP: 1.05425e-35        fM: 3.55206e-25
    t: 0.297077     fP: 7.54448e-05        fM: 2.82587
    t: 0.702923     fP: 1.12215e-26        fM: 8.59868e-18
    t: 0.00427231   fP: 27.6       fM: 27.5976
    t: 0.995728     fP: 2.00495e-42        fM: 1.10585e-30
    t: 0.0675678    fP: 27.6       fM: 27.6
    t: 0.932432     fP: 5.08541e-39        fM: 6.81698e-28
    t: 0.206956     fP: 4.4491     fM: 27.549
    t: 0.793044     fP: 1.59612e-31        fM: 9.38058e-22
    t: 0.396108     fP: 3.56035e-10        fM: 0.000199352
    t: 0.603892     fP: 2.37787e-21        fM: 1.89258e-13
    t: 0.25 fP: 0.0256563  fM: 25.1034
    t: 0.012723     fP: 27.6       fM: 27.6
    t: 0.487277     fP: 4.44757e-15        fM: 2.30648e-08
    t: 0.0646172    fP: 27.6       fM: 27.6
    
    t: 0.0625       fP: 27.6       fM: 27.6
    t: 0.00318076   fP: 27.6       fM: 27.5833
    t: 0.121819     fP: 27.5962    fM: 27.6
    t: 0.0161543    fP: 27.6       fM: 27.6
    t: 0.108846     fP: 27.5992    fM: 27.6
    t: 0.0371347    fP: 27.6       fM: 27.6
    t: 0.0878653    fP: 27.5999    fM: 27.6
    t: 0.000534039  fP: 27.6       fM: 0.0809831
    t: 0.124466     fP: 27.5947    fM: 27.6
    t: 0.00844597   fP: 27.6       fM: 27.6
    t: 0.116554     fP: 27.598     fM: 27.6
    t: 0.0258695    fP: 27.6       fM: 27.6
    t: 0.0991305    fP: 27.5998    fM: 27.6
    t: 0.0495134    fP: 27.6       fM: 27.6
    t: 0.0754866    fP: 27.6       fM: 27.6

#### Specification of PD parameters

The PD parameters of a drug are specified within the `<drug>` element. Each `<drug>` element must contain one <PD> element, which in turn specifies one or more `<phenotype>` elements. In the simple case where spread of drug resistance is not being simulated, only a single `<phenotype>` element is needed.
(When spread of drug resistance is simulated the parasite locus involved in resistance must be indicated and there must be multiple phenotypes identifed by name with different PD parameters. `<restriction>` elements are then required to link the specific PD parameter set to the associated allele.) 

```xml
<PD [ locus=string ] >
<phenotype
  [ name=string ]
  >
IN THIS ORDER:
| ( <restriction ... /> )*
|   <max_killing_rate ... /> 
|   <IC50 ... /> 
|   <slope ... /> 
</phenotype>
</PD>
```

The other PD parameters, which are required, are:

|  XML element | Symbol | Name          |  Units | Description   | 
|:-------------|:-------|:------------- |:------ |:------------- |
| `<max_killing_rate>` | k1  | Maximum killing rate |   |             | 
| `<IC50>` | IC50  | IC50  |   | Drug concentration at which half the maximum killing rate is achieved |
| `<slope>` | n  | slope |  | Slope of effect curve   |   |

## Drug resistance ##

When explicit PK/PD modeling is implemented, the parasite population can be divided into [multiple genotypes](DrugResistanceGenotypes) with different drug resistance phenotypes, for modeling of the spread of drug resistance and its effects.
