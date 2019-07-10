
Make sure you have downloaded the latest stable version:
* [Download here](https://github.com/SwissTPH/openmalaria/releases/latest)

Note: To run scenarios prepared for older Versions it may be necessary to download other versions, which can be done [here](https://github.com/SwissTPH/openmalaria/releases).

Platform specific installation instructions:
=====

* [Windows](#windows)
* [OS X](#os-x)
* [Linux](#linux)
* [Test (and check your version)](#test-and-check-your-version)
  * [Test output](#test-output)
* [Example scenario](#example-scenario)
* [Further steps](#further-steps)
* [Troubleshooting](#troubleshooting)
* [FAQ](#faq)

Windows
====

If you don't want to install additional libraries on your computer,
we provide a download which includes all needed library files in one zip-file.

__Do the following:__

1. Download `openMalaria-windows.zip` from the [latest stable version](https://github.com/SwissTPH/openmalaria/releases/latest)
1. Unpack `openMalaria-windows.zip` to your folder where you want to run openMalaria

You can now [test if openMalaria is installed correctly (and at the same time check your version)](#test-and-check-your-version).

> [Troubleshooting](#troubleshooting)

Install Dependencies (Windows)
----
* [Visual C++ Redistributable](#visual-c++-redistributable)
* [XSD & xerces-c for using XML Schema](#xsd-windows)

### Visual C++ Redistributable
* download it from Microsoft and __be sure to use the x86 (32bit) version__ [here](https://www.microsoft.com/en-US/download/details.aspx?id=48145).

### XSD (Windows)
* Install [xsd](http://www.codesynthesis.com/download/xsd/4.0/windows/i686/xsd-4.0.msi) via installer (requires admin rights)

OS X
====
Please consult the section about [Troubleshooting](#troubleshooting) below, if you get stuck.

1. [Install dependencies](Installation#install-dependencies)
1. [Installation of openMalaria](Installation#installation-os-x)

Install dependencies
----

Note: _Instruction for OS X only, tested with Yosemite (OS X 10.10.2)_

1. [Open a terminal (also known as command line)](http://blog.teamtreehouse.com/introduction-to-the-mac-os-x-command-line). 
1. copy and paste the following in:
```
ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"
brew update
brew install cmake gcc xerces-c cxxtest boost gsl xsd
```

Voilà, all required libraries are installed.

Installation (OS X)
----

1. Download openMalaria-osx.zip from the [latest stable released version](https://github.com/SwissTPH/openmalaria/releases/latest)
1. unpack them in the folder (from now on called "ExperimentFolder" you want to run openMalaria in.

* openMalaria
* scenario_SCHEMA_VERSION.xsd

Put those files into your "ExperimentFolder" and do the following:

1. Open a terminal
2. run the following command to change to your directory (Please adjust "ExperimentFolder" to your desired folder)
3. Give yourself permission to run the file (Downloaded files usually cannot be executed, without any modification)

2. ` cd "ExperimentFolder" `
3. ` chmod +x ./openMalaria `

You can now [test if openMalaria works (and check your version)](#test-and-check-your-version).

Linux
====

**Automated builds are currently broken** (#224). The [pre-built releases](https://github.com/SwissTPH/openmalaria/releases/latest) are compiled for Ubuntu 16.04 and are unlikely to work on other distributions due to linking issues.


**There are no automated builds yet for other linux versions than Ubuntu.** This means that if you want to run openMalaria on a different Linux distribution you will probably have to build it yourself (or let the build-scripts do it for you). Normally this is not difficult so long as you have a semi-modern system which provides the needed dependencies.

*   [Build from source](Installation#source)
*   [CentOS](Installation#centos)
*   [SciCORE](Installation#scicore) (actually CentOS)

Source
----

Luckily, this is usually quite easy.

### Install dependencies

You will need Python 3.x (test: `python3 -V`), a C++ compiler (GCC or Clang), a tool called `xsd` (or `xsdcxx` on Debian), and a few libraries:
```
# Debian, Ubuntu etc.
sudo apt-get install gcc g++ cmake-curses-gui libgsl0-dev libboost-all-dev libxerces-c-dev xsdcxx zlib1g-dev

# Newer Fedora releases; for older ones substitute 'dnf' for 'yum'
sudo dnf install gcc cmake gsl-devel boost xerces-c-devel xsd
```

### Get source code

Option 1: download and extract the [latest release](https://github.com/SwissTPH/openmalaria/releases/) (source code, not Linux binary).

Option 2: use git:
```
# optional: make a workspace for all OpenMalaria stuff
mkdir om && cd om
git clone https://github.com/SwissTPH/openmalaria.git
cd openmalaria
```

### Build
First step is to configure via CMake. We opt for a `Release` build since it makes OpenMalaria a *lot* faster (you can also use `RelWithDevInfo` if you need debug symbols).
```
mkdir build && cd build
cmake -v -DCMAKE_BUILD_TYPE=Release ..
```
Now, lets build `openMalaria` and test it:
```
make -j8 && ctest -j8
```

CentOS
----
You might need to install the following dependencies to build it:
`yum i boost-devel cmake git gcc-c++ glibc-devel gsl-devel xerces-c-devel zlib-devel`

SciCore
----
CentOS is used on the [Uni Basel's SciCore cluster (Maia/BC2)](http://scicore.unibas.ch/) which is used by most of SwissTPH's [openmalaria team](https://github.com/orgs/SwissTPH/teams/openmalaria).

You can find major releases in `/scicore/home/smith/GROUP/CODE/OpenMalaria/`.

For the latest version a symlink is used to point to the latest version provided in that folder.
`/scicore/home/smith/GROUP/CODE/OpenMalaria/latest`

Instruction on how to build openmalaria on SciCORE systems instructions can be found [here](Building-openMalaria-on-SciCORE-(BC2))

> TODO: Make openmalaria available as a module e.g. `module load openmalaria`, this requires #164


Installation (Linux)
----
1. Download `openmalaria-linux.tar.gz` from the [latest stable released version](https://github.com/SwissTPH/openmalaria/releases/latest)

1. Extract files

You can now [test if openMalaria works (and check your version)](#test-and-check-your-version).

Test (and check your version)
======
> To test if openMalaria works you can do the following steps:

Testing on Windows
-----

1. open a Windows command prompt (<kbd class="keyboard-key nowrap" style="border: 1px solid #aaa; -moz-border-radius: 0.2em; -webkit-border-radius: 0.2em; border-radius: 0.2em; -moz-box-shadow: 0.1em 0.2em 0.2em #ddd; -webkit-box-shadow: 0.1em 0.2em 0.2em #ddd; box-shadow: 0.1em 0.2em 0.2em #ddd; background-color: #f9f9f9; background-image: -moz-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -o-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -webkit-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: linear-gradient(to bottom, #eee, #f9f9f9, #eee); padding: 0.1em 0.3em; font-family: inherit; font-size: 0.85em;"><span class="Unicode">⊞</span> Win</kbd> + <kbd class="keyboard-key nowrap" style="padding: 0.1em 0.3em; font-family: inherit; font-size: 0.85em; border: 1px solid rgb(170, 170, 170); border-radius: 0.2em; box-shadow: 0.1em 0.2em 0.2em rgb(221, 221, 221); background-color: rgb(249, 249, 249); background-image: linear-gradient(to bottom, rgb(238, 238, 238), rgb(249, 249, 249), rgb(238, 238, 238));">R</kbd> -> Type `cmd` and press the <kbd class="keyboard-key nowrap" style="border: 1px solid #aaa; -moz-border-radius: 0.2em; -webkit-border-radius: 0.2em; border-radius: 0.2em; -moz-box-shadow: 0.1em 0.2em 0.2em #ddd; -webkit-box-shadow: 0.1em 0.2em 0.2em #ddd; box-shadow: 0.1em 0.2em 0.2em #ddd; background-color: #f9f9f9; background-image: -moz-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -o-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: -webkit-linear-gradient(top, #eee, #f9f9f9, #eee); background-image: linear-gradient(to bottom, #eee, #f9f9f9, #eee); padding: 0.1em 0.3em; font-family: inherit; font-size: 0.85em;"><span class="Unicode">↵</span>Enter</kbd>-button)
1. drag openMalaria.exe from Explorer into the new window on step 1.
1. add ` --version` so it looks similar to this: 

```
C:\projects\openmalaria\bin\openMalaria.exe --version
```

and press enter.

Testing on a Unix-system
-----
1. open a terminal
1. change to the directory where openMalaria is
1. add ` --version` so it looks similar to this: 

```
./openMalaria --version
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
Example scenario
=========

You can find example files either in the wiki here: [example files](example) or after release `schema-34.1` in the [release downloads](https://github.com/SwissTPH/openmalaria/releases)

Further steps
=========

After installation you should be able to setup and run openMalaria scenarios. Follow instructions here: [Running OpenMalaria](Running OpenMalaria)

Troubleshooting
==========

Windows: 0xc000007b Error message
---------
This means one of the dll's uses probably the wrong versions of dlls than openMalaria is built for (32bit/x86).
OpenMalaria downloads are currently x86 since schema-34.0 (September 2015).
We have no intention on building for 64bit/x64 specifically. If you need a built 64bit version, please create a github-issue by clicking [here](https://github.com/SwissTPH/openmalaria/issues/new?title=Request%20for%2064bit%20Windows%20build) and mention [@tph-thuering](https://github.com/tph-thuering).

###  __Possible Fix__: ###

Try to install the [Visual C++ Redistributable (x86 version) for Visual Studio 2015](https://www.microsoft.com/en-US/download/details.aspx?id=48145). This needs administrator-priviledges.

Also make sure you have the xerces-c DLL in the same folder as OpenMalaria or have installed [xsd](Installation#install-dependencies-windows).

File permissions on Unices (OS X, Linux, ...)
---------
You might need to give the file permission to run as an executable like so:
```
chmod +x openMalaria
```

unable to open scenario.xml
-----

If you see something like this below, openMalaria works, but obviously scenario.xml is not at the right place.
```
./openMalaria 
BoincWrapper: not using BOINC
Error: Error: unable to open scenario.xml
In: scenario.xml
OpenMalaria: No such file or directory
```

FAQ
=======

Which dll files does openmalaria.exe need?
----
The following files are needed:

  * MSVCP1X0.dll
  * VCRUNTIME1X0.dll
  * xerces-c_3_1_vc1X0.dll

Where X stands for the VC compiler version, which compiled those dll files, usually 4 or 2 -> vc140 and vc120.

When running openmalaria.exe it will check if those libraries are either in the same folder or in a Windows System Folder.

Our automated build system includes a dependencies.txt file on every download,
which shows the dependencies of openmalaria.exe - consult this file if you are unsure which dll's to use.

> If you were following the advanced installation guide on windows and something does not work,
> you can always go back and use the files provided in the download from the [easy installation](#easy-installation-windows)
> _openmalaria-windows.zip_ and put them in the same folder where openmalaria.exe is.

Openmalaria does not run
------

You need **at least** the following files for every release in the same folder (or referenced by passing those references on the [commandline](UtilsRunning#command-line-options-of-openmalaria)):

* `openMalaria` (Unices) or `openMalaria.exe` (Windows)
* `scenario_VERSION.xsd` (for scenario.xml validation)
* a `scenario.xml` (hint: scenario.xml must reference the correct scenario schema version and filename)

Depending on your scenario some parameterization files, like `densities.csv` or `autoRegressionParameters.csv` are needed which can be found in the [`test`](https://github.com/SwissTPH/openmalaria/tree/master/test) folder or in the downloaded archive file.

Where can I get all needed files?
-----
* the executable "openMalaria" / "openMalaria.exe" via download from [releases](https://github.com/SwissTPH/openmalaria/releases)
* scenario_VERSION.xsd from the corresponding release in the [`schema`](https://github.com/SwissTPH/openmalaria/blob/master/schema/) folder: for example [scenario_34.xsd](https://github.com/SwissTPH/openmalaria/blob/master/schema/scenario_34.xsd), for releases which introduced
* *scenario.xml* you have to provide on your own. For reference you can try some [`test`](https://github.com/SwissTPH/openmalaria/tree/master/test) scenarios
  * **Read the page about [ScenarioDesign](ScenarioDesign) on how to assemble a valid scenario.xml file.**

Which is the latest version of openMalaria?
----
* For the latest stable version, consult this file: [`version.txt`](https://github.com/SwissTPH/openmalaria/blob/master/version.txt).
* For development versions you will find the same file, but it is only updated on pre-releases, so be careful when using other version than stable releases from the `master` branch.