# KDT_CISC

8-bit CISC processor chip design: the full RTL-to-GDSII flow in SAED 32 nm with a 714 MHz target.

First project of the AI Digital System Semiconductor R&D Design Program (Synopsys Academic & Research Alliances and Myongji University, KDT).

<div align="center">
<br/> <img src="https://img.shields.io/badge/프로젝트 기간-2026.3.30~2026.5.5-green?style=flat&logo=&logoColor=white" />
</div>

> 한국어 요약: 8-bit CISC 프로세서를 SAED 32nm, 714 MHz 목표로 RTL부터 GDSII까지 구현한 KDT 교육과정 첫 번째 프로젝트입니다. RTL은 제공받아 분석했고, 합성부터 sign-off까지 직접 수행했습니다.

## Summary

| Item | Value |
|---|---|
| Design | 8-bit CISC processor. The RTL was supplied by the program; I analyzed it before synthesis. |
| Process | SAED 32 nm (educational PDK) |
| Target | 714 MHz (1.4 ns clock period) |
| Scenarios | Six MCMM scenarios: 0.78 V, 0.85 V and 1.05 V, each for setup and hold |
| LVT cell ratio | 17.86% against a limit of 25% |
| Sign-off | Setup and hold timing, DRC, LVS, Formality LEC, multi-Vth and max fanout all met |

## What I worked on

- **Gate-level simulation debugging.** In pre-layout GLS every register went to X. I traced it to the clock inverter `n_clk`: its falling delay (0.855 ns) was longer than the half period (0.7 ns) because it drove 57 flops (57.7 fF). Synthesis does not fix design rules on the clock network, and clock tree synthesis absorbs this delay later, so I verified the netlist with an SDF that excludes that one delay.
- **Constraints.** Moved synthesis from a single scenario to six MCMM scenarios so that synthesis and place and route optimize against the same conditions as sign-off. A second synthesis pass that reads the real floorplan brought the LVT ratio within its limit.
- **Sign-off.** Closed the remaining violations with PrimeTime DMSA and a physically aware ECO applied in IC Compiler II.
- **Automation.** Wrote `cisc_orchestrator`, described below.

## Flow and tools

| Step | Tool |
|---|---|
| RTL and gate-level simulation | VCS 2022.06, Verdi 2022.06 |
| Synthesis | Design Compiler 2016.03 |
| Equivalence checking | Formality 2022.03 |
| Place and route | IC Compiler II 2022.03 |
| Parasitic extraction | StarRC 2022.03 |
| Static timing analysis and ECO | PrimeTime 2016.06 |

## cisc_orchestrator

A Python (Tkinter) desktop tool that runs the whole flow and judges each stage.

- Runs 25 stages in order across the six tools above
- Parses each log and report and decides PASS or FAIL by rule: `check_routes`, `check_lvs`, `check_pg_drc`, `check_legality`, timing margins and equivalence results
- Stores 21 PPA metrics per design cycle in SQLite and plots them across cycles
- Full flow for this design: 8 minutes 45 seconds
- Runs in the default Anaconda environment with Python 3

The same tool was reused for the next project, [KDT_ORCA](https://github.com/Minchan6847/KDT_ORCA).

## Directory map

| Directory | Contents |
|---|---|
| `rtl/` | Processor RTL |
| `sdc/` | Timing constraints |
| `tcl/`, `sh/` | Flow scripts |
| `tools_cisc/` | Working directories and scripts for each tool |
| `cisc_orchestrator/` | Flow automation tool |
| `document/` | Presentation slides and script, front-end and back-end reports, timeline, block specification |
| `picture/` | Screenshots from the front-end and back-end work |
| `waveform/` | WaveDrom JSON drawn during RTL analysis |
| `verilog_pg/` | Reference library Verilog used in gate-level simulation |
| `lib/`, `tech/`, `TCAD/` | Library and technology data |

## Documents

In `document/`:

- Presentation slides (PPT, PDF) and script
- Front-end report and back-end report
- Project timeline
- Specification of the CISC block

A shorter write-up is on my portfolio: <https://minchan6847.github.io/#cisc>.
