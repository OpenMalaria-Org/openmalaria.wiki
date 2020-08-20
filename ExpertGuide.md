This page is a guide to compiling OpenMalaria steb by step, using cmake directly.

## Clone the git repository
First make sure you have installed the required dependencies, as explained in the [Beginner Guide](BeginnerGuide).

The first step is to clone OpenMalaria:
```
cd WORKSPACE
git clone https://github.com/SwissTPH/openmalaria.git
cd openmalaria
```
## Select the version (or tag)

By default, this will check out the "master" branch, which tracks the latest release. To use something else,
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

Run cmake, passing the path of the **OpenMalaria** directory you checked out. Assuming you are in the build directory, run:
```
cmake .. -DCMAKE_BUILD_TYPE=RELEASE
```

`-DCMAKE_BUILD_TYPE=RELEASE' will enable optimizations flags to get better performance.

## General configuration settings

  * `CMAKE_BUILD_TYPE`
> Options:
    * `None` (`CMAKE_CXX_FLAGS` or `CMAKE_C_FLAGS` used)
    * `Debug` (compile in debugging symbols)
    * `Release` (compile with optimizations)
    * `RelWithDebInfo` (both optimize and compile in debugging symbols; but if debugging note that code may not execute in the order expected due to optimizations)
  * `OM_BOXTEST_ENABLE`
> Enables what I refer to as OpenMalaria's "black-box" tests in ctest: full scenarios which are run and who's output is checked. These are the primary tests that everything is working, though when they fail it is not always clear why. Can be run with and without checkpointing to also test the checkpointing system (ctest normally runs them with checkpointing). Sometimes during development these get broken, so if they fail it is not necessarily your build that is at fault.
  * `OM_CXXTEST_ENABLE`
> Enables OpenMalaria's (few) unit tests. These should test individual components of OpenMalaria, however not that many have been written.
  * `OM_STREAM_VALIDATOR`
> Tool to aid analysis of why a black-box test is failing. See note in [`model/util/StreamValidator.h`](https://github.com/SwissTPH/openmalaria/blob/master/model/util/StreamValidator.h) for usage.
  * `OM_STATICALLY_LINK` (GCC), `OM_USE_LIBCMT` (MSVC)
> Options to control/reduce the run-time dependencies needed by the resultant binary. May be useful when compiling a binary which will be distributed to other computers (*deprecated*)

## Further configuration settings, needed less often

  * `XXX_LIB`, `YYY_INCLUDE_DIR`
> Path to library XXX, include file directory for YYY. On windows it is sometimes necessary to set these paths manually, on linux they are usually found automatically when the needed packages are installed.
  * `OM_CXXTEST_USE_PYTHON`
> Use Python instead of Perl to generate the unit tests. Either can be used, and this option should be automatically selected.
  * `PYTHON_EXECUTABLE` / `PERL_EXECUTABLE`
> Path to either the perl or the python program, needed to run the unit tests (see OM\_CXXTEST\_ENABLE). May need to be set manually in windows (usually Python since this is also needed by the black-box tests).
  * `CMAKE_CXX_FLAGS`
> Can be used if extra build flags need to be added.
  * `CMAKE_VERBOSE_MAKEFILE`
> To try to solve build/link errors it is sometimes useful to know the full options sent to the compiler/linker. This option enables this, at the cost of a very verbose build log.

This will let you tweak a few things if need be. Normally you don't need to change anything except `CMAKE_BUILD_TYPE` unless dependencies are not installed in standard locations in which case you may need to change those. Additionally:

You can re-run cmake if necessary or proceed to compiling.

## Compile OpenMalaria

```
# from WORKSPACE/openmalaria/build ...
make -j4    # build on 4 CPU cores
ctest -j4   # run the tests, in parallel
```