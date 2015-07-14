# Models of natural history of malaria in humans #

**OpenMalaria** is a platform supporting multiple ways of modeling the behaviour of malaria in humans the absence of interventions.  These model variants are specified in the `model` element of the XML and offer:  

1. different algorithms for simulating how exposure (measured by the Entomological Inoculation Rate(EIR)) [is translated into infections of humans](ModelWithinHost#infection-of-humans).  The way in which the EIR is specified is described [here](ScenarioTransmission)).
1. different ways of modeling parasite densities, and how they evolve over time in infected humans, described [here](ModelWithinHost#within-host-models).

The [original model variant](http://www.ajtmh.org/content/75/2_suppl) uses 5-day time steps. There is also a [set of alternative models](http://journals.plos.org/plosmedicine/article?id=10.1371/journal.pmed.1001157), also using 5-day time steps. Several model variants with 1-day time steps have also been developed.

Each model variant has a unique model structure.  It is challenging to parameterise this with appropriate values for each of the quantitities that needs to be specified, so users are recommended to download pre-parameterised XML encoding predefined parameterisations of each variant, from the (snippet library)   
[https://github.com/SwissTPH/openmalaria.snippets/tree/master/v33/models%205-day].

# Infection of humans #

In all cases, the number of infections introduced is sampled from a Poisson Distribution.
Model variants may differ in how exposure (measured by the Entomological Inoculation Rate) is translated into simulated of infections of the human host. 
Implemented variants are:
  * InfectionIncidenceModel (the default): [Smith et al, 2006](http://www.ajtmh.org/cgi/content/abstract/75/2_suppl/11)
  * HeterogeneityWorkaroundII: emulates some old behaviour
  * NegBinomMAII: Infections introduced by mass action. Baseline availability of humans is sampled from a gamma distribution.
  * LogNormalMAII: Infections introduced by mass action with log normal variation in human availability.

There are also two model variants for the susceptibility of humans (proportion of bites from sporozoite positive mosquitoes resulting in infection):
  * Equation (7) of [Smith et al, 2006](http://www.ajtmh.org/cgi/content/abstract/75/2_suppl/11).
  * Fixed at 0.702; this is computed as 0.19 (the value S from a neg bin mass action model fitted to Saradidi data, divided by 0.302 (the ratio of body surface area in a 0.5-6 year old child (as per Saradidi) to adult).

The `InfectionIncidenceModel` translates the EIR at each time step into simulated infections in specific hosts and is described here.


# Within-host models #

The within-host models calculate parasite densities and infectiousness of human hosts. Within the OpenMalaria code, these reside within a set of classes within the `Host` namespace.

The within-host models cover the following steps in the parasite life-cycle:

  * [The incidence of blood stage infection as a function of the exposure to infective bites from mosquitoes (entomological inoculation rate)](http://www.plosmedicine.org/article/fetchSingleRepresentation.action?uri=info:doi/10.1371/journal.pmed.1001157.s009).  To allow for liver and pre-patent stages: blood-stage infection modelling is delayed by so many time-steps after infection to account for the pre-patent delay (see [latentp parameter](XmlScenario#parameters)).
  * Asexual blood stage models: these are what we usually mean by "infection" models (see below).
  * Acquired natural immunity: in the [Maire et al (2006)](http://www.ncbi.nlm.nih.gov/pubmed/16931812) within-host models the effect of acquired immunity is to directly reduce the parasite density.  Within the other within-host models, acquired immunity reduces the merozoite survival factor.  In either case the effect depends on the history of previous infections. Most code is in the `Infection` and `WithinHostModel` base classes.
  * Sexual stage (gametocyte) model: [Ross et al, 2006](http://www.ncbi.nlm.nih.gov/pubmed/16931813) This uses the results of a statistical model for the relationship between asexual parasite densities of _Plasmodium falciparum_ and the infectivity of the host to mosquitoes, fitted to malariatherapy data. The model takes into account the delay between asexual parasitemia and infectivity resulting from the time course of gametocytemia, by making transmission depend on the asexual parasite density between 10 and 20 days earlier. It also allows for the need for the blood meal to contain gametocytes of both sexes if infection is to take place.

In some way the [drug models](ModelDrug) could also be considered within-host models, though in the code they come under the `PkPd` directory and namespace.

## Asexual infection models ##

Currently implemented models are:
  1. [Maire et al (2006)](http://www.ncbi.nlm.nih.gov/pubmed/16931812) (implemented in the `DescriptiveInfection` class).  This model takes, as a representation of a malaria infection in a naive human, a statistical description of the parasite densities over time during a malariatherapy infection, with stochastic noise added independently at each time point.  Acquired immunity, due to previous exposure, is assumed to reduce these parasite densities.  This model uses discrete 5-day time-steps.
  2. (As-yet no publication; implemented in the `EmpiricalInfection` class). This is a model of _Plasmodium falciparum_ asexual parasite densities based on an autoregressive time-series model to fitted to malariatherapy data using a Bayesian simulation-based algorithm. The fitting algorithm immediately suggests a corresponding prediction method that provides stochastic predictions of parasite density profiles, and a natural approach for incorporating effects on parasite multiplication of blood stage vaccines and of sub-therapeutic drug concentrations. This model uses discrete 1-day time-steps.
  3. [Molineaux et al (2001)](http://journals.cambridge.org/action/displayAbstract?aid=76599) (implemented in the   `MolineauxInfection` class).  This is a mass action model of _Plasmodium falciparum_ asexual parasite densities fitted to malariatherapy data.  In incorporates (i) intra-clonal antigenic variation, (ii) large variations of the variants' baseline growth rate, depending on both variant and case, (iii) innate autoregulation of the asexual parasite density, variable among cases, (iv) acquired variant-specific immunity and (v) acquired variant-transcending immunity, variable among cases.  The published model uses a discrete time-step of 2 days.  The **OpenMalaria** implementation adapts this to a 1-day time-step by interpolating the parasite multiplication rate. Drug-, vaccine-, and natural immune effects of previous exposure are represented by further modifying the parasite multiplication rates.
