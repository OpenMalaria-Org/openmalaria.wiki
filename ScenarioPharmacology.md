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

For more information on the PK model methodology see [antimalarial drug modelling](ModelDrug) or for definitions of the PK/PD parameters see the following [reference](GeneratedSchema33Doc#elt-drug).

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
For more information on individual parameters see the following [reference](GeneratedSchema34Doc#-pk).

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



#### Description of a two- or three-compartment PK model ####

To describe a two or three-compartment PK model the `<PK>`element needs to include estimates of the drugs elimination rate parameter _k_ (see below) and the [_m_exponent_] (GeneratedSchema34Doc#elt-m_exponent).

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
