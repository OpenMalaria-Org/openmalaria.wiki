# Running your own simulations #

If you would like to run your own simulations, you can run them directly from the command line. To do this you should first install pre-built executables of **OpenMalaria** as described on the [Binaries](Binaries) page.
You then follow the instructions on the [UtilsRunning](UtilsRunning) page.  

An alternative (under development) is to run **OpenMalaria** within the [VecNet Transmission Simulator] (https://ci.vecnet.org/ts/). You will need VecNet login credentials for this.

(a further alternative for Windows or Linux users may be to install the compiled tool and the GUI [OpenMalariaTools](openmalariaTools).  This includes facilities for updating configuration files and running small simulation experiments comprising multiple scenarios.  However this is unmaintained. The [UtilsRunning](UtilsRunning) page also explains how to continue once you have installed **OpenMalaria** and to test small numbers of scenarios via the GUI). 

# Contributing to **OpenMalaria** development #

  * If you want to join the development effort, you can find the source code [here](Code#source-code).
  * To build the OpenMalaria executable from source, go [here](BuildSystem)

# Tools #

The configuration files for **OpenMalaria** are in XML format, which allows them to be edited by a text editor.  We recommend the following:

  * [Windows](UtilsWindows) — a convenient text editor, and archive tool
  * For MacOSX — handles archives fine but not necessarily XML files; dashcode (presumably part of [xcode](http://developer.apple.com/tools/xcode/)) can edit XML files but struggles with scripts. There are a number of other MacOSX editors [search for one](http://www.google.com/search?q=macosx+text+editor)
  * [run.py script](UtilsRunScripts#runpy) — sometimes useful for running test scenarios
  * [plotResult.py script](UtilsRunScripts#plotresultpy) — provides a quick way to plot outputs from one or a small number of scenarios

## Resources ##

  * [XML snippet library](snippets)
  * [Monitoring measures](XmlMonitoring)

Schema (XSD) files are also available. Files with names like `scenario_32.xsd` are the complete schema for some version while files like `scenario.xsd`, `demography.xsd` contain the latest version in multiple parts.

  * [Schema v30](https://github.com/SwissTPH/openmalaria/tree/schema-30.4/schema)
  * [Schema v32](https://github.com/SwissTPH/openmalaria/tree/schema-32/schema)
  * [Schema latest code (development version)](https://github.com/SwissTPH/openmalaria/tree/develop/schema)
