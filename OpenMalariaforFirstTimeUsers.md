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

If OpenMalaria has installed correctly, you will see something similar to the following output example: 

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

In the unzipped OpenMalaria folder that you downloaded, you will find two files needed to run your test scenario:
   
   * test.xml

   * RunTestScenario.bat

(If you open the .bat file in Notepad or a similar program, you can change the line that says test.xml to match the file name of the scenario you are running. In this example scenario, you do not need to change the name.)

1. Double click on RunTestScenario.bat. A command line will open and execute the scenario. Sit back and relax a moment.

2. In the folder, two new files will have appeared:

   * ctsout.txt

   * output.txt

You can open these in Excel or a similar program to analyze the output.

## Output Interpretation ##
The ctsout.txt contains a table with outputs for "continuous time" measures specified in the scenario test.xml, with one line for each (5-day) time step.
The output.txt contains a table with four columns and no headers. See [LINK].
In test.xml, there are 81 surveys, for twenty years, four (quarterly) surveys per year. These are numbered 1 to 81 in output.txt in the first column. Also in test.xml, two age groups were specified (<5 year olds and 5 to 90 year olds), which are labeled "1" and "2" respectively in output.txt in the second column. There is also a label "0" which is for monitoring measures that do not have an age group (in this case, for a transmission parameter). The third column has numeric labels for the monitoring measures specified in test.xml, as mapped here [LINK to Monitoring measures table]. In this example, measures 0, 3, 14, 15 and 36 were monitored. Finally, the fourth column contains the values. For quick interpretation of the output, making a pivot table (e.g. in Excel) can be helpful. E.g. after loading in Excel, insert a blank top row, and label the columns "Survey", "Group", "Measure" and "Value". Then insert a pivot table and look at the results. Point-prevalence (in each quarter) can be calculated by dividing output measure 3 by output measure 0, and quarterly case incidence can be calculated by dividing the sum of measures 14 and 15 by measure 0.
In test.xml, one round of vector control with indoor residual spraying was applied. From looking at the data, can you derive which year this was applied?

   
   