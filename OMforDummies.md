Here is a how-to guide for quickly installing and running a test scenario in **OpenMalaria**

## Installation ##
Windows

1. Make sure you have downloaded the latest stable version from [here](https://github.com/SwissTPH/openmalaria/releases/latest).

2. Unzip the folder. It is important to keep all dependencies (e.g. **.dll** files) in the unzipped folder, as you will run OpenMalaria from this location.

3. Test installation. If you have done it correctly, you will get the output shown under Test Output below.

   * open a cmd prompt (Windows-Button + R -> Type 'cmd' and press Enter-button)
   * drag openMalaria.exe from Explorer into the command window.
   * add ` --version` so it looks similar to this and press enter: 

```
C:\projects\openmalaria\bin\openMalaria.exe --version
```

**Test output**

If OpenMalaria has installed correctly, you will see the following output: 

```
OpenMalaria simulator of malaria epidemiology and control.

For more information, see https://github.com/SwissTPH/openmalaria/wiki

	schema version: 	34
	program version:	YOUR_PROGRAM_VERSION

OpenMalaria is copyright © 2005-2015 Swiss Tropical Institute
and Liverpool School Of Tropical Medicine.
OpenMalaria comes with ABSOLUTELY NO WARRANTY. This is free software, and you

are welcome to redistribute it under certain conditions. See the file COPYING
or http://www.gnu.org/licenses/gpl-2.0.html for details of warranty or terms of
redistribution.

Printed help; exiting...
```

If you **do not** get this output, please see [Troubleshooting]. If you did, congratulations! You can now run a test scenario.

## Test Scenario ##

In the unzipped OpenMalaria folder that you downloaded, you will find two files needed to run your scenario:
   
   * TestScenario.xml

   * RunTestScenario.bat

(If you open the .bat file in Notepad or a similar program, you can change the line that says scenario.xml to match the file name of the scenario you are running. In this example scenario, you do not need to change the name.)

1. Double click on RunTestScenario.bat. A command line will open and execute the scenario.

2. In the folder, two new files will have appeared:

   * ctsout.txt

   * output.txt

You can open these in Excel or a similar program to analyze the output.

## Output Interpretation ##


   
   