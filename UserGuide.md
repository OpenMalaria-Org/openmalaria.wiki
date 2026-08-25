# Installing OpenMalaria

**Download [here](https://github.com/OpenMalaria-org/openmalaria/releases)**

Install the required dependencies:
```
# Ubuntu:
apt-get install build-essential git cmake libgsl-dev libxerces-c-dev xsdcxx

# Mac OS:
brew install git coreutils cmake gcc gsl xerces-c xsd

# Windows (Cygwin): included as .dlls in release folder
```

# Running the example scenario

Each **OpenMalaria** simulation is intended to reproduce malaria dynamics in single human population (from approximately village to district scale). This corresponds to a single scenario defined by one input file written in XML format.

An example scenario is provided in the release folder. This scenario uses sensible default parameters and also include an example intervention. This is a good starting point for more complex simulation scenarios.

You can try to run the example_scenario.xml right away:
```
./openMalaria -s example_scenario.xml --progress
```

If it does, congratulations! You have successfully installed OpenMalaria. If not, please [Contact us](#Contact).

Once the simulation is complete, you will see a new file named `output.txt`. This file represents model output, which can now be imported into Excel or another data viewer of your choice for analysis.

**For more information on output files, see [Monitoring](Monitoring).**

## OpenMalaria Versions and Schema

OpenMalaria's scenarios are described in an XML document, which must conform to the executable's XSD (Xml Schema Document) version. The schema document relevant to the current scenario (e.g. scenario_49.xsd) must be present in the working directory when running a scenario.

## Running scenarios via script files

**OpenMalaria** can be launched using a simple script file which is a list of commands used by the shell/command prompt. This makes it easier to run multiple simulations, with multiple scenarios.xml files.

For Windows, there is an example script called `run-example-scenario.bat` (make sure you enable explorer options to show file extension, and that it does actually end with `.bat`). For Unix / Linux / Cygwin, there is an example script called `run-example-scenario.sh`.

# Going forward

From now on, learn how to design your own simulations by reading the [Scenario Design](ScenarioDesign) page.

# Contact

[aurelien.cavelan@unibas.ch](aurelien.cavelan@unibas.ch)
[baxter.smith@thekids.org.au](baxter.smith@thekids.org.au)
