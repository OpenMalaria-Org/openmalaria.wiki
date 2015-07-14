## Running scenarios ##

If you have downloaded a valid **OpenMalaria** binary for release xx from the [binary archive](https://github.com/SwissTPH/openmalaria/releases/tag/binary-archive) and want to run simulations then you should copy the following files to a folder on your computer: 

```
densities.csv
scenario_xx.xsd
openMalaria.exe 
xerces-c_3_1.dll

```

Before running **OpenMalaria** one or more [scenario .XML](UtilsRunning#scenario-files) files must also be present describing the required simulations. (New installations can be tested using pre-defined test simulations, downloaded with the binary).  There are several ways of running individual and batches of scenarios:

#### (double) click on `openMalaria[.exe]` ####  
This is not recommended since:
  * If errors occur, you can't see the error messages can't do any more than guess at the problem
  * The input scenario description file must always be named `scenario.xml` 
  * Output always goes to the same file (output.txt or output.txt.gz) and if this file already exists OpenMalaria won't run.

#### Command line ####

The above commands are relevant for the command-lines too (). On Windows this is usually not a convenient option, but on Unix is often the easiest way of doing things. To run OpenMalaria from a terminal on Linux or Mac,

  * Open a terminal (xterm, konsole, iterm, etc.)
  * `cd` to a directory containing the scenario file, `.xsd` file, and auxiliary files (`densities.csv`, etc)
  * Check there is no existing `output.txt`/`output.txt.gz` or `ctsout.txt` file
  * Run `./openMalaria --scenario MyScenario.xml` (or with another path)

(If you don't know how to do the above, a [bash](http://www.google.com/search?q=bash+tutorial) or [shell](http://www.google.com/search?q=shell+tutorial) tutorial may be a good starting point.)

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

#### Methods of running **OpenMalaria** for advanced users ####

  * By renaming scenarioX.xml, placing in the `test` dir, and using [run.py](BuildSystem#running-the-tests) (sometimes useful, such as when forcing checkpointing or using GDB)
  * [OpenMalariaTools](openmalariaTools) (this tool needs updating manually, and is no longer being supported)

## Scenario files ##

Each **OpenMalaria** simulation is described by a file in Extended Markup Language (XML) specifying the parameters and models to be used. These files have a modular structure with the following main subsections:
[human demography](ModelDemography), [transmission models and entomology](ScenarioTransmission), [parasite dynamics within humans](ModelWithinHost), [clinical (illness) models](ModelClinical), [interventions](ModelInterventions), and [monitoring systems](Monitoring).

Constructing scenario files from scratch can be challenging: pre-existing [test scenarios](UtilsRunning#test-scenarios) and [XML snippets](snippets) should be used as templates for any specific application. 

### Test scenarios ###

OpenMalaria comes with several [test scenarios](https://github.com/SwissTPH/openmalaria/tree/master/test) which can be used both as template scenarios and to check that OpenMalaria is working as usual.  If you have downloaded the binary from the [binary archive](https://github.com/SwissTPH/openmalaria/releases/tag/binary-archive) then you have also downloaded a folder of these tests. **Note that the test scenarios include many non-default options which will mostly need to be removed if the XML is used a template for simulating malaria in the real world**. The [centre scenario](http://www.malariajournal.com/content/supplementary/1475-2875-11-20-s1.xml) from [Briët et al., 2012](http://www.malariajournal.com/content/11/1/20) is a good starting point. The construction of a complete scenario file then entails checking that the correct XML code is included for each module of the program as listed [above](UtilsRunning#scenario-files). 

If you have built OpenMalaria from source, all of its test scenarios can be run via the `RUN_TESTS` build target (IDEs), by running `make test`, with `ctest`, or with custom settings via the `test/run.py` script. These tools are mostly aimed at testing the OpenMalaria executable and are [documented on the BuildSystem page](BuildSystem#running-the-tests).

### Editing Scenario XML files and scripts ###

Scripts and XML Format configuration files can be edited by a text editor.  We recommend the following approaches:

  * [Windows](UtilsWindows) — a convenient text editor, and archive tool
  * For MacOSX — handles archives fine but not necessarily XML files; dashcode (presumably part of [xcode](http://developer.apple.com/tools/xcode/)) can edit XML files but struggles with scripts. There are a number of other MacOSX editors [search for one](http://www.google.com/search?q=macosx+text+editor)
  * [run.py script](UtilsRunScripts#runpy) — sometimes useful for running test scenarios
  * [plotResult.py script](UtilsRunScripts#plotresultpy) — provides a quick way to plot outputs from one or a small number of scenarios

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

