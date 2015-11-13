There are several methods for running these simulations:

  * as a [stand-alone program](SetupOverview), capable of simulating a few hand-crafted scenarios and producing results analyzable with spread-sheets or simple scripts.

Users with login credentials can also run **OpenMalaria** via:

  * the [OpenMalaria Basic User Interface](https://ci.vecnet.org/ts_om/) (on the [Vector-Borne Disease Network (VecNet)](https://www.vecnet.org/) website).

  * the [OpenMalaria Portal](https://vecnet1.jcu.edu.au/)

  * An alternative (under development) is to run **OpenMalaria** within the [VecNet Transmission Simulator] (https://ci.vecnet.org/ts/).

These are GUI-driven experiment designer and job submission systems, capable of deploying simulations to different computer resources (They are at varying stages of development).  Usually, users will need to 
run many distinct simulations to compare the effects of changes in model structure or Parameters, and hence to run [simulation experiments](ExperimentDesign) comprising many _scenarios_

  * Large numbers of simulations can be run on computer clusters or via the [BOINC](http://boinc.berkeley.edu/) volunteer computing platform http://www.malariacontrol.net/, using a semi-automated experiment design and analysis platform, capable of handling entire experiments of 10000-100000 scenarios.  If you would like to help the project by offering down-time on your computer to run simulations, join us at [malariacontrol.net](http://www.malariacontrol.net).

 * A further alternative for Windows or Linux users may be to install the compiled tool and the GUI [OpenMalariaTools](openmalariaTools). **However this is not being maintained and we cannot guarantee that it will work**.  This includes facilities for updating configuration files and running small simulation experiments comprising multiple scenarios.  The [UtilsRunning](UtilsRunning) page also explains how to continue once you have installed **OpenMalaria** and to test small numbers of scenarios via the GUI. 

  * We can, upon request, create packages with binaries of the **OpenMalaria** simulator and a few examples for win32/OS X/linux 32/64-bit platforms. Mac users are invited to follow the build instructions for their operating system. Please ask us for more information if none of the links above provide what you need.

# Contributing to **OpenMalaria** development #

  * If you want to join the development effort, you can find the source code [here](Code#source-code).
  * To build the OpenMalaria executable from source, go [here](BuildSystem)

## Resources ##

  * [XML snippet library](snippets)
  * [Monitoring measures](XmlMonitoring)

Schema (XSD) files are also available. Files with names like `scenario_32.xsd` are the complete schema for some version while files like `scenario.xsd`, `demography.xsd` contain the latest version in multiple parts.

  * [Schema v30](https://github.com/SwissTPH/openmalaria/tree/schema-30.4/schema)
  * [Schema v32](https://github.com/SwissTPH/openmalaria/tree/schema-32/schema)
  * [Schema latest code (development version)](https://github.com/SwissTPH/openmalaria/tree/develop/schema)

REVIEW {
### Schema translator ### 

A scenario updater tool, SchemaTranslator, is integrated into OpenMalariaTools and used automatically when running old scenario files. [more ... ](XmlUpdateScenario)}

REVIEW {
### Experiment creator ###

The experiment creator tool is designed to produce a full set of XML files for an experiment from a set of sweeps (factors) each with one or more arms (values). [more ... ](ExperimentDesign)}

## Troubleshooting ##

Still have problems? We want to know! Send us an e-mail, or, better yet open an [issue](https://github.com/SwissTPH/openmalaria/issues/new?title=Installation+issues+__INSERT_ERROR_HERE_IF_ANY__). However you contact us, please include a copy of the error message that is generated.
