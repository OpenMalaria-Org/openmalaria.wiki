# Get OpenMalaria #

You can find the latest releases [here](https://github.com/SwissTPH/openmalaria/releases), or you can compile OpenMalaria from source (recommended for Linux and Mac users) by following the instructions below.

## Compile from source ##

### Windows ###

For building Openmalaria with an IDE such as Visual Studio or Code::Blocks, refer to: https://github.com/SwissTPH/openmalaria/wiki/WindowsBuildOpenMalaria

### Mac, Linux and Windows (Cygwin / MobaXTerm) ####

**Note for Windows users:** if you are using a local [MobaXTerm](https://mobaxterm.mobatek.net/download-home-edition.html)MobaXTerm terminal, or a Cygwin shell directly, then the following commands will work just as they do in Linux. If you choose the Portable edition of MobaXTerm, you won't need admin privileges at all.

First, install the required dependencies, e.g.:
```
# Ubuntu (**requires admin privileges**):
sudo apt-get install git cmake libboost-dev libgsl-dev libxerces-c-dev xsdcxx

# Mac OS:
brew install git boost coreutils cmake gcc gsl xerces-c xsd

# Windows (Cygwin / MobaXTerm)
apt-get install zlib-devel make python2 git cmake libboost-devel libgsl-devel xsd libxerces-c-devel
```

Then run the following [script](https://raw.githubusercontent.com/SwissTPH/openmalaria/develop/build.sh).
```
wget https://raw.githubusercontent.com/SwissTPH/openmalaria/develop/build.sh
chmod +x ./build.sh
./build.sh
```
This script is relatively straightforward: it will clone the latest version of this repository, configure the build system with cmake, compile OpenMalaria, and create a tarball with all the files that you need.

# Running your first scenario

The release folder should contain the following files, plus additional library files depending on your distribution.
```
$>ls openMalaria-41.0/
autoRegressionParameters.csv  openMalaria               run-example-scenario.sh
densities.csv                 README.md                 scenario_41.xsd
example_scenario.xml          run-example-scenario.bat
```

You can try to run the example_scenario.xml provided right away:

**Linux / Mac Windows (Cygwin / MobaXTerm) releases**:
```
./openMalaria -s example_scenario.xml
```

**Windows releases**:
```
openMalaria.exe -s example_scenario.xml
```