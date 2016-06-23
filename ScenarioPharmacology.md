# Treatment schedules and PK/PD parameterisations #

This page describes how treatment schedules and antimalarial drug pharmacokinetic/pharmacodynamic (PK/PD) parameters are defined in OpenMalaria. The OpenMalaria code can be found in the `<pharmacology>` element

## Pharmacology ##

The `<pharmacology>` element specifies drug schedules, dosage data, and pharmacokinetic parameters. 

It has the following structure:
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

## Drug treatment schedules and dosages ##

Treatment via the PK/PD model involves using a **`treatPKPD`** element something like the following:
 
```xml
<treatPKPD schedule="CQ_3_dose" dosage="CQ"/>
```

Patients treated via a `treatPKPD` element must have a schedule and a dosage table (`dosages`) specified by name. Drugs are administered according to the schedule, except when the dosage table modifies the quantity of drug given.

### Treatment schedules ###

The schedule determines which drugs are administered and when; for example "CQ\_3\_dose" may specify three daily administrations of CQ. Poor drug quality and poor adherence may be modelled indirectly by using a dosage table with lower than expected quantities of active ingredient and using a schedule which misses certain doses.

A schedule uses drug, time and "mg" triplets to specify doses. The "mg" value is usually not the total amount of drug given; this is determined in conjunction with a dosage table (the "mg" value may be multiplied, e.g. 1 pill for an infant and 4 for an adult, or multiplied directly by the patient's mass in kg).
```xml
      <medicate drug="CQ" hour="0" mg="10"/>
      <medicate drug="CQ" hour="24" mg="10"/>
```

It is also possible to delay all doses (by some number of hours) without creating a new schedule:
```xml
<treatPKPD schedule="AL_treat" dosage="AL_dosages" delay_h="84"/>
```

### Treatment dosages ###

Doses can be calculated in one of three ways:

1.  According to age. In this case the `mg` specified in the schedule is a base amount (e.g. one pill or 1/4 pill) and is multiplied according to the relevant age group from the table, e.g. 2: `<age lowerbound="5" dose_mult="2"/>` (`lowerbound` is an age in years; multiple `age` elements should be used).
2.  According to weight (mass) in kg. This is the same as for age, except that `lowerbound` is now a mass in kg and `age` is replaced with `bodymass`: `<bodymass lowerbound="20" dose_mult="3"/>`.  Weight (mass) is computed using a [function mapping mass onto age in a piece-wise linear manner](ModelTransmission#host-weight-and-availability-to-mosquitoes). (This function does not allow for any variation between hosts or between samples).
3.  In terms of mg active ingredient per kg body mass (versions 34 and later). In this case a single `multiply` element is used: `<multiply by="kg"/>` and the `mg` specified in the schedule is mg/kg.

For example, the code below configures one schedule of three doses over three days (using a base amount of active ingredient) and a dosage table multiplying the base quantities in the schedule to get a final quantity (based on body mass in this case, but optionally based on age):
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

Dosage tables can use age instead of body mass:
```xml
<dosages name="standard_dosages">
  <age lowerbound="0" dose_mult="5"/>
  <age lowerbound="2" dose_mult="20"/>
  <age lowerbound="6" dose_mult="60"/>
</dosages>
```

Alternatively, it is possible (v34+) to multiply directly by body-mass (thus making the dose specified in "mg" to be mg/kg):
```xml
<dosages name="perkilo">
  <multiply by="kg"/>
</dosages>
```

## Drug PK/PD parameterisations ##

The specific PK/PD drug description depends on the drugs structural PK model.

The option to choose which PK model to use for each drug was added in version 34 (previous versions include include a one-compartment PK model only). A drugs PK structure can now (i.e. v34+) be described using either a one-compartment PK model, a three-compartment PK model or a one compartment absorption-conversion PK model.

For more information on the PK model methodology see [antimalarial drug modelling](ModelDrug) or for definitions of the PK/PD parameters see the following [reference](schema-33#elt-drug).

#### Description of a one-compartment PK model ####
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

#### Description of a one-compartment PK model including drug absorption and conversion ####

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

Drug factor calculation for conversion model (and multiple independent drugs)
===========

This describes how drug killing/survival factors are handled in OpenMalaria.


#### Combining drug factors from independent drugs ####

If multiple drug act independently and simultaneously, each drug is tracked separately. In order to calculate a combined killing factor, the survival factor (one minus the killing factor) is calculated separately for each drug, then these are multiplied to give an overall killing factor.

Where immunity impedes parasite growth via an immunity model external to the parasite growth model, a survival factor is calculated and multiplied with the drug survival factor.


Combining factors from the conversion model
--------------

The killing factor is calculated from the parent-metabolite
conversion model by taking the maximum killing factor from each drug. 

Given factors `fP(t)` and `fM(t)` at time `t`, where a `P` suffix denotes the
parent drug and `M` the metabolite,

    fP(t) = (VP * cP(t) ^ nP) / (cP(t) ^ nP + KnP)
    fM(t) = (VM * cM(t) ^ nM) / (cM(t) ^ nM + KnM)

(where V is the max killing rate, c(t) the concentration and `Kn = IC50^n`).

OpenMalaria calculates the survival factor for some duration as:

    exp( -intg[ max(fP(t), fM(t)) ] )

this is slightly different from:

    exp( -max( intg[fP(t)], intg[fC(t)] ) )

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


#### Description of a two- or three-compartment PK model ####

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

In versions 34 and later of OpenMalaria it will be possible to specify the elimination rate `k` instead of a half-life, and to enable sampling per-human of this parameter (when sigma>0):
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
