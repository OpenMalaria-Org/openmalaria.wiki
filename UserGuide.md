## Download OpenMalaria [here](https://github.com/OpenMalaria-org/openmalaria/releases)

## Installing the required dependencies
```
# Ubuntu:
apt-get install build-essential git cmake libgsl-dev libxerces-c-dev xsdcxx

# Mac OS:
brew install git coreutils cmake gcc gsl xerces-c xsd

# Windows (Cygwin): included as .dlls in release folder
```

## Running the example scenario

Each **OpenMalaria** simulation is intended to reproduce malaria dynamics in single human population (from approximately village to district scale). This corresponds to a single scenario defined by one input file written in XML format.

An example scenario is provided in the release folder. This scenario uses sensible default parameters and also include an example intervention. This is a good starting point for more complex simulation scenarios.

You can try to run the example_scenario.xml right away:
```
./openMalaria -s example_scenario.xml --progress
```

If it doesn't, contact [aurelien.cavelan@unibas.ch](aurelien.cavelan@unibas.ch) or [baxter.smith@thekids.org.au](baxter.smith@thekids.org.au).

If it does, congratulations! You have successfully installed OpenMalaria. 

Once the simulation is complete, you will see a new file named `output.txt`. This file represents model output, which can now be imported into Excel or another data viewer of your choice for analysis.

**For more information on output files, see [Monitoring](Monitoring).**

#### OpenMalaria Versions and Schema

OpenMalaria's scenarios are described in an XML document, which must conform to the executable's XSD (Xml Schema Document) version (as of recently running OpenMalaria with the --version command-line option will print the current schema version together with the oldest version which would potentially be compatible). In any case, the schema document relevant to the current scenario (e.g. scenario_23.xsd) must be present, usually in the working directory, when running a scenario.

Usually new schema versions introduce new features, and in some cases no changes (other than increasing the version number) are needed when updating scenarios to a later schema version, while in other cases further changes are necessary. In any case, scenarios can be updated with the SchemaTranslator tool.

#### Running scenarios via script files ###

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

## Going forward

From now on, learn how to design your own simulations by reading the [Scenario Design](ScenarioDesign) page.
