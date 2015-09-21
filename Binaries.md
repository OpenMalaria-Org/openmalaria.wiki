## **OpenMalaria** Versions and Schema ##

OpenMalaria's [scenarios](ScenarioDesign) are described in an XML document, which must conform to the executable's XSD (Xml Schema Document) version (as of recently running OpenMalaria with the `--version` command-line option will print the current schema version together with the oldest version which would potentially be compatible). In any case, the schema document relevant to the current scenario (e.g. `scenario_23.xsd`) must be present, usually in the working directory, when running a scenario.

Usually new schema versions introduce new features, and in some cases no changes (other than increasing the version number) are needed when updating scenarios to a later schema version, while in other cases further changes are necessary. In any case, scenarios can be updated with the [SchemaTranslator](XmlUpdateScenario) tool.

_For installation instruction for versions later than schema 33 see here: [Installation](Installation)_

## Before schema-34 ##

Pre-compiled binaries are found in the [binary-archive](https://github.com/SwissTPH/openmalaria/releases/tag/binary-archive). There are separate downloads (.zip files) listed for each **OpenMalaria** version and operating system. (An explanation of the different version numbers is given below). Usually you will want to use the most recent version (i.e. the one with the highest number (xx)). 

For example, downloads for 64-bit Windows should contain the following folders and files: (contact us if something you need is missing):

```
densities.csv
README.txt
scenario_xx.xsd
/test       A directory with some test scenarios
/win64      A directory containing:
                   openMalaria.exe 
                   xerces-c_3_1.dll
```
Downloads for other operating systems should contain corresponding directories:

```
win32           Binaries plus a test scenario and batch file to run OM on 32-bit Windows (compatible with XP and probably newer versions)
linux64         Binaries for reasonably modern 64-bit linux versions
mac os x        Mac OS X binaries
```

Once you have downloaded the compiled binary corresponding to your operating system and the **OpenMalaria** version (xx) you are using, the densities.csv file (except when using experimental one-day-time-step models), scenario_xx.xsd and a scenario XML file, you can proceed to [Setup and running of the program](UtilsRunning).

