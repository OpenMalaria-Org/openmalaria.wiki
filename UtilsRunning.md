## Running scenarios ##

If you have downloaded a valid **OpenMalaria** binary for release xx from the [binary archive](https://github.com/SwissTPH/openmalaria/releases/tag/binary-archive) and want to run simulations then you should copy the following files to a folder on your computer: 

```
densities.csv
scenario_xx.xsd
openMalaria.exe 
xerces-c_3_1.dll

```

Before running **OpenMalaria** one or more [scenario .XML](ScenarioDesign) files must also be present describing the required simulations. (New installations can be tested using pre-defined test simulations, downloaded with the binary).  There are several ways of running individual and batches of scenarios:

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

