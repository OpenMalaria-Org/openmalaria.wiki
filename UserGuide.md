# Installing OpenMalaria

### Download [here](https://github.com/OpenMalaria-org/openmalaria/releases)

Install the required dependencies:
```
# Ubuntu:
apt-get install build-essential git cmake libgsl-dev libxerces-c-dev xsdcxx

# macOS:
brew install git coreutils cmake gcc gsl xerces-c xsd

# Windows (Cygwin): included as .dlls in release folder (nothing to do, skip to next step)
```

Note: if downloading a release as .tar.gz on a macOS machine, use `curl` from the command line, instead of your browser, to download the .tar.gz file. This prevents the creation of specific metadata on the `openMalaria` executable, which then causes macOS to not run the executable. E.g. `curl -LO https://github.com/OpenMalaria-Org/openmalaria/releases/download/schema-49.0/openMalaria-macos-15.tar.gz`

# Running the example scenario

Each **OpenMalaria** simulation is intended to reproduce malaria dynamics in single human population (from approximately village to district scale). This corresponds to a single scenario defined by one input file written in XML format.

An example scenario is provided in the release folder. This scenario uses sensible default parameters and also includes an example intervention. The file itself contains a lot of useful information to help you set up the simulation and provides a good starting point for building more complex simulation scenarios.

You can run the example_scenario.xml right away:
```
./openMalaria -s example_scenario.xml --progress
```

If it works, congratulations! You have successfully installed OpenMalaria. If it doesn't work and you need help to figure it out, please [Contact us](#Contact).

Each simulation produces an `output.txt` file containing the simulation results in a simple CSV format, which can be easily imported into Excel, R data tables, or Python data frames.

The output format is described in [Monitoring Output](MonitoringOutput). For more information on how to configure the monitoring system, visit [Monitoring Surveys](Monitoring). You can find the complete list of monitoring options in [Monitoring Options](MonitoringOptions). These pages are also available in the sidebar.

### OpenMalaria Versions and Schema

OpenMalaria's scenarios are described in an XML document, which must conform to the executable's XSD (Xml Schema Document) version. The schema document relevant to the current scenario (e.g. scenario_49.xsd) must be present in the working directory when running a scenario.

### Running scenarios via script files

**OpenMalaria** can be launched using a simple script file which is a list of commands used by the shell/command prompt. This makes it easier to run multiple simulations, with multiple scenarios.xml files.

For Windows, there is an example script called `run-example-scenario.bat` (make sure you enable explorer options to show file extension, and that it does actually end with `.bat`). For Unix / Linux / Cygwin, there is an example script called `run-example-scenario.sh`.

# Going forward

From now on, learn how to design your own simulations by reading the [Scenario Design](ScenarioDesign) page.

# Contact

[aurelien.cavelan@unibas.ch](mailto:aurelien.cavelan@unibas.ch)

[baxter.smith@thekids.org.au](mailto:baxter.smith@thekids.org.au)
