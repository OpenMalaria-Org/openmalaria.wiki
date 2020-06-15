# Building OpenMalaria #

This page gives a brief idea of how to compile **OpenMalaria** on a Unix or Linux machine. This has been tested on Ubuntu 12.04, you may have to adapt specific steps (e.g. installing dependencies) depending on your distribution.

For a shorter, more up-to-date guide, [see here](Installation#linux).

For building OpenMalaria for use with clusters (e.g. the University of Basel Scicore cluster) we recommend using a [container](OpenMalariaContainer)

## Dependencies ##

**OpenMalaria** has the following dependencies. Most of these packages are distributed with your linux distribution and only need to be installed using a package manager, so a line like one of the following should suffice:

    # Newer Fedora releases; for older ones substitute 'dnf' for 'yum'
    sudo dnf install gcc python2.7 cmake gsl-devel boost xerces-c-devel xsd
    
    # Debian, Ubuntu etc.
    sudo apt-get install gcc g++ python2.7 cmake-curses-gui libgsl0-dev libboost-all-dev libxerces-c-dev xsdcxx zlib1g-dev

#### Details

  * Python 2.6 or 2.7 (not 3.x)
  * C++ compiler (GCC or Clang). We use the older C++98 standard to maintain compatibility with older compilers.
  * CMake (recommended: the Qt-based cmake-gui or ccmake)
  * Java - you'll need Java to run the experiment builder tool and schema translator but not for OpenMalaria itself; both [OpenJDK](http://openjdk.java.net/) and [Sun/Oracle Java](http://java.com/en/) should work.
  * gsl − If not included in your linux distribution, install from [libgsl0-dev](http://packages.debian.org/search?keywords=libgsl0-dev). For older linux distributions, please check that you are using gsl version >= 13, otherwise some black box tests might fail.
  * libboost1.42 or later
  * [UnixBuildXercesC](UnixBuildXercesC) [libxerces-c2-dev](http://packages.debian.org/search?keywords=libxerces-c2-dev)
  * XSD (from Code Synthesis; often called xsdcxx) − Install the [xsdcxx](http://packages.debian.org/search?keywords=xsdcxx) package or manually compile and install from: http://codesynthesis.com/products/xsd/download.xhtml
  * [zlib1g-dev](http://packages.debian.org/search?keywords=zlib1g-dev)

OpenMalaria can be built to run as a Volunteer computing application using the [BOINC middleware] (http://boinc.berkeley.edu/). Build instructions for this special case can be found here [UnixBuildBoinc](UnixBuildBoinc). The BOINC developement libraries are only needed when building an OpenMalaria for BOINC: 

  * [boinc-dev](http://packages.debian.org/search?keywords=boinc-dev)

## Download OpenMalaria source code ##

Once the dependencies are installed, you are ready to download the source code. For this and the following steps, we assume you have set up a working directory (e.g. /home/yourname/workspace). We will refer to this as WORKSPACE from now.

#### Releases

Source code can be downloaded as a zip or tar-ball for each [release](https://github.com/SwissTPH/openmalaria/releases/).

#### Git (repository)

You can the code directly from the development tree ("bleeding edge" or any release).

First, `cd` to your WORKSPACE directory and clone the repository.

```
cd WORKSPACE
git clone https://github.com/SwissTPH/openmalaria.git
cd openmalaria
```

(You can update it with `git pull`.) By default, this will check out the "master" branch, which tracks the latest release. To use something else,

```
git checkout develop   # the development version — this might not be ready for use!
git tag --list   # show tags
git checkout schema-34.0   # use release 34
git branch -a    # show branches
git checkout master   # go back to the latest stable version
```

## Building

To keep the generated files out of the way of the source code, its best to create a separate build directory under the source code directory:

```
mkdir build
cd build
```

The build directory (`WORKSPACE/openmalaria/build/`) will initially be empty - the next task is to **configure** the makefiles that will be used to compile and link the source code and libraries. Configuration is a two step process.

First run the configuration program to create the makefiles; then re-run the configuation step to set the options in those makefiles.

Run cmake, passing the path of the **OpenMalaria** directory you checked out:
```
cmake-gui ..
# To run cmake in the terminal, you can use *ccmake* or just *cmake* instead of *cmake-gui*:
cmake .. -DCMAKE_BUILD_TYPE=RELEASE
```

#### General configuration settings ####

  * `CMAKE_BUILD_TYPE`
> Options:
    * `None` (`CMAKE_CXX_FLAGS` or `CMAKE_C_FLAGS` used)
    * `Debug` (compile in debugging symbols)
    * `Release` (compile with optimizations)
    * `RelWithDebInfo` (both optimize and compile in debugging symbols; but if debugging note that code may not execute in the order expected due to optimizations)
  * `OM_BOINC_INTEGRATION`
> BOINC integration adds reporting of progress and completion compatible with the BOINC client; it is required for volunteer computing on http://www.malariacontrol.net or another BOINC server. Messages normally sent to the standard error stream are redirected to `stderr.txt`. Additionally, this reduces the verbosity of reporting on the command-line: some messages are abbreviated, and progress reporting on the command-line is turned off.
  * `OM_BOXTEST_ENABLE`
> Enables what I refer to as OpenMalaria's "black-box" tests in ctest: full scenarios which are run and who's output is checked. These are the primary tests that everything is working, though when they fail it is not always clear why. Can be run with and without checkpointing to also test the checkpointing system (ctest normally runs them with checkpointing). Sometimes during development these get broken, so if they fail it is not necessarily your build that is at fault.
  * `OM_CXXTEST_ENABLE`
> Enables OpenMalaria's (few) unit tests. These should test individual components of OpenMalaria, however not that many have been written.
  * `OM_CXXTEST_GUI`
> A GUI progress bar is shown while the unit tests are run. Not that useful since the unit tests are pretty quick in comparison to the black box tests.

#### Further configuration settings, needed less often ####

  * `XXX_LIB`, `YYY_INCLUDE_DIR`
> Path to library XXX, include file directory for YYY. On windows it is sometimes necessary to set these paths manually, on linux they are usually found automatically when the needed packages are installed.
  * `OM_CXXTEST_USE_PYTHON`
> Use Python instead of Perl to generate the unit tests. Either can be used, and this option should be automatically selected.
  * `PYTHON_EXECUTABLE` / `PERL_EXECUTABLE`
> Path to either the perl or the python program, needed to run the unit tests (see OM\_CXXTEST\_ENABLE). May need to be set manually in windows (usually Python since this is also needed by the black-box tests).
  * `OM_STATICALLY_LINK` (GCC), `OM_USE_LIBCMT` (MSVC)
> Options to control/reduce the run-time dependencies needed by the resultant binary. May be useful when compiling a binary which will be distributed to other computers.
  * `CMAKE_CXX_FLAGS`
> Can be used if extra build flags need to be added.
  * `CMAKE_VERBOSE_MAKEFILE`
> To try to solve build/link errors it is sometimes useful to know the full options sent to the compiler/linker. This option enables this, at the cost of a very verbose build log.
  * `OM_STREAM_VALIDATOR`
> Tool to aid analysis of why a black-box test is failing. See note in [`model/util/StreamValidator.h`](https://github.com/SwissTPH/openmalaria/blob/master/model/util/StreamValidator.h) for usage.

This will let you tweak a few things if need be. Normally you don't need to change anything except `CMAKE_BUILD_TYPE` unless dependencies are not installed in standard locations in which case you may need to change those. Additionally:

You can re-run cmake if necessary or proceed to compiling.

## Compile OpenMalaria ##

On Windows cmake can provide a VisualStudio project file for you to use, but on Unix it usually provides `Makefile`s.

```
# from WORKSPACE/openmalaria/build ...
make -j4    # build on 4 CPU cores
ctest -j4   # run the tests, in parallel
```

### Static build [developer specifications ]() ###

There are a few subtleties with the static build. First,  you'll need to compile the static Xerces library from source on your machine in order to avoid mutex errors. When compiling Xerces, you'll need to inform the linker to build the static version with the **-static-libgcc** argument.

Be aware that checking the **STATICALLY\_LINK** option doesn't ensure you that the gsl and xerces static libraries will be used. The system cheerfully ignore your selection of this option and automatically take the dynamic library version. You'll have to force the system to use the static libraries by explicitly giving their paths (in most cases /usr/local/lib or /usr/lib) .

The configure command for xerces for instance,  would be similar to either of these two examples:

Building Xerces-c 3.1.1:
./configure --disable-shared --disable-network LDFLAGS=-static-libgcc

Once these configuration issues are sorted, you should be able to build a proper static  version of **OpenMalaria**. Again, during the **OpenMalaria** building process  pass the arguments **-static-libgcc -Wl,-Bstatic -lstdc++**  to ensure that the correct, static version of these libraries is linked. After having compiled the binaries, you can check that the correct dependencies have been installed  with `ldd`.
