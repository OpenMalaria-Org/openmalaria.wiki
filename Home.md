# OpenMalaria #

Welcome to the **OpenMalaria** wiki on GitHub.

**OpenMalaria** is an open source C++ program for simulating malaria epidemiology and the impacts on that epidemiology of interventions against malaria.  It is based on microsimulations of _Plasmodium falciparum_ malaria in humans, originally developed for simulating malaria vaccines and described
[here](http://www.ajtmh.org/content/75/2_suppl). These models simulate the dynamics of malaria parasitaemia in the course of an infection, of transmission, of immunity, and of the processes leading to illness and death. The system is set up to simulate malaria in village, or district size human populations. **OpenMalaria** is used by malariacontrol.net (http://www.malariacontrol.net/) which is a platform for comparing, fitting, and evaluating different malaria models, to ensure that the models reproduce patterns of infection and disease observed in the field in malaria-endemic areas.

This wiki details the model components required to capture the transmission of malaria, the processes leading to malaria disease and the action of interventions. These are also described (in more detail) in various [publications](References).

The [original models](http://www.ajtmh.org/content/75/2_suppl) were designed for simulating the impact of interventions acting on humans(for example, chemotherapy, or vaccines).  **OpenMalaria** has subsequently been extended to include simulation of the dynamics of malaria in the mosquito vector, and of interventions that act on mosquitoes.  It also offers alternative model structures for many of the components of the human models. The models allow for variations among humans in their exposure to mosquitoes, and in their responses to the parasite.

For public discussion, please use the [OpenMalaria](http://groups.google.com/group/openmalaria) google group.   A glossary of useful terms related to OpenMalaria can be found [here](Terminology)


## References and further information ##

The project publishes descriptions of the models and their use in the scientific literature (mostly open access).  Selected publications can be found [here](References).

Three introductory PowerPoint presentations providing an idea of some of the capabilities of **OpenMalaria** are: [1](docs/1. Intro to OpenMalaria_1day_key attributes.pptx), [2](docs/2. Intro to OpenMalaria_1day_drug interventions.pptx), [3](docs/3. Intro to OpenMalaria_1day_vector interventions.pptx).

# Applications #

The main applications of **OpenMalaria** are:

## Simulation of current malariological situations ##

Simulations of _status quo_ malaria situations can be used to estimate parameters that have not been measured from field data.  For instance, models can be used to predict mortality rates from entomological data. Such simulations are also useful for validating the underlying models.

## Prediction of epidemiological impacts of interventions ##

Prediction of epidemiological impacts of interventions is used to:

  * analyze novel interventions to inform the development of target product profiles

  * analyze the effects of different deployment strategies for existing interventions

  * analysis the potential effects for new interventions or planned malaria control programs.

**OpenMalaria** can be used to simulate malaria intervention programs in specific field sites, and a guide on how to do this can be found [here](Instructions).


## Economic (cost-effectiveness) analyses ##

The outputs from predictive simulations can be linked to cost data from endemic countries to analyze the economics of malaria interventions.

## Uncertainty analysis ##

The value of a point estimate is greatly enhanced when the variability associated with that point estimate is also available. The project analyzes different components of uncertainty associated with sets of model predictions, considering stochastic uncertainty, parameter uncertainty, and model uncertainty.

# Running **OpenMalaria** #

Each **OpenMalaria** simulation is intended to reproduce malaria dynamics in single human population (from approximately village to district scale). This corresponds to a single scenario defined by one input file [written in XML](ScenarioXML). There are several methods for running these simulations:

  * as a [stand-alone program](SetupOverview), capable of simulating a few hand-crafted scenarios and producing results analyzable with spread-sheets or simple scripts.

Users with login credentials can also run **OpenMalaria** via:

  * the [OpenMalaria Basic User Interface](https://ci.vecnet.org/ts_om/) (on the [Vector-Borne Disease Network (VecNet)](https://www.vecnet.org/) website).

  * the [OpenMalaria Portal](https://vecnet1.jcu.edu.au/)

These are GUI-driven experiment designer and job submission systems, capable of deploying simulations to different computer resources (They are at varying stages of development).  Usually, users will need to 
run many distinct simulations to compare the effects of changes in model structure or Parameters, and hence to run [simulation experiments](ExperimentDesign) comprising many _scenarios_

  * Large numbers of simulations can be run on computer clusters or via the [BOINC](http://boinc.berkeley.edu/) volunteer computing platform http://www.malariacontrol.net/, using a semi-automated experiment design and analysis platform, capable of handling entire experiments of 10000-100000 scenarios.  If you would like to help the project by offering down-time on your computer to run simulations, join us at [malariacontrol.net](http://www.malariacontrol.net).

# Code #

The core program is written in C++ with a [GNU GPL 2 licence](http://www.gnu.org/licenses/old-licenses/gpl-2.0.html). To run this program a configuration file written in [Extensible Markup Language (XML)](http://en.wikipedia.org/wiki/XML) is also needed.

The status of **OpenMalaria** software development is summarized on [ohlo.net](https://www.ohloh.net/p/openmalaria).  The source code is stored as part of the github [repository](https://github.com/SwissTPH/openmalaria/). Instructions for compiling the code from source can be found on [this wiki](BuildSystem).

# Team #

The **OpenMalaria** development team includes staff of the [Swiss Tropical and Public Health Institute (Swiss TPH)](http://www.swisstph.ch/en/about-us/departments/epidemiology-and-public-health-eph/health-systems-research-and-dynamical-modelling/dynamical-modelling.html), and the [Liverpool School of Tropical Medicine](http://www.lstmliverpool.ac.uk).  Financial support is from the [Bill & Melinda Gates Foundation](http://www.gatesfoundation.org/Pages/home.aspx)

# Offline Documentation #

In case you wish to have access to the documentation on this wiki without an internet connection, you can clone this repository:

`git clone https://github.com/SwissTPH/openmalaria.wiki.git`

If you want to be able to change wiki pages with git you need to clone the wiki via `git clone git@github.com:SwissTPH/openmalaria.wiki.git` and provide an SSH-key in your user options.