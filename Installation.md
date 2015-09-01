> These installation instructions are valid once Schema-34 is released. 

> This guide has been written before that point in time. Refer to https://github.com/SwissTPH/openmalaria/blob/master/version.txt for the latest version. If you want to try out bleeding edge new versions you can try pre-releases already: https://github.com/SwissTPH/openmalaria/releases (but there is no guarantee your scenarios work in pre-releases). Open a new issue on github if installation fails: [open issue](https://github.com/SwissTPH/openmalaria/issues/new?title=Installation fails)

* [Download the latest stable version from here](https://github.com/SwissTPH/openmalaria/releases/latest)
* [Download other versions](https://github.com/SwissTPH/openmalaria/releases)
* [Show Latest version](https://raw.githubusercontent.com/SwissTPH/openmalaria/master/version.txt)

Platform specific installation instructions:
----

* [Windows](#windows)
* [OS X](#os-x)
* [Linux](#linux)
* [Test](#test)
  * [Test output](#test-output)
* [Troubleshooting](#troubleshooting)
* [Further steps](#further-steps)

Windows
====
Dependencies:
----
> Installation requisites:
* XSD & xerces-c for using XML Schema

Choose 1 option:

* Install [xsd](http://www.codesynthesis.com/download/xsd/4.0/windows/i686/xsd-4.0.msi) via installer (requires admin rights)
* use the provided xerces-c library dll _(xerces-c_3_1_vc120.dll)_ by copying it into your folder where openMalaria.exe will be.

Installation:
----

1. Download openMalaria-windows.zip from the [latest stable released version](https://github.com/SwissTPH/openmalaria/releases/latest)
1. Unpack `openMalaria-windows.zip` to your folder where you want to run openMalaria

OS X
====
Please consult the section about Troubleshooting below, if you get stuck.

1. Install dependencies
2. Installation
3. Test Installation
4. Run
5. Troubleshooting
6. Feedback

Install dependencies
================

Note: _Instruction for OS X only, tested with Yosemite (OS X 10.10.2)_

1. [Open a terminal (also known as command line)](http://blog.teamtreehouse.com/introduction-to-the-mac-os-x-command-line). 
1. copy and paste the following in:
```
ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
brew update
brew install cmake gcc xerces-c cxxtest boost gsl xsd
```

Voilà, all required libraries are installed.

Installation
=========

Download openMalaria-osx.zip from the [latest stable released version](https://github.com/SwissTPH/openmalaria/releases/latest) and unpack them in the folder you want to run openMalaria in.

* openMalaria
* scenario_SCHEMA_VERSION.xsd

Put those files into your desired folder called "ExperimentFolder" and do the following:

1. Open a terminal
2. run the following command to change to your directory (Please adjust "ExperimentFolder" to your desired folder)
3. Give yourself permission to run the file (Downloaded files usually cannot be executed, without any modification)

2. ` cd "ExperimentFolder" `
3. ` chmod +x ./openMalaria `

Test Installation
============

run the downloaded "openMalaria" file to test if it works:

After Installation put the first line in the terminal and hit Enter. (the rest is the expected output)

```
./openMalaria --version
```
You should see the following output:
```
OpenMalaria simulator of malaria epidemiology and control, schema version 34
(oldest compatible: 32). For more information, see
https://github.com/SwissTPH/openmalaria/wiki

This is a prerelease version
OpenMalaria is copyright © 2005-2015 Swiss Tropical Institute and Liverpool
School Of Tropical Medicine.
OpenMalaria comes with ABSOLUTELY NO WARRANTY. This is free software, and you
are welcome to redistribute it under certain conditions. See the file COPYING
or http://www.gnu.org/licenses/gpl-2.0.html for details of warranty or terms of
redistribution.

Printed help; exiting...
```

Run openMalaria
=============

You need the following files for this release in the same folder:

* openMalaria (in version 34)
* scenario_34.xsd (for scenario.xml validation)
* a scenario.xml (Version in the XML header must match version 34 and the filename of "scenario_34.xsd")

If you see something like this below, openMalaria works, but obviously scenario.xml is not at the right place.
```
./openMalaria 
BoincWrapper: not using BOINC
Error: Error: unable to open scenario.xml
In: scenario.xml
OpenMalaria: No such file or directory
```

Read the page about [Scenario Design](https://github.com/SwissTPH/openmalaria/wiki/ScenarioDesign) on how to assemble a valid scenario.xml file.

Linux
====
Ubuntu
----

TODO: Insert Installation instructions here

CentOS (Maia / BC2)
----

TODO: Insert Installation instructions here

Fedora
----

TODO: Insert Installation instructions here

Test
-----
> To test if openMalaria works you can do the following steps:

Testing on Windows
-----

1. open a cmd prompt (Windows-Button + R -> Type 'cmd' and press Enter-button)
1. drag openMalaria.exe from Explorer into the new window on step 1.
1. add ` --version` so it looks similar to this: 

```
C:\projects\openmalaria\bin\openMalaria.exe --version
```

and press enter.

Testing on a Unix-system
-----
1. open a cmd prompt (Windows-Button + R -> Type 'cmd' and press Enter-button)
1. drag openMalaria.exe from Explorer into the new window on step 1.
1. add ` --version` so it looks similar to this: 

```
C:\projects\openmalaria\bin\openMalaria.exe --version
```

Test output
----

You will see the program and schema version as an output like here: 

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

Troubleshooting
==========

File permissions on Unices (OS X, Linux, ...)
---------
You might need to give the file permission to run as an executable like so:
```
chmod +x openMalaria
```

Further steps
=========

After installation you should be able to setup and run openMalaria scenarios. Follow instructions here: [Running OpenMalaria](../wiki#running-openmalaria)