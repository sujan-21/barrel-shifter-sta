# Barrel Shifter – Static Timing Analysis using OpenSTA

## Project Overview

This project implements a Barrel Shifter in Verilog and performs Static Timing Analysis (STA) using OpenSTA.

The objective is to understand the STA flow, timing constraints, setup analysis, slack calculation and timing report generation.

## Tools and Technologies

- **Verilog HDL** – RTL design
- **Yosys** – Logic synthesis and technology mapping
- **OpenSTA** – Static Timing Analysis
- **TCL** – Flow automation
- **SDC** – Timing constraints
- **Nangate Open Cell Library** – Standard-cell timing models

## Repository Structure

```text
barrel-shifter-sta/
│
├── Design/
│   ├── barrel_shift.v
│   └── Net_list.v
│
├── Scripts/
│   ├── synth.tcl
│   └── sta.tcl
│
├── Constraints/
│   └── barrel_shift.sdc
│
├── Reports/
│   ├── timing_report.txt
│   ├── worst_slack.txt
│   └── tns_report.txt
│
└── README.md
```

## Design and Analysis Flow

1. Designed the Barrel Shifter using Verilog HDL.
2. Synthesized the RTL design using Yosys.
3. Generated a technology-mapped gate-level netlist.
4. Defined timing requirements using an SDC file.
5. Loaded the standard-cell Liberty library and mapped netlist into OpenSTA.
6. Performed maximum-delay timing analysis.
7. Generated timing reports.

## Timing Reports

The following reports are generated:

- **Timing Report:** Detailed timing paths, arrival times, required times and slack.
- **Worst Slack Report:** Identifies the worst maximum-delay slack.
- **TNS Report:** Reports Total Negative Slack.

## Key Learning Outcomes

- Understanding the Static Timing Analysis flow.
- Working with Liberty and SDC files.
- Understanding setup timing and slack.
- Automating STA using TCL scripts.
- Interpreting timing reports using OpenSTA.

## Note

The Nangate Open Cell Library is a separate dependency and is not included in this repository. A compatible Liberty file must be available locally to execute the STA flow.

## Author

Sujan
