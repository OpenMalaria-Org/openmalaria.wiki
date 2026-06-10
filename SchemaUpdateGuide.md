# Recent versions #

In most instances of recent versions, schemas are backwards-compatible, i.e. you only have to update the version numbers at the top. Schema translation tools have not been updated.

## Version 49.0

* `minInfectedThreshold` defaults to 0. You can remove it from the xml or keep it as it is.

* Remove `propInfected` and `propInfectious` parameters, as they are now hard-coded in the C++ code.
```XML
<anopheles mosquito="flavirostris" propInfected="0.078" propInfectious="0.000021">
```

* Remove the `growthRate` attribute from the `<demography>` element if it is present. Only constant population size was tolerated by OpenMalaria previously (zero growth rate), but now this constraint is enforced in the schema.

## Version 48.0

* Insert the following element:
```XML
<computationParameters iseed="1"/>
``` 
in the `<model>` section. For example, after `</human>` and before `<parameters>`. Then locate the `<parameters>` element and remove the iseed="1" attribute (now moved to `<computationParameters>`). It should look like this:
```XML
<parameters interval="5" latentp="15d">
```
* Remove any and all `include` attributes inside the `<parameters>` element. In recent versions of OpenMalaria, the `include` attribute did not do anything to change the behaviour of the simulation _regardless_ of whether its value was set to true or false. Now, its presence is strictly forbidden by the XML schema. For example, update
```XML
<parameter include="false" name="'-ln(1-Sinf)'" number="1" value="0.050736"/>
```
to
```XML
<parameter name="'-ln(1-Sinf)'" number="1" value="0.050736"/>`
```

As a starting point, you can use the [Example scenario](https://github.com/OpenMalaria-org/openmalaria/blob/schema-48.0/util/example/example_scenario.xml)

## Version 47.0

* Nothing to do but note that the minimum monthly EIR value is automatically set to 1% of the maximum EIR to help with seaosnality smoothing when using monthly values. This helps conserving the input seasonality in low EIR settings.
* The model option `<option name="HEALTH_SYSTEM_MEMORY_FIX" value="false"/>` must be set to false if used with the current base model.
* The name of the node`<fever>` was changed to `<uncomplicated>`.
  * It's attribute "lookBack" was renamed to "memory".
  * Whereas lookBack was mandatory, memory is optional.
  * So where one might have had `<fever lookBack="5d">` in v46, they could write `<uncomplicated memory="5d">` in newer versions (or leave out memory entirely).

## Version 46.0

* Progress information is disabled by default. Use the new `--progress` command-line option to enable it instead.
* The parameter used to make a decay function increase has been renamed from `complement` to `increasing`
* Minimum monthly EIR has been set to 1% of the maximum monthly EIR (nothing to do but be aware that using this version might produce slightly different results)

## Version 45.0

The `--deprecation-warnings` command-line option has been removed. Warnings are now shown by default. Instead, you can use `--no-deprecation-warnings` to hide them.
 
## Version 44.0

Backward-compatible with version 43, no changes required.

## Version 43.0

**propActive** can be used again, but it can only be set to either 0 or 1. Any other value will result in an initialization error.

## Version 42.0

**propActive** is no longer supported and is automatically forced to 1. To combine interventions, and in the situation where you want an all-over-the-night parameterisation (because some interventions are effective only part of the night time, e.g. LLINs which are effective only when the individual is in bed), the current workaround is to set propActive=1 and reduce the efficacy parameters (PA, PB, PC), possibly using several cohorts/GVIs if necessary.

## Version 40.0

This version introduced backwards-incompatible changes to the PK/PD parametrisations and to specification of normal and log-normal distributions.

Since LSTM have been testing and updating their parametrisations over the same time period, we recommend updating to the more recent version of the pharmacology snippet [not yet published].

The following table gives examples of how XML elements may need to be updated. In general, a `mean` attribute is required, while `distr` and `SD` (standard deviation) or `CV` (coefficient of variance) are only required for non-zero variance.

| Location | old version | new version | notes |
|----------|-------------|-------------|-------|
| Entomology | `<availabilityVariance value="0"/>` | `<availability/>` | Special case: `mean` is not used. In this example there is no variance. |
| ITN description | `<initialInsecticide mu="70" sigma="20"/>` | `<initialInsecticide mean="70" SD="20" distr="normal"/>` | |
| ITN description | `<insecticideDecay L="2.2" function="exponential" mu="-0.32" sigma="0.8"/>` | `<insecticideDecay L="2.2y" function="exponential" CV="0.946826741968"/>` | |
| ITN description | `<holeRate mean="0.9" sigma="0.8"/>` | `<holeRate mean="0.9" CV="0.946826741968" distr="lognormal"/>` | |
| ITN description | `<ripRate mean="0.7" sigma="0.8"/>` | `<ripRate mean="0.7" CV="0.946826741968" distr="lognormal"/>` | |
| Pharmacology / PD | `<IC50>0.02</IC50>` | `<IC50 mean="0.02"/>` | |
| Pharmacology / PD | `<vol_dist>300</vol_dist>` | `<vol_dist mean="300"/>` | |
| Pharmacology / PK | `<k mean="0.1" cv="1" distr="lnorm"/>` | `<k mean="0.1" CV="1" distr="lognormal"/>` | |
| Vivax | `<firstRelease mu="4.5294379" sigma="0.956" latentRelapseDays="10"/>` | `<firstReleaseDays mean="14.6" CV="1.22" distr="lognormal" latentRelapse="10"/>` | |
| Vivax | `<bloodStageLengthDays weibullScale="115.0582" weibullShape="2.331"/>` | `<bloodStageLengthDays scale="115.0582" shape="2.331" distr="weibull"/>` | |

Note that log-normals are now parametrised via `CV` (coefficient of variance, linear space), not `sigma` (log-space standard deviation). To convert:

`sigma = sqrt(log(1 + CV*CV))` 
`CV = sqrt(exp(sigma*sigma) - 1)`

### From schema-version 32 on #

Use this python script to translate old scenario XML's: [translateXML](https://github.com/SwissTPH/openmalaria.tools/blob/master/openmalaria/tools/translateXML.py)

(By @tph-thuering), **Need to be updated**

### Before schema-version 32 #

__Note: The following instruction are outdated__

#### Automatic schema version update

If you use some scenarios working with an older schema version, these can be updated with the schema translator. The translation may not work for all scenarios, but it will point out the area where it detects an  ambiguous situation, by either asking you to specify the value of a certain flag and then rerun the translator, or by pointing out where a manual edit in the scenario is required.

The schema translator can be used within [openmalariaTools](openmalariaTools) or as a stand-alone tool. Alternately ask your local software developer for help.

#### Stand-alone

You need Java version 7 or later (open a command prompt: does `java -version` or `java.exe -version` work and tell you it is version 7 (or 1.7) or later?). Then either [checkout the OpenMalaria code](https://github.com/OpenMalaria-org/openmalaria.git) and go to the util/SchemaTranslator directory or download the jar files from [this directory](https://github.com/OpenMalaria-org/openmalaria/tree/master/util/SchemaTranslator/bin) (optionally also a schema (.xsd) file). Create a `scenarios` directory and put the XML files there. Then run something like `java -jar bin/schema-translator.jar --help`.

You will likely need to either use `--no-validation` or `--schema-folder PATH` (substituting PATH with the location of the directory where the XSD file is). You may be asked to specify other options when you try running the tool; if so just add them to the command line and try again (no need to remove existing translated scenarios first).

#### Build and Install

Building the schema translator from sources:

  1. Check if JDK of at least version 5 is installed.
    * If it's not the case, download OpenJDK or Oracle's JDK
  1. Install the Kotlin compiler (version 0.5.748 in my case)
  1. Find the sources.
    * Clone the OpenMalaria source code, then find the schema translator source files in `util/SchemaTranslator`
  1. Build the sources.
    * in the sources folder do `./compile`

#### Usage

  1. Put the scenarios to be converted in the `scenarios` folder (sub-folders are fine too — directory structures are preserved)
  1. Run the program from terminal or command line with the command `java SchemaTranslator`
    * If running from another location, use `java -classpath path_to_schematranslator_folder SchemaTranslator`
    * other options can be used if necessary, as below
  1. Check warning/error messages in the program's output
  1. Use updated scenarios from the `translatedScenarios` folder

If you don't add any options, then the scenarios will be converted to the latest schema version.

#### Options

Below are some of the most useful options. To see a full list, run the schema translator with the help option: `java SchemaTranslator --help`

  * `--required_version XX`: The version number to update the scenarios to. By default, the latest schema version will be used.
  * `--current-schema --schema-folder ../../build/schema`: update to the latest development schema, which is at `../../build/schema/scenario_current.xsd`
  * `--no-validation`: if no xsd file is available, scenarios can still be translated with this option but standard XML schema checks can't be done
  * `--maxDensCorrection BOOL`: Update 12->13 requires this sometimes: set true to include bug fix, false to explicitly exclude it.
  * `--iptiSpOptionWithoutInterventions`: For scenarios with iptiDescription but without interventions, assume usage of the IPTI model was (t) intended or (f) a mistake.

