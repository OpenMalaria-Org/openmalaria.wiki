This page will walk the first-time **OpenMalaria** user through downloading, installing, and running a test scenario. 

##Windows##
1. Download the latest build (version) of OpenMalaria, 'openMalaria-windows.zip' [here](https://github.com/SwissTPH/openmalaria/releases/latest).
    
2. Unzip the folder to your desktop or wherever you want to run OpenMalaria.

3. Open the folder and test to see if installation was successful:

     1. Open a Windows command prompt (<kbd class="keyboard-key nowrap" style="border: 1px solid #aaa; -moz-border-radius: 0.2em; -webkit-border-radius: 0.2em; border-radius: 0.2em; -moz-box-shadow: 0.1em 0.2em 0.2em #ddd; -webkit-box-shadow: 0.1em 0.2em 0.2em #ddd; box-shadow: 0.1em 0.2em 0.2em #ddd; background-color: #f9f9f9; background-image: -moz-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -o-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -webkit-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: linear-gradient(to bottom, #eee, #f9f9f9, #eee); padding: 0.1em 0.3em; font-family: inherit; font-size: 0.85em;"><span class="Unicode">⊞</span> Win</kbd> + <kbd class="keyboard-key nowrap" style="padding: 0.1em 0.3em; font-family: inherit; font-size: 0.85em; border: 1px solid rgb(170, 170, 170); border-radius: 0.2em; box-shadow: 0.1em 0.2em 0.2em rgb(221, 221, 221); background-color: rgb(249, 249, 249); background-image: linear-gradient(to bottom, rgb(238, 238, 238), rgb(249, 249, 249), rgb(238, 238, 238));">R</kbd> -> Type `cmd` and press the <kbd class="keyboard-key nowrap" style="border: 1px solid #aaa; -moz-border-radius: 0.2em; -webkit-border-radius: 0.2em; border-radius: 0.2em; -moz-box-shadow: 0.1em 0.2em 0.2em #ddd; -webkit-box-shadow: 0.1em 0.2em 0.2em #ddd; box-shadow: 0.1em 0.2em 0.2em #ddd; background-color: #f9f9f9; background-image: -moz-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -o-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -webkit-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: linear-gradient(to bottom, #eee, #f9f9f9, #eee); padding: 0.1em 0.3em; font-family: inherit; font-size: 0.85em;"><span class="Unicode">↵</span>Enter</kbd>-button)
     1. Drag openMalaria.exe from Explorer into the new window on step i
     1. Add ` --version` so it looks similar to this and press enter: 

     ```
     C:\projects\openmalaria\bin\openMalaria.exe --version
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
If it doesn't, see [Troubleshooting](Installation) on the detailed Installation page.

If it does, congratulations! You have successfully installed OpenMalaria. Time to run an example scenario!

4. Open the folder, double click 'run-example-scenario.bat'
     * This file is a batch file that takes the necessary files included in the folder and runs the scenario, in this case, 'example_scenario.xml'
     * You will see a command window open and can watch the progress of the simulation.

5. Once the simulation is complete, close the command window. Return to your OpenMalaria folder. Inside, you will see two new files: 'ctsout.txt' and 'output.txt'. These are your results, which can now be imported into Excel or another data viewer of your choice for analysis.  



##OS##


##Linux##
Testing on a Unix-system
-----
1. open a terminal
1. change to the directory where openMalaria is
1. add ` --version` so it looks similar to this: 

```
./openMalaria --version
```