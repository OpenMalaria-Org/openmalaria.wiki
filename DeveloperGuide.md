 _This Guide is intended for OpenMalaria Developers (original by @tph-thuering)_
 _It contains notes regarding Continuous Integration with github and how versioning should work_

## Source code

Code is stored with the 'git' version control system and is hosted on GitHub (since Google Code was shut down). Repositories:

*   [openmalaria](https://github.com/SwissTPH/openmalaria) (this one)
*   [openmalaria.snippets](https://github.com/SwissTPH/openmalaria.snippets)
    Short bits of XML as templates and examples of how to configure scenarios
*   [openmalaria.tools](https://github.com/vecnet/openmalaria.tools)
    Python tools for quickly plotting results, generating documentation from OpenMalaria's XSD,
    and updating OpenMalaria XMLs.
*   [vecnet.openmalaria](https://github.com/vecnet/vecnet.openmalaria)
    Code for the VecNet OpenMalaria interface. Contains the new experiment creator
*   [openmalaria.experiment-creator](https://github.com/SwissTPH/openmalaria.experiment-creator)
    Old Java experiment creation tool
*   [openmalaria.omtools](https://github.com/SwissTPH/openmalaria.omtools)
    Guillaume's OpenMalaria frontend (unmaintained)
*   [openmalaria.svn-archive](https://github.com/SwissTPH/openmalaria.svn-archive)
    Pre-2013 history of OpenMalaria development

To check out a complete copy of one of the repositories and to commit changes, you need to use git. The [Git Pro](http://git-scm.com/book) book should help get you started.

## OpenMalaria branches

The main OpenMalaria repository (i.e. for the OpenMalaria model code) has several different branches. To get the latest stable code, use the `main` branch. We don't commit directly to the `main` branch. New changes should be committed to a *feature* branch forked from `main`. We recommend that you fork the repo, create your own feature branch forked from the main branch, and create a pull request from your branch to the main branch of SwissTPH/openmalaria when ready. The pull request will then be reviewed and merged.

You can find more information about organisation of the repository in 
* the [readme file](https://github.com/SwissTPH/openmalaria/blob/master/README.md)
* and here the actual [branches](https://github.com/SwissTPH/openmalaria/branches)

## Testing the version number of a openMalaria executable

You can see the openMalaria version by running this command:
```
./openMalaria --version
```
and the output looks like this:
```
OpenMalaria simulator of malaria epidemiology and control.
For more information, see https://github.com/SwissTPH/openmalaria/wiki

	schema version: 	33
	program version:	schema-33.1

OpenMalaria is copyright © 2005-2015 Swiss Tropical Institute
and Liverpool School Of Tropical Medicine.

OpenMalaria comes with ABSOLUTELY NO WARRANTY. This is free software, and you
are welcome to redistribute it under certain conditions. See the file COPYING
or http://www.gnu.org/licenses/gpl-2.0.html for details of warranty or terms of
redistribution.
```

## Finding the right version

You can use the `program version name` to find the right version of the source code and executables.

`https://github.com/SwissTPH/openmalaria/releases/tag/ + schema-33.1` => [`https://github.com/SwissTPH/openmalaria/releases/tag/schema-33.1`](https://github.com/SwissTPH/openmalaria/releases/tag/schema-33.1)


## Versioning

Everytime a new version of openMalaria needs to be built from source code into binary form, a decision has to be made how it is called.

openMalaria uses two kind of release types which use different names

* __releases__, which are used for stable versions
  * `schema-MAJOR.MINOR.PATCH` e.g.: `schema-33.0.1`
* __pre-releases__, which are used for development versions
  * `schema-MAJOR[|.MINOR]-BRANCH[-NUMBER]` e.g.: `schema-34-develop-2` for branch `develop` or `schema-34-feature-branch-1` for branch `feature-branch`

[Releases](DeveloperGuide#releases) and [Pre-Releases](DeveloperGuide#pre-releases) are being compiled and tested automatically by the [Continuous Integration](DeveloperGuide#continuous-integration) system and uploaded to the [Github Releases page](https://github.com/SwissTPH/openmalaria/releases)

## Releases

A release of openMalaria is considered a version which has new models implemented in a state we consider as stable and tested.

As a guideline, the following rules apply for releases:

- Increase __MAJOR__ number when there are changes to the XML syntax rendering old scenario files incompatible
- Increase (or add) __MINOR__ number when a small feature is added _(e.g. backports from development versions)_ and XML syntax changes which do not render XMLs written for the previous release incompatible _e.g. annotation for documentation updates._
- Increase (or add) __PATCH__ number for bugfix releases.

- The __MAJOR__ number should always be the same number as the schema version _(`model/util/DocumentLoader.h` should have the MAJOR number)_.

When moving to a new version, the following files must be updated to reflect the version which is being released:
- `version.txt`
- The static variable `SCHEMA_VERSION` in `model/util/DocumentLoader.h`
- The line `--namespace-map http://openmalaria.org/schema/scenario_45=scnXml` in `schema/CMakeLists.txt`
- All the `schema/*.xsd files`
- All the `test/*.xml` files
- The `util/example_scenario.xml` file

Don't forget to add the new scenario_XX.xsd to schema/.

## Pre-Releases

Pre-Releases are new schema version which is being worked on, but not all features are ready for a release.
It is considered a version which has new models implemented in a state we do __not__ consider as stable and tested.

Regards to the XML Schema definition, this means there will be changes in a way that requires updates on older scenario XMLs.

Use `schema-MAJOR-BRANCH-NUMBER` when working on one or more features, while MAJOR is the next version.

## Tags and branches

Development usually happens in feature-branches. This means:
A developer who wants to work on a new feature creates a branch with a specific name based on master or develop.

A feature-branch name should be speaking. For example: `vivax-bloodstage-update`

A release or pre-release only should happen when people want to use the new version and don't want or are not able to compile it themselves and need an executable of openMalaria to run on their computer or cluster.

## Integrating new features

If you want to work on a new feature, please create a new feature-branch from `develop` for new features or `master` for backported features.

```
git checkout master
git checkout -b "YOUR_FEATURE_BRANCH_NAME"
 "Do work here"
git commit
git push "YOUR_FEATURE_BRANCH_NAME"
```

If you work on a new feature and using a specific test scenario you can change `.travis.yml` to use
`test/run.py SCENARIO` instead of the whole test sequence `ctest`.
But please revert this change once you want to merge.

Once you have a new feature ready you can merge it to a MAJOR __branch__ (named "schema-NUMBER").

## How to update to a new version

If you have implemented a new feature or a bugfix, update the version like this:

```
echo "schema-45.0" > version.txt 
git add version.txt 
git commit -m "Bump version to $(cat version.txt)"
git tag -s -a $(cat version.txt)
git push origin $(cat version.txt)
```
This will create an openMalaria-binary for download. (This means you don't have to build manually anymore).

Note that only tag names starting with `schema-` will trigger a release build, and it does not have to be on the main branch.
See: `.github/workflows/build-and-deploy.yml`

> In case you pushed tags you did not want to push, you can delete them on the repository like this:
```
$ git tag -d release01
$ git push origin :refs/tags/release01
```

## Continuous Integration

If a tag is pushed to our github repository, the following happens:

> _ci_ = Continuous Integration Service
> * travis-ci for Linux and OS X, 
> * appveyor for Windows

- _ci_ checks out our repository and tries to build it
- _ci_ runs unittests and scenario tests and gives feedback
- _ci_ will upload the build (if successful) to github [releases](https://github.com/SwissTPH/openmalaria/releases) if a __tagged__ commit is successful.

For example see this build for a bugfix (schema-33.0.1): https://travis-ci.org/SwissTPH/openmalaria/builds/71915483#L528

For information on the progress of integration of these services see: [Build infrastructure Milestone](https://github.com/SwissTPH/openmalaria/milestones/Build%20infrastructure)
