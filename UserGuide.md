## [Download](https://github.com/OpenMalaria-org/openmalaria/releases)

## Install the required dependencies:
```
# Ubuntu (**requires admin privileges**):
sudo apt-get install build-essential git cmake libgsl-dev libxerces-c-dev xsdcxx

# Mac OS:
brew install git coreutils cmake gcc gsl xerces-c xsd

# Windows (Cygwin): included as .dlls in release folder
```

## Check your installation

The release folder that you have obtained by following the previous instruction (where the **openMalaria** executable file is located) should contain the following files, plus additional library files depending on your distribution:
```
$> ls openMalaria-49.0/
autoRegressionParameters.csv  openMalaria               run-example-scenario.sh
densities.csv                 README.md                 scenario_49.xsd
example_scenario.xml          run-example-scenario.bat
```

Go inside this folder and ask openMalaria to print the version.
```
cd openMalaria-49.0/
./openMalaria --version
```

You should see the following output:
```
OpenMalaria simulator of malaria epidemiology and control.

For more information, see https://github.com/OpenMalaria-Org/openmalaria/wiki

	schema version: 	49
	program version:	schema-49.0

	Copyright © 2005-2026 Swiss Tropical and Public Health Institute
	Copyright © 2005-2015 Liverpool School Of Tropical Medicine
	Copyright © 2020-2026 University of Basel
	Copyright © 2025-2026 The Kids Research Institute Australia

OpenMalaria comes with ABSOLUTELY NO WARRANTY. This is free software, and you

are welcome to redistribute it under certain conditions. See the file COPYING
or http://www.gnu.org/licenses/gpl-2.0.html for details of warranty or terms of
redistribution.

Printed help; exiting...
```

If it doesn't, contact [aurelien.cavelan@unibas.ch](aurelien.cavelan@unibas.ch) or [baxter.smith@thekids.org.au](baxter.smith@thekids.org.au).

If it does, congratulations! You have successfully installed OpenMalaria. 

## Run your first scenario

Each **OpenMalaria** simulation is intended to reproduce malaria dynamics in single human population (from approximately village to district scale). This corresponds to a single scenario defined by one input file [written in XML](ScenarioXML).

An example scenario is provided in the release folder. You can try to run the example_scenario.xml right away:
```
./openMalaria -s example_scenario.xml --progress
```

Once the simulation is complete, you will see a new file named `output.txt`. This file represents model output, which can now be imported into Excel or another data viewer of your choice for analysis.

**For more information on output files, see [Monitoring](Monitoring).**

#### OpenMalaria Versions and Schema

OpenMalaria's scenarios are described in an XML document, which must conform to the executable's XSD (Xml Schema Document) version (as of recently running OpenMalaria with the --version command-line option will print the current schema version together with the oldest version which would potentially be compatible). In any case, the schema document relevant to the current scenario (e.g. scenario_23.xsd) must be present, usually in the working directory, when running a scenario.

Usually new schema versions introduce new features, and in some cases no changes (other than increasing the version number) are needed when updating scenarios to a later schema version, while in other cases further changes are necessary. In any case, scenarios can be updated with the SchemaTranslator tool.

### Running scenarios via script files ###

**OpenMalaria** can be launched using a simple script file which is a list of commands used by the shell/command prompt.  This makes it easier to run multiple simulations, with multiple scenarios.xml files.

For Windows, there is an example script called `run-example-scenario.bat` (make sure you enable explorer options to show file extension, and that it does actually end with `.bat`):
```
del output.txt
openMalaria.exe --scenario scenario.xml
pause
```

For Unix / Linux / Cygwin / MobaXTerm, there is an example script called `run-example-scenario.sh`:
```
#!/bin/sh
rm -f output.txt
./openMalaria --scenario scenario.xml
read
```

The first line in the .sh file (`#!/bin/sh`) is required to say its a shell script (run by /bin/sh). The next line deletes the old output file using `del`/`rm` (we use the `-f` flag with `rm` to _force_ it to remove the old file, and not prompt "do you really want to delete ..."). Then we run OpenMalaria: note the name is different, and with unix .sh files we need to prepend it with `./`. We give it one option: `--scenario` which takes one argument, the file name of the input scenario document (you can change the name here; see below for more options). Finally, we use `pause`/`read` to make the terminal window running the script stay open until you press _return_ so that you can read any output. A summary of commands:

| .sh | .bat | Description |
|:----|:-----|:------------|
| ls | dir | Prints a list of files & directories in the current directory (useful from a command-line) |
| cd | cd | Change directory |
| rm | del | Delete a file |
| read | pause | Something to wait for user input |

Scripts can be edited with a simple text/code editor. Make sure the text file is executable by using the command `chmod +x script-file.sh`.

## Interpretation of the test scenario

The `ctsout.txt` contains a table with outputs for "continuous time" the measures specified in the the scenario test.xml. There is one line for each (5-day) time step.

The `output.txt` contains a table with four columns and no headers.

The first column in `output.txt` corresponds to **surveys**. In `test.xml`, there are 81 surveys, for twenty years, four (quarterly) surveys per year. These are numbered 1 to 81.

The second column in `output.txt` corresponds to age-groups. In `test.xml`, two age groups are specified (<5 year olds and 5 to 90 year olds), which are labeled "1" and "2" respectively. There is also a label "0" which is for monitoring measures that do not have an age group (in this case, for a transmission parameter).

The third column has numeric labels for the monitoring measures specified in test.xml. In this example, measures 0, 3, 14, 15 and 36 were monitored. Finally, the fourth column contains the values. For quick interpretation of the output, making a pivot table (e.g. in Excel) can be helpful.

To understand and control the output of the simulation, refer to the [MonitoringOptions](MonitoringOptions) and [OutputFiles](MonitoringOutput) page. 

## Going forward

From now on, learn how to design your own simulations by reading the [Scenario Design](ScenarioDesign) page.
