# Source code #

Code is stored with the 'git' version control system and is hosted on GitHub (since Google Code was shut down). Repositories:

*   [openmalaria](https://github.com/SwissTPH/openmalaria) (this one)
*   [openmalaria.snippets](https://github.com/SwissTPH/openmalaria.snippets)
    Short bits of XML as templates and examples of how to configure scenarios
*   [openmalaria.tools](https://github.com/vecnet/openmalaria.tools)
    Python tools for quickly plotting results, generating documentation from OpenMalaria's XSD,
    and updating OpenMalaria XMLs.
*   [vecnet.openmalaria](https://github.com/vecnet/vecnet.openmalaria)
    Code for the VecNet OpenMalaria interface. Also contains the new experiment creator?
*   [openmalaria.experiment-creator](https://github.com/SwissTPH/openmalaria.experiment-creator)
    Old Java experiment creation tool
*   [openmalaria.omtools](https://github.com/SwissTPH/openmalaria.omtools)
    Guillaume's OpenMalaria frontend (unmaintained)
*   [openmalaria.svn-archive](https://github.com/SwissTPH/openmalaria.svn-archive)
    Pre-2013 history of OpenMalaria development

To check out a complete copy of one of the repositories and to commit changes, you need to use git. The [Git Pro](http://git-scm.com/book) book should help get you started.

OpenMalaria branches
------------

The main OpenMalaria repository (i.e. for the OpenMalaria model code) has several different branches. To get the latest stable code, use the `master` branch, or for the very latest code, use the `develop` branch.

New changes should be committed to the `develop` branch or a *feature* branch forked from `develop`. For an explanation of the branch system see [*A successful git branching model*](http://nvie.com/posts/a-successful-git-branching-model/).

Current branches include `master` (mirrors the latest release), `schema-30` etc. (release branches which receive only minor fixes after creation), `develop` (the main branch for development, but does not contain work done in feature branches before completion, and *feature branches*:

| **feature branch** | **purpose** | **status** | **last active** |
|------------------|-------------|------------|-----------------|
| `vivax-mass-primaquine` | Vivax + mass Primaquine treatment intervention | WIP | August 2015 |
| `appveyor-build`   | Windows build system testing with Appveyor continuous integration | WIP        | June 2015       |
| `CERN-computing-challenge` | Build for CERN's computing challenge 2015  | closed without merge      | June 2015       |
| `travis-build` | Linux/OS X build system tests with Travis continuous integration | WIP | May 2015 |
| `parallel-run` | run tests in parallel with run.py | WIP/Undecided might be obsolete | May 2015 |
| `ross-stat-dump` | Special-use extra outputs | closed without merge | Sept 2014 |
| `DecisionTree` | Development of new health system model | merged | Sept 2014 |
| `s31-vivax` | Development of a simple Vivax model for OM | merged | Apr 2014 |
| `vaccine-schedules` | Alternative way of implementing vaccine repeat doses; a simpler solution was found | abandoned | Jan 2014 |
| `DIReview` | Review of "DescriptiveInfection" code | merged | Oct 2012 |
| `input_mode_host_seeking` | ? | closed/merged | Sept 2012 |
| `mosquito-elimination` | Pseudo-interventions to kill mosquitos | merged | June 2012 |
| `vec-lc` | Vector life-cycle development | merged | Apr 2012 |
| `vec-lifecycle` | Vector life-cycle development | closed/merged | Aug 2011 |

You can find a little more information about organisation of the repository in 
* the [readme file](https://github.com/SwissTPH/openmalaria/blob/master/README.md)
* and here the actual [branches](https://github.com/SwissTPH/openmalaria/branches)


Doxygen documentation
-------------

The OpenMalaria code is, to a large extent, documented with [Doxygen](http://www.doxygen.org/)-style comments. At one point in time this was used to generate HTML documentation of the code, but due to lack of use and some minor issues we no longer do this. It is suggested to read the code instead.

[Outdated documentation](http://www.malariacontrol.net/openmalaria/html/)

