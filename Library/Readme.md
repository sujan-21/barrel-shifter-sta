# Standard Cell Libraries

## Overview

This directory is intended to contain the standard-cell Liberty library required for Static Timing Analysis of the Barrel Shifter design.

## Required Library

**NangateOpenCellLibrary_typical.lib**

The Nangate Open Cell Library provides standard-cell timing and electrical characteristics used by OpenSTA during timing analysis.

It includes information about:

- Standard-cell definitions
- Cell propagation delays
- Setup and hold timing constraints
- Pin capacitance
- Cell area
- Timing lookup tables

## Usage

The Liberty file is loaded by OpenSTA using the following TCL command:

```tcl
read_liberty ../Libraries/NangateOpenCellLibrary_typical.lib
```

## Note

The actual Liberty file is not included in this repository.

Users must obtain the library separately and place it in this directory before running the STA flow.

Please ensure that the applicable library licence permits any intended use or redistribution.
