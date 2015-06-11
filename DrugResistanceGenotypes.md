### Drug resistance in success/failure models ###

With the simple success/failure models in which drug treatment either clears all infections in the host  or does nothing (the treatSimple  option in the health system / intervention component) drug resistance can be included by reducing the probability that treatment is effective.  This does not allow for the effects of drug pressure on the level of resistance.  

### Multiple genotypes ###

With the options for modeling [explicit pharmacokinetics and pharmacodynamics] (https://github.com/SwissTPH/openmalaria/wiki/ModelDrug), multiple drug resistance genotypes can be simulated (though *OpenMalaria* does not currently simulate mutation or genetic exchange so it cannot be used to model the origins of new resistance genotypes/phenotypes). Application this functionality requires that multiple genotypes should be declared (with each assigned initial frequencies in the parasite population and relative fitness in the absence of drug pressure); the corresponding phenotypes (i.e. pharmacodynammics) specified, and the outcomes monitored (as below):  

#### Declaration of multiple parasite genotypes ####

Genotypes are specified in the [parasiteGenetics element](https://github.com/SwissTPH/openmalaria/wiki/GeneratedSchema33Doc#elt-parasiteGenetics), which in turn is part of the [drug element](https://github.com/SwissTPH/openmalaria/wiki/GeneratedSchema33Doc#elt-drug).  

An example:

```xml
  <parasiteGenetics samplingMode="tracking">
    <locus name="mdr">
      <allele name="sensitive" initialFrequency="0.5" fitness="1.00"/>
      <allele name="resistant" initialFrequency="0.45" fitness="0.99"/>
      <allele name="highly resistant" initialFrequency="0.05" fitness="0.95"/>
    </locus>
  </parasiteGenetics>
```
The "initialFrequency" values must sum to one (if they don't, an error message is displayed requesting the sum of the initial probabilities of alleles equals 1).
The "fitness" multiplies the within-host multiplication rate of the parasites, so that in the absence of drug pressure, genotypes with a high fitness outcompete the resistant genotypes (can the fitness of sensitives be >1)?   

#### Assignment of drug resistance phenotypes ####

Each set of PD parameters is labelled a ["phenotype"](https://github.com/SwissTPH/openmalaria/wiki/GeneratedSchema33Doc#elt-phenotype). When there are multiple phenotypes, each phenotype must specify how genotypes are mapped to the phenotype via ["restriction"](https://github.com/SwissTPH/openmalaria/wiki/GeneratedSchema33Doc#elt-restriction) elements, i.e. the "restriction" specifies to which allele of which locus the specified pharmacodynamics apply.  The "restriction" elements are part of the "drug" specification:

An example:
```xml
<drug abbrev="CQ">
  <PD>
    <!-- three alleles match those described above -->
    <phenotype name="sensitive">
      <restriction onLocus="mdr" toAllele="sensitive"/>
      <max_killing_rate>3.45</max_killing_rate>
      <IC50>0.02</IC50>
      <slope>1.6</slope>
    </phenotype>
    <phenotype name="resistant">
      <restriction onLocus="mdr" toAllele="resistant"/>
      <max_killing_rate>3.45</max_killing_rate>
      <IC50>0.04</IC50>
      <slope>1.6</slope>
    </phenotype>
    <phenotype name="highly resistant">
      <restriction onLocus="mdr" toAllele="highly resistant"/>
      <max_killing_rate>3.45</max_killing_rate>
      <IC50>0.08</IC50>
      <slope>1.6</slope>
    </phenotype>
  </PD>
  <PK>
    <negligible_concentration>0.00036</negligible_concentration>
    <half_life>30.006</half_life>
    <vol_dist>300</vol_dist>
  </PK>
</drug>
```

#### Monitoring of the dynamics of drug resistance ####

To monitor the effects on parasite gene frequencies and parasite load, the number of hosts positive for each genotype and the sum of the logarithm of the corresponding parasite densities can be recorded in simulated surveys.
