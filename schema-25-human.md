# Generated schema 25 documentation (human)
This page is automatically generated from the following schema file: `scenario_25.xsd`.
I recommend against editing it because edits will likely be lost later.

Key:
```
  abc           required (one)
[ def ]         optional (zero or one)
( ghi )*        any number (zero or more)
( jkl )+        at least one
( mno ){2,inf}  two or more occurrences
```
# <a name="elt-human"></a> human
→ [scenario](schema-25#elt-scenario) → [model](schema-25#elt-model) → [human](#elt-human)
```xml
<human>
IN THIS ORDER:
|   <availabilityToMosquitoes ... /> 
| [ <weight ... /> ]
</human>
```
*  [availabilityToMosquitoes](#elt-availabilityToMosquitoes)
*  [weight](#elt-weight)

#### Documentation (type)

Parameters of host models.

# <a name="elt-availabilityToMosquitoes"></a> Availability to mosquitoes
→ [scenario](schema-25#elt-scenario) → [model](schema-25#elt-model) → [human](#elt-human) → [availabilityToMosquitoes](#elt-availabilityToMosquitoes)
```xml
<availabilityToMosquitoes
  [ interpolation=("none" or "linear") ] DEFAULT VALUE linear
  >
IN THIS ORDER:
| ( <group ... /> )+
</availabilityToMosquitoes>
```
*  [group](schema-25-intervs#elt-group-3)

#### Documentation (element)
**Units:** None
**Min:** 0
**Max:** 1


By age group data on availability of humans to mosquitoes relative
to an adult.

### Attributes
#### interpolation
```xml
interpolation=("none" or "linear")
```
**Units:** none

**Default value:** linear

Interpolation algorithm. Normally it is desirable for age-based
values to be continuous w.r.t. age. By default linear interpolation
is used.
With all algorithms except "none", the age groups are converted to a
set of points centred within each age range. Extra
points are added at each end (zero and infinity) to keep value
constant at both ends of the function. A zero-length age group may
be used as a kind of barrier to adjust the distribution; e.g. with
age group boundaries at 15, 20 and 25 years, a (linear) spline would
be drawn between ages 17.5 and 22.5, whereas with boundaries at
15, 20 and 20 years, a spline would be drawn between ages 17.5 and 20
years (may be desired if individuals are assumed to reach adult size
at 20).
Algorithms:
1. none: input values are used directly
2. linear: straight lines (on an age vs. value graph) are used to
interpolate data points.
# <a name="elt-weight"></a> Weight
→ [scenario](schema-25#elt-scenario) → [model](schema-25#elt-model) → [human](#elt-human) → [weight](#elt-weight)
```xml
<weight
  [ interpolation=("none" or "linear") ] DEFAULT VALUE linear
    multStdDev=double
  >
IN THIS ORDER:
| ( <group ... /> )+
</weight>
```
*  [group](schema-25-intervs#elt-group-3)

#### Documentation (element)
**Units:** kg
**Min:** 0


By age group data on human weight (mass).

### Attributes
#### interpolation
```xml
interpolation=("none" or "linear")
```
**Units:** none

**Default value:** linear

Interpolation algorithm. Normally it is desirable for age-based
values to be continuous w.r.t. age. By default linear interpolation
is used.
With all algorithms except "none", the age groups are converted to a
set of points centred within each age range. Extra
points are added at each end (zero and infinity) to keep value
constant at both ends of the function. A zero-length age group may
be used as a kind of barrier to adjust the distribution; e.g. with
age group boundaries at 15, 20 and 25 years, a (linear) spline would
be drawn between ages 17.5 and 22.5, whereas with boundaries at
15, 20 and 20 years, a spline would be drawn between ages 17.5 and 20
years (may be desired if individuals are assumed to reach adult size
at 20).
Algorithms:
1. none: input values are used directly
2. linear: straight lines (on an age vs. value graph) are used to
interpolate data points.
#### Standard deviation
```xml
multStdDev=double
```
**Units:** None
**Min:** 0


Each human is assigned a weight multiplier from a normal distribution
with mean 1 and this standard deviation at birth. His/her weight
is this multiplier times the mean from age distribution.
A standard deviation of zero for no heterogeneity is valid; a rough
value from Tanzanian data is 0.14.
