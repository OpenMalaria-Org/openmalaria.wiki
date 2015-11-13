# Running **OpenMalaria** #

Each **OpenMalaria** simulation is intended to reproduce malaria dynamics in single human population (from approximately village to district scale). This corresponds to a single scenario defined by one input file [written in XML](ScenarioXML). There are several methods for running these simulations:

  * as a [stand-alone program](SetupOverview), capable of simulating a few hand-crafted scenarios and producing results analyzable with spread-sheets or simple scripts.

Users with login credentials can also run **OpenMalaria** via:

  * the [OpenMalaria Basic User Interface](https://ci.vecnet.org/ts_om/) (on the [Vector-Borne Disease Network (VecNet)](https://www.vecnet.org/) website).

  * the [OpenMalaria Portal](https://vecnet1.jcu.edu.au/)

These are GUI-driven experiment designer and job submission systems, capable of deploying simulations to different computer resources (They are at varying stages of development).  Usually, users will need to 
run many distinct simulations to compare the effects of changes in model structure or Parameters, and hence to run [simulation experiments](ExperimentDesign) comprising many _scenarios_

  * Large numbers of simulations can be run on computer clusters or via the [BOINC](http://boinc.berkeley.edu/) volunteer computing platform http://www.malariacontrol.net/, using a semi-automated experiment design and analysis platform, capable of handling entire experiments of 10000-100000 scenarios.  If you would like to help the project by offering down-time on your computer to run simulations, join us at [malariacontrol.net](http://www.malariacontrol.net).

## OpenMalaria Versions and Schema ##

OpenMalaria's scenarios are described in an XML document, which must conform to the executable's XSD (Xml Schema Document) version (as of recently running OpenMalaria with the --version command-line option will print the current schema version together with the oldest version which would potentially be compatible). In any case, the schema document relevant to the current scenario (e.g. scenario_23.xsd) must be present, usually in the working directory, when running a scenario.

Usually new schema versions introduce new features, and in some cases no changes (other than increasing the version number) are needed when updating scenarios to a later schema version, while in other cases further changes are necessary. In any case, scenarios can be updated with the SchemaTranslator tool.

# Code #

The core program is written in C++ with a [GNU GPL 2 licence](http://www.gnu.org/licenses/old-licenses/gpl-2.0.html). To run this program a configuration file written in [Extensible Markup Language (XML)](http://en.wikipedia.org/wiki/XML) is also needed.

The status of **OpenMalaria** software development is summarized on [ohlo.net](https://www.ohloh.net/p/openmalaria).  The source code is stored as part of the github [repository](https://github.com/SwissTPH/openmalaria/). Instructions for compiling the code from source can be found on [this wiki](BuildSystem).
