This page will walk the first-time **OpenMalaria** user through downloading, installing, and running a test scenario. 

* [Windows](#windows)
* [OS X](#os-x)
* [Linux](#linux)

##Windows##
If you have Microsoft Windows with a working copy of MS Excel or OpenOffice, [download of OpenMalaria schema version 34 that includes an example of post-processing of results in Microsoft Excel, by clicking on this text](https://github.com/SwissTPH/openmalaria/releases/download/schema-34-example-test-10/openMalaria-windows.zip)


1. Download the latest build (version) of OpenMalaria that includes a test example, 'openMalaria-windows.zip' [here] (https://github.com/SwissTPH/openmalaria/releases/tag/schema-34-example-test-10). Note that the latest version, which does not necessarily include a test example, can be found [here] (https://github.com/SwissTPH/openmalaria/releases/latest).
    
2. Extract (unzip) the folder to your desktop or wherever you want to run OpenMalaria.

3. Check if this folder contains the files 'vcruntime140.dll' and 'xerces-c_3_1_vc120.dll'. If they are in a sub-folder (e.g. x86), move them up one level to the main folder.

4. Open the folder and test to see if installation was successful:

     1. Open a Windows command prompt (<kbd class="keyboard-key nowrap" style="border: 1px solid #aaa; -moz-border-radius: 0.2em; -webkit-border-radius: 0.2em; border-radius: 0.2em; -moz-box-shadow: 0.1em 0.2em 0.2em #ddd; -webkit-box-shadow: 0.1em 0.2em 0.2em #ddd; box-shadow: 0.1em 0.2em 0.2em #ddd; background-color: #f9f9f9; background-image: -moz-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -o-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -webkit-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: linear-gradient(to bottom, #eee, #f9f9f9, #eee); padding: 0.1em 0.3em; font-family: inherit; font-size: 0.85em;"><span class="Unicode">⊞</span> Win</kbd> + <kbd class="keyboard-key nowrap" style="padding: 0.1em 0.3em; font-family: inherit; font-size: 0.85em; border: 1px solid rgb(170, 170, 170); border-radius: 0.2em; box-shadow: 0.1em 0.2em 0.2em rgb(221, 221, 221); background-color: rgb(249, 249, 249); background-image: linear-gradient(to bottom, rgb(238, 238, 238), rgb(249, 249, 249), rgb(238, 238, 238));">R</kbd> -> Type `cmd` and press the <kbd class="keyboard-key nowrap" style="border: 1px solid #aaa; -moz-border-radius: 0.2em; -webkit-border-radius: 0.2em; border-radius: 0.2em; -moz-box-shadow: 0.1em 0.2em 0.2em #ddd; -webkit-box-shadow: 0.1em 0.2em 0.2em #ddd; box-shadow: 0.1em 0.2em 0.2em #ddd; background-color: #f9f9f9; background-image: -moz-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -o-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -webkit-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: linear-gradient(to bottom, #eee, #f9f9f9, #eee); padding: 0.1em 0.3em; font-family: inherit; font-size: 0.85em;"><span class="Unicode">↵</span>Enter</kbd>-button)
     1. Drag openMalaria.exe from Explorer into the new window on step i
     1. Add ` --version` so it looks similar to this and press enter: 

     ```
     C:\projects\openmalaria\bin\openMalaria.exe --version
     ```

Your output should look similar to this: 

     OpenMalaria simulator of malaria epidemiology and control.

     For more information, see https://github.com/SwissTPH/openmalaria/wiki

     	     schema version: 	     34
	     program version:	     YOUR_PROGRAM_VERSION

     OpenMalaria is copyright © 2005-2015 Swiss Tropical Institute
     and Liverpool School Of Tropical Medicine.
     OpenMalaria comes with ABSOLUTELY NO WARRANTY. This is free software, and you
     are welcome to redistribute it under certain conditions. See the file COPYING
     or http://www.gnu.org/licenses/gpl-2.0.html for details of warranty or terms of
     redistribution.

     Printed help; exiting...

If it doesn't, see [Troubleshooting](Installation#troubleshooting).

If it does, congratulations! You have successfully installed OpenMalaria. You can now close the cmd window by typing "exit" or by clicking on the "x" button. 

***

###Run an example scenario

Time to run an example scenario!

1. Open the folder, double click `run-example-scenario.bat`
     * This file is a batch file that takes the necessary files included in the folder and runs the scenario, in this case, `example_scenario.xml`
     * You will see a command window open and can watch the progress of the simulation. If a security warning comes up with the message:

     > "The publisher could not be verified. Are you sure you want to run this software?"

     __click "Run"__.

2. Once the simulation is complete, close the command window. Return to your OpenMalaria folder. Inside, you will see two new files: 'ctsout.txt' and 'output.txt'. These are your results, which can now be imported into Excel or another data viewer of your choice for analysis.  See [here] (https://github.com/SwissTPH/openmalaria/wiki/Example:-Interpretation-of-results) for an example with Excel.
 

##OS X##
1. Download the latest build (version) of OpenMalaria, openMalaria-osx.zip [here](https://github.com/SwissTPH/openmalaria/releases/latest).

1. Unpack them in the folder (from now on called "ExperimentFolder") from which you want to run OpenMalaria.
     * openMalaria
     * scenario_SCHEMA_VERSION.xsd

2. Put those files into your "ExperimentFolder" and do the following:
     1. Open a terminal
     2. Run the following command to change to your directory (Please adjust "ExperimentFolder" to your desired folder)
     3. Give yourself permission to run the file (Downloaded files usually cannot be executed, without any modification)
     4. ` cd "ExperimentFolder" `
     5. ` chmod +x ./openMalaria `

3. Test to see if installation was successful:
     1. open a terminal
     1. change to the directory where openMalaria is
     1. add ` --version` so it looks similar to this: 

     ```
     ./openMalaria --version
     ```

Your output will look like this: 

```
     OpenMalaria simulator of malaria epidemiology and control.

     For more information, see https://github.com/SwissTPH/openmalaria/wiki

     	     schema version: 	     34
	     program version:	     YOUR_PROGRAM_VERSION

     OpenMalaria is copyright © 2005-2015 Swiss Tropical Institute
     and Liverpool School Of Tropical Medicine.
     OpenMalaria comes with ABSOLUTELY NO WARRANTY. This is free software, and you
     are welcome to redistribute it under certain conditions. See the file COPYING
     or http://www.gnu.org/licenses/gpl-2.0.html for details of warranty or terms of
     redistribution.

     Printed help; exiting...
```
If it doesn't, see [Troubleshooting](Installation#troubleshooting).

If it does, congratulations! You have successfully installed OpenMalaria. Time to run an example scenario!

4. 

##Linux##
**There are no automated builds yet for other linux versions than Ubuntu**
     *This means: If you want to run openMalaria on another Linux distribution than Ubuntu, you probably have to build it yourself (or let the build-scripts [here](Installation#install-dependencies-ubuntu) do it for you).

1. Download the latest build (version) of OpenMalaria, `openmalaria-linux.tar.gz` [here](https://github.com/SwissTPH/openmalaria/releases/latest).

2. Extract files.

3. Test to see if installation was successful:
     1. open a terminal
     1. change to the directory where openMalaria is
     1. add ` --version` so it looks similar to this: 

     ```
     ./openMalaria --version
     ```

Your output will look like this: 

     ```
     OpenMalaria simulator of malaria epidemiology and control.

     For more information, see https://github.com/SwissTPH/openmalaria/wiki

     	     schema version: 	     34
	     program version:	     YOUR_PROGRAM_VERSION

     OpenMalaria is copyright © 2005-2015 Swiss Tropical Institute
     and Liverpool School Of Tropical Medicine.
     OpenMalaria comes with ABSOLUTELY NO WARRANTY. This is free software, and you
     are welcome to redistribute it under certain conditions. See the file COPYING
     or http://www.gnu.org/licenses/gpl-2.0.html for details of warranty or terms of
     redistribution.

     Printed help; exiting...
     ```
If it doesn't, see [Troubleshooting](Installation#troubleshooting).

If it does, congratulations! You have successfully installed OpenMalaria. Time to run an example scenario!

4. 