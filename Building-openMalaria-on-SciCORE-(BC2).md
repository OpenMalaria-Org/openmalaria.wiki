Releases
----
Use the latest one provided at `/scicore/home/smith/GROUP/CODE/OpenMalaria/latest`

You can find every major release at `/scicore/home/smith/GROUP/CODE/OpenMalaria/`:
OM_schema31  OM_schema32  OM_schema33  OM_schema34  OM_schema35  OM_schema36

```
$ ls -1 /scicore/home/smith/GROUP/CODE/OpenMalaria/latest/
autoRegressionParameters.csv
densities.csv
openMalaria
readme.txt
scenario_36.xsd
```

Building
----
As the SciCORE cluster is a bit different to a Linux system on your laptop in terms of complexity, a build-script is made available to build openMalaria specifically tailored to BC2.

Use the script provided at `/scicore/home/smith/GROUP/build/build-bc2-release.sh`.
This script will download openmalaria and build it.
It will even package all files together which are needed to be used.

> TODO: In the future this should build a loadable module, so one can use it with `module load openmalaria` on the cluster, without having to deal with copying files around

Example usage:
```bash
/scicore/home/smith/GROUP/build/build-bc2-release.sh --latest
```
```bash
Initialized empty Git repository in /scicore/home/smith/thuerint/.openmalaria/om/.git/
remote: Counting objects: 29732, done.
remote: Total 29732 (delta 0), reused 0 (delta 0), pack-reused 29732
Receiving objects: 100% (29732/29732), 43.55 MiB | 10.56 MiB/s, done.
Resolving deltas: 100% (22271/22271), done.
Note: checking out 'schema-36.1'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by performing another checkout.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -b with the checkout command again. Example:

  git checkout -b new_branch_name

HEAD is now at dc80df9... Merge pull request #166 from SwissTPH/schema-36
-- The CXX compiler identification is GNU 4.8.4
-- Check for working CXX compiler: /scicore/soft/apps/GCC/4.8.4/bin/c++
-- Check for working CXX compiler: /scicore/soft/apps/GCC/4.8.4/bin/c++ -- works
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- GSL include path(s): /usr/include;/usr/include/gsl
-- Z_INCLUDE_DIRS is /usr/include
-- Boost version: 1.60.0
-- Spirit version: 2053 (from: /scicore/home/smith/GROUP/CODE/lib/boost_1_60_0)
-- BOINC includes: 
-- Configuring done
-- Generating done
-- Build files have been written to: /scicore/home/smith/thuerint/.openmalaria/om/build-bc2
Scanning dependencies of target contrib
Scanning dependencies of target inlined_xsd
[  1%] Compiling /scicore/home/smith/thuerint/.openmalaria/om/schema/scenario.xsd
[  2%] Compiling /scicore/home/smith/thuerint/.openmalaria/om/schema/util.xsd
[  3%] Inlining scenario.xsd and dependencies into /scicore/home/smith/thuerint/.openmalaria/om/build-bc2/schema/scenario_current.xsd
[  4%] Compiling /scicore/home/smith/thuerint/.openmalaria/om/schema/demography.xsd
[  5%] Compiling /scicore/home/smith/thuerint/.openmalaria/om/schema/monitoring.xsd
[  6%] Compiling /scicore/home/smith/thuerint/.openmalaria/om/schema/interventions.xsd
...
[ 97%] Building CXX object unittest/CMakeFiles/unittest.dir/WHMock.cpp.o
[ 98%] Building CXX object unittest/CMakeFiles/unittest.dir/tests.cpp.o
[ 99%] Linking CXX executable openMalaria
[ 99%] Built target openMalaria
[100%] Linking CXX executable unittest
[100%] Built target unittest
Your built version is here: /scicore/home/smith/thuerint/.openmalaria/openMalaria-bc2-schema-36.tar.gz, unpack it to your desired directory to install. 
Check your version by running ./openMalaria --version
OpenMalaria simulator of malaria epidemiology and control.

For more information, see https://github.com/SwissTPH/openmalaria/wiki

	schema version: 	36
	program version:	schema-36.1

OpenMalaria is copyright © 2005-2015 Swiss Tropical Institute
and Liverpool School Of Tropical Medicine.
OpenMalaria comes with ABSOLUTELY NO WARRANTY. This is free software, and you

are welcome to redistribute it under certain conditions. See the file COPYING
or http://www.gnu.org/licenses/gpl-2.0.html for details of warranty or terms of
redistribution.

Printed help; exiting...
```

> /scicore/home/smith/$USER/.openmalaria/openMalaria-bc2-schema-36.tar.gz will contain all needed files to run openMalaria on BC2

