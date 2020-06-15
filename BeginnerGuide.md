# Get OpenMalaria #

You can find the latest releases [here](https://github.com/SwissTPH/openmalaria/releases), or you can compile OpenMalaria from source (recommended for Linux and Mac users) by following the instructions below.

### Compile for Windows ###

For building Openmalaria with an IDE such as Visual Studio or Code::Blocks, refer to: https://github.com/SwissTPH/openmalaria/wiki/WindowsBuildOpenMalaria

### Compile for Mac, Linux and Windows (Cygwin / MobaXTerm) ####

**Note for Windows users:**
* if you are using a local [MobaXTerm](https://mobaxterm.mobatek.net/download-home-edition.html) terminal, or a [Cygwin](https://cygwin.com/) shell directly, then the following commands will work just as they do in Linux. If you choose the Portable edition of MobaXTerm, you won't need admin privileges at all.
* **Be sure to set a permanent home folder in the settings and restart MobaXTerm.** By default, the local terminal operates in a temporary folder and everything with will deleted when you close it. 

First, install the required dependencies, e.g.:
```
# Ubuntu (**requires admin privileges**):
sudo apt-get install git cmake libboost-dev libgsl-dev libxerces-c-dev xsdcxx

# Mac OS:
brew install git boost coreutils cmake gcc gsl xerces-c xsd

# Windows (Cygwin / MobaXTerm)
apt-get install zlib-devel make python2 git cmake libboost-devel libgsl-devel xsd libxerces-c-devel
```

Now clone the OpenMalaria git repository, and run the build script with the `-r` flag.
```
git clone https://github.com/SwissTPH/openmalaria.git
cd openmalaria && ./build.sh -r
```
The build.sh script is relatively straightforward: it will configure the build system with Cmake, compile OpenMalaria, and create a tarball with all the files that you need.

Your are now free to move and extract the tarball to any other directory on your system.

### Check your installation

The release folder (where the **openMalaria** executable file is located) should contain the following files, plus additional library files depending on your distribution:
```
$> ls openMalaria-41.0/
autoRegressionParameters.csv  openMalaria               run-example-scenario.sh
densities.csv                 README.md                 scenario_41.xsd
example_scenario.xml          run-example-scenario.bat
```

Go inside this folder and ask openMalaria to print the version.
```
cd openMalaria-41.0/
./openMalaria --version
```

You should see the following output:
```
OpenMalaria simulator of malaria epidemiology and control.

For more information, see https://github.com/SwissTPH/openmalaria/wiki

	schema version: 	41
	program version:	schema-41.0

OpenMalaria is copyright © 2005-2015 Swiss Tropical Institute
and Liverpool School Of Tropical Medicine.
OpenMalaria comes with ABSOLUTELY NO WARRANTY. This is free software, and you

are welcome to redistribute it under certain conditions. See the file COPYING
or http://www.gnu.org/licenses/gpl-2.0.html for details of warranty or terms of
redistribution.

Printed help; exiting...
```

If it doesn't, see [Troubleshooting](Installation#troubleshooting).

If it does, congratulations! You have successfully installed OpenMalaria. 

### Run your first scenario

An example scenario is provided in the release folder. You can try to run the example_scenario.xml right away:
```
./openMalaria -s example_scenario.xml
```

Once the simulation is complete, you will see two new files: `output.txt` and `ctsout.txt`. These are your results, which can now be imported into Excel or another data viewer of your choice for analysis.

**For more information on output files, see [here](OutputFiles).**

# Running **OpenMalaria** #

Each **OpenMalaria** simulation is intended to reproduce malaria dynamics in single human population (from approximately village to district scale). This corresponds to a single scenario defined by one input file [written in XML](ScenarioXML) (an example input file is [here](http://github.com/SwissTPH/openmalaria/blob/master/test/scenarioKK_20150612.xml)).

## OpenMalaria Versions and Schema ##

OpenMalaria's scenarios are described in an XML document, which must conform to the executable's XSD (Xml Schema Document) version (as of recently running OpenMalaria with the --version command-line option will print the current schema version together with the oldest version which would potentially be compatible). In any case, the schema document relevant to the current scenario (e.g. scenario_23.xsd) must be present, usually in the working directory, when running a scenario.

Usually new schema versions introduce new features, and in some cases no changes (other than increasing the version number) are needed when updating scenarios to a later schema version, while in other cases further changes are necessary. In any case, scenarios can be updated with the SchemaTranslator tool.

## Running scenarios ##

Before running **OpenMalaria** one or more [scenario .XML](ScenarioDesign) files must also be present describing the required simulations. (New installations can be tested using pre-defined test simulations, downloaded with the binary).  There are several ways of running individual and batches of scenarios:

#### (double) click on `openMalaria[.exe]` ####  
This is not recommended since:
  * If errors occur, you can't see the error messages can't do any more than guess at the problem
  * The input scenario description file must always be named `scenario.xml` 
  * Output always goes to the same file (output.txt or output.txt.gz) and if this file already exists OpenMalaria won't run.

#### Command line ####

The above commands are relevant for the command-lines too (). On Windows this is usually not a convenient option, but on Unix is often the easiest way of doing things. To run OpenMalaria from a terminal on Linux or Mac,

  * Open a terminal (xterm, konsole, iterm, MobaXTerm, etc.)
  * `cd` to a directory containing the scenario file, `.xsd` file, and auxiliary files (`densities.csv`, etc)
  * Check there is no existing `output.txt`/`output.txt.gz` or `ctsout.txt` file
  * Run `./openMalaria --scenario MyScenario.xml` (or with another path)

#### Script files ####

**OpenMalaria** can be launched using a simple script file which is a list of commands used by the shell/command prompt.  This makes it easier to run multiple simulations.

On Windows, create a text file called `runOpenMalaria.bat` (make sure you enable explorer options to show file extension, and that it does actually end with `.bat`), and add the following contents (using Notepad or a [better text editor](UtilsWindows)):
```
del output.txt
openMalaria.exe --scenario scenario.xml
pause
```

On Linux, the following might work (although running from a command-line as below might be easier). Create a file called `runOpenMalaria.sh` (name isn't important), change the properties to make it executable, and add the following content:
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

Scripts can be edited by a text editor.  We recommend the following utilities:

  * Various text editors and archive Tools for [Windows](UtilsWindows)
  * MacOSX — handles archives fine but not necessarily XML files; dashcode (presumably part of [xcode](http://developer.apple.com/tools/xcode/)) can edit XML files but struggles with scripts. There are a number of other MacOSX editors [search for one](http://www.google.com/search?q=macosx+text+editor)
  * [run.py script](UtilsRunScripts#runpy) — sometimes useful for running test scenarios
  * [plotResult.py script](UtilsRunScripts#plotresultpy) — provides a quick way to plot outputs from one or a small number of scenarios

#### Methods of running **OpenMalaria** for advanced users ####

  * By renaming scenarioX.xml, placing in the `test` dir, and using [run.py](BuildSystem#running-the-tests) (sometimes useful, such as when forcing checkpointing or using GDB)
  * [OpenMalariaTools](openmalariaTools) (this tool needs updating manually, and is no longer being supported)

### Command line options of **OpenMalaria** ###

In addition to the normal usage of **OpenMalaria** (i.e. the --scenario Option), other options are available.  The current set of such options can be viewed by running the --help option.  The following lists the options available with version 33.

```
./openMalaria -h
OpenMalaria simulator of malaria epidemiology and control, schema version 33
(oldest compatible: 32). For more information, see
http://code.google.com/p/openmalaria/

OpenMalaria is copyright © 2005-2010 Swiss Tropical Institute and Liverpool
School Of Tropical Medicine.
OpenMalaria comes with ABSOLUTELY NO WARRANTY. This is free software, and you
are welcome to redistribute it under certain conditions. See the file COPYING
or http://www.gnu.org/licenses/gpl-2.0.html for details of warranty or terms of
redistribution.

Usage: ./openMalaria [options]

Options:
 -p --resource-path     Path to look up input resources with relative URLs (defaults to
                        working directory). Not used for output files.
 -s --scenario file.xml Uses file.xml as the scenario. If not given, scenario.xml is used.
                        If path is relative (doesn't start '/'), --resource-path is used.
 -o --output file.txt   Uses file.txt as output file name. If not given, output.txt is used.
    --ctsout file.txt   Uses file.txt as ctsout file name. If not given, ctsout.txt is used.
 -n --name NAME         Equivalent to --scenario scenarioNAME.xml --output outputNAME.txt \
                        --ctsout ctsoutNAME.txt
    --validate-only     Initialise and validate scenario, but don't run simulation.
    --deprecation-warnings
                        Warn about the use of features deemed error-prone and where
                        more flexible alternatives are available.

Debugging options:
 -m --print-model       Print all model options with a non-default value and exit.
    --print-EIR         Print the annual EIR (of each species in vector mode) and exit.
    --print-interventions                      
                        Print intervention deployment details and exit.
    --sample-interpolations
                        Output samples of all used age-group data according to active
                        interpolation method and exit.
    --checkpoint=t      Forces a checkpoint a simulation time t (time steps). May
                        be specified more than once. Overrides --checkpoint option.
 -c --checkpoint        Forces a checkpoint during each simulation
                        period, exiting after completing each
                        checkpoint. Doesn't require BOINC to do the checkpointing.
 -d --checkpoint-duplicates
                        Write a checkpoint immediately after reading, which should be
                        identical to that read.
    --compress-checkpoints=boolean
                        Set checkpoint compression on or off. Default is on.
    --debug-vector-fitting
                        Show details of vector-parameter fitting. The fitting methods used
                        aren't guaranteed to work. If they don't, this output should help
                        work out why.
 -v --version           Display the current schema version of OpenMalaria.
 -h --help              Print this message.

Printed help; exiting...
```

# Going forward

From now on, learn how to design your own simulations by reading the [Scenario Design](ScenarioDesign) page.