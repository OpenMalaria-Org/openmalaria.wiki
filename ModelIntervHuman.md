This is a parking space for pre Version 32 Intervention documentation

### MDA (versions <= 32) ###

The following is applicable to 5-day and 1-day time step models, up to schema version 32.
From version 33 onwards MDA is simulated using `<screen>` and `<treatSimple>` (or `<treatPKPD>`) sub-elements of `<component>`.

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

From Schema Version 32, this is implemented using the same approach as mass drug administration interventions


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

