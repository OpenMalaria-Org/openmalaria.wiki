# OpenMalaria #

Welcome to the **OpenMalaria** wiki on GitHub.

**OpenMalaria** is an open source C++ program for simulating malaria epidemiology and the impacts on that epidemiology of interventions against malaria.  It is based on microsimulations of _Plasmodium falciparum_ malaria in humans, originally developed for simulating malaria vaccines and described
[here](http://www.ajtmh.org/content/75/2_suppl). These models simulate the dynamics of malaria parasitaemia in the course of an infection, of transmission, of immunity, and of the processes leading to illness and death. The system is set up to simulate malaria in village, or district size human populations.  **OpenMalaria** can be run as a stand-alone program or via various interfaces as described [here](SimulationOptions).

This wiki details the model components required to capture the transmission of malaria, the processes leading to malaria disease and the action of interventions.

# Getting Started #

[**OpenMalaria How-To**](OpenMalaria-How-To) - An easy guide to downloading and installing OpenMalaria, and running your first scenario.


### Additional information ###

A glossary of useful terms related to **OpenMalaria** can be found [here](Terminology)

Selected publications can be found [here](References).

Three introductory PowerPoint presentations providing an idea of some of the capabilities of **OpenMalaria** are: [Key Attributes](docs/1.-Intro-to-OpenMalaria_1day_key-attributes.pptx), [Drug Interventions](docs/2.-Intro-to-OpenMalaria_1day_drug-interventions.pptx), [Vector Interventions](docs/3.-Intro-to-OpenMalaria_1day_vector-interventions.pptx).

[Applications of OpenMalaria](Applications)

[Advanced Installation Guide](Installation)

[Download OpenMalaria](https://github.com/SwissTPH/openmalaria/releases/latest)

[Detailed Instructions for Running OpenMalaria](Running-OpenMalaria)


## Team ##

The **OpenMalaria** development team includes staff of the [Swiss Tropical and Public Health Institute (Swiss TPH)](https://www.swisstph.ch/en/about/eph/infectious-disease-modelling/), [SciCORE Center for Scientific Computing], University of Basel (https://scicore.unibas.ch), and the [Liverpool School of Tropical Medicine](http://www.lstmliverpool.ac.uk). Financial support is from the [Bill & Melinda Gates Foundation](http://www.gatesfoundation.org/Pages/home.aspx)

## Offline Documentation ##

In case you wish to have access to the documentation on this wiki without an internet connection, you can clone this repository:

`git clone https://github.com/SwissTPH/openmalaria.wiki.git`

If you want to be able to change wiki pages with git you need to clone the wiki via `git clone git@github.com:SwissTPH/openmalaria.wiki.git` and provide an SSH-key in your user options.