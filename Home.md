# NEWS OpenMalaria v48.0 has been released!

7th August 2025: **OpenMalaria v48.0**  has been released!
 
You can download it [here](https://github.com/OpenMalaria-org/openmalaria/releases/tag/schema-48.0)
 
Information about the changes can be found in the [Changelog](https://github.com/OpenMalaria-org/openmalaria/wiki/Changelog)
 
Three updates to functionality include
1. **Elimination** model updates
2. **Heterogenous intervention** coverage
3. Simplification for **XML specification**: you now don’t need to specify base model parameters, you can use a simplified XML structure with model name.
 
Please check out the [Example XML](https://github.com/OpenMalaria-org/openmalaria/blob/schema-48.0/util/example/example_scenario.xml) and details for updating existing XML to be compatible with v48 [here](https://github.com/OpenMalaria-org/openmalaria/wiki/SchemaUpdateGuide) 

# OpenMalaria #

Welcome to the **OpenMalaria** wiki on GitHub.

**OpenMalaria** is an open-source C++ program for simulating malaria epidemiology and the impacts on that epidemiology of interventions against malaria.  OpenMalaria is a microsimulation, individual-based model of _Plasmodium falciparum_ malaria in humans, developed initially for simulating malaria vaccines. The models have been extended to include simulation of the dynamics of malaria in the mosquito vector and capture the delivery and impact of many malaria interventions (including for example, treatment, chemoprevention, and vector control). These models simulate the dynamics of malaria parasitaemia in the course of an infection, of transmission, of immunity, and of the processes leading to illness and death. The system is set up to simulate malaria in village, or district size human populations. **OpenMalaria** is now meant to be run as stand-alone program.

This wiki details the model components required to capture the transmission of malaria, the processes leading to malaria disease and the action of interventions.

## Code ##

The core program is written in C++ with a [GNU GPL 2 licence](http://www.gnu.org/licenses/old-licenses/gpl-2.0.html). To run this program a configuration file written in [Extensible Markup Language (XML)](http://en.wikipedia.org/wiki/XML) is also needed.

## Team ##

Development of **OpenMalaria**  is lead by two modelling teams: 
1. The [Global Disease Modelling Team](https://www.thekids.org.au/our-research/early-environment/infection-and-vaccines/global-disease-modelling/) at [The Kids Research Institute Australia](https://www.thekids.org.au) / University of Western Australia 
2. The [Disease Modelling Unit](https://www.swisstph.ch/en/about/eph/disease-modelling/) of Swiss Tropical and Public Health Institute (Swiss TPH) 

along with the [SciCORE Center for Scientific Computing, University of Basel](https://scicore.unibas.ch). 

The development team in the past also includes collaborators from the [Liverpool School of Tropical Medicine](http://www.lstmed.ac.uk). 

Financial support is from the [Bill & Melinda Gates Foundation](http://www.gatesfoundation.org/Pages/home.aspx).

# Getting Started #

**Disclaimer:** the recommended way to use the **OpenMalaria** software is via command-line and automated scripts. At this time, there is no officially supported GUI for **OpenMalaria**.

There is a [**User Guide**](UserGuide) to help you downloading, installing, and running **OpenMalaria**.

A glossary of useful terms related to **OpenMalaria** can be found [here](Terminology)

Selected publications can be found [here](References).

## Offline Documentation ##

In case you wish to have access to the documentation on this wiki without an internet connection, you can clone this repository:

`git clone https://github.com/OpenMalaria-org/openmalaria.wiki.git`

If you want to be able to change wiki pages with git you need to clone the wiki via `git clone git@github.com:OpenMalaria-org/openmalaria.wiki.git` and provide an SSH-key in your user options.

# Applications of **OpenMalaria** #

The [original models](https://www.ajtmh.org/view/journals/tpmd/75/2_suppl/tpmd.75.issue-2_suppl.xml) were designed for simulating the impact of interventions acting on humans (for example, chemotherapy, or vaccines).  **OpenMalaria** has subsequently been extended to include simulation of the dynamics of malaria in the mosquito vector, and of interventions that act on mosquitoes.  It also offers alternative model structures for many of the components of the human models. The models allow for variations among humans in their exposure to mosquitoes, and in their responses to the parasite.

## Simulation of current malariological situations ##

**OpenMalaria** provides a way of relating different malaria indicators, such as prevalence, inoculation rates, clinical incidence, and mortality. Simulations of _status quo_ malaria situations can be used to estimate parameters that have not been measured from field data.  For instance, models can be used to predict mortality rates from entomological data. Such simulations are also useful for validating the relationships in models, and for improving their calibration to data.

## Prediction of epidemiological impacts of interventions ##

Prediction of epidemiological impacts of interventions is used to:
  * analyze novel interventions to inform the development of target product profiles
  * analyze the effects of different deployment strategies for existing interventions
  * analysis of the potential effects for new interventions or planned malaria control programs.

## Economic (cost-effectiveness) analyses ##

The outputs from predictive simulations can be linked to cost data from endemic countries to analyze the economics of malaria interventions.

## Uncertainty analysis ##

The value of a point estimate is greatly enhanced when the variability associated with that point estimate is also available. The project analyzes different components of uncertainty associated with sets of model predictions, considering stochastic uncertainty, parameter uncertainty, and model uncertainty.

A guide on how to apply **OpenMalaria** to field sites can be found [here](ApplicationtoFieldSites).
