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

# Verifying your installation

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

# Running your first scenario

An example scenario is provided in the release folder. You can try to run the example_scenario.xml right away:
```
./openMalaria -s example_scenario.xml
```

Once the simulation is complete, you will see two new files: `output.txt` and `ctsout.txt`. These are your results, which can now be imported into Excel or another data viewer of your choice for analysis.  
For more information on output files, see [here](OutputFiles).

# Going forward

From now on, you can learn how to design your own simulations by going to the [Scenario Design](ScenarioDesign) page.