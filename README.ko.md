# KDT_CISC

[English](README.md) | **한국어**

8-bit CISC 프로세서 칩 설계: SAED 32nm 공정, 714 MHz 목표의 RTL-to-GDSII 전체 flow입니다.

인공지능 디지털 시스템반도체 R&D 설계 인력 양성 과정(Synopsys Academic & Research Alliances, 명지대학교, KDT)의 첫 번째 프로젝트입니다.

<div align="center">
<br/> <img src="https://img.shields.io/badge/프로젝트 기간-2026.3.30~2026.5.5-green?style=flat&logo=&logoColor=white" />
</div>

## 요약

| 항목 | 내용 |
|---|---|
| 설계 | 8-bit CISC 프로세서. RTL은 교육과정에서 제공받았고, 합성 전에 분석했습니다. |
| 공정 | SAED 32nm (교육용 PDK) |
| 목표 | 714 MHz (clock 주기 1.4 ns) |
| Scenario | MCMM 6개: 0.78 V / 0.85 V / 1.05 V × setup/hold |
| LVT cell 비율 | 17.86% (spec 25% 이하) |
| Sign-off | setup/hold timing, DRC, LVS, Formality LEC, multi-Vth, max fanout 충족 |

## 수행한 작업

- **GLS 디버깅.** pre-layout GLS에서 모든 register가 X가 되었습니다. 원인을 clock inverter `n_clk`까지 추적했습니다. flop 57개(57.7 fF)를 구동해 falling delay(0.855 ns)가 반주기(0.7 ns)보다 길었습니다. 합성 단계에서는 clock network의 DRC를 고치지 않고, 이 delay는 이후 CTS가 흡수하므로, 해당 delay 하나만 제외한 SDF로 netlist를 검증했습니다.
- **Constraint.** 단일 scenario 합성을 6개 MCMM scenario로 전환해, 합성과 P&R이 sign-off와 같은 조건으로 최적화하게 했습니다. 실제 floorplan을 반영하는 2nd-pass synthesis로 LVT 비율을 spec 안으로 맞췄습니다.
- **Sign-off.** 남은 violation은 PrimeTime DMSA와 IC Compiler II에 적용한 physically-aware ECO로 해결했습니다.
- **자동화.** 아래의 `cisc_orchestrator`를 만들었습니다.

## Flow와 tool

| 단계 | Tool |
|---|---|
| RTL simulation, GLS | VCS 2022.06, Verdi 2022.06 |
| Synthesis | Design Compiler 2016.03 |
| LEC | Formality 2022.03 |
| P&R | IC Compiler II 2022.03 |
| Parasitic extraction | StarRC 2022.03 |
| STA, ECO | PrimeTime 2016.06 |

## cisc_orchestrator

전체 flow를 실행하고 stage마다 결과를 판정하는 Python(Tkinter) 데스크톱 도구입니다.

- 위 6개 tool에 걸친 25개 stage를 순서대로 실행
- 각 log와 report를 parsing해 규칙에 따라 PASS/FAIL 판정: `check_routes`, `check_lvs`, `check_pg_drc`, `check_legality`, timing margin, equivalence 결과
- design cycle마다 21개 PPA 지표를 SQLite에 저장하고 cycle 간 변화를 그래프로 표시
- 이 설계의 전체 flow 실행 시간: 8분 44초
- Python 3의 Anaconda 기본 환경에서 실행

같은 도구를 다음 프로젝트 [KDT_ORCA](https://github.com/Minchan6847/KDT_ORCA)에서 재사용했습니다.

설계와 무관하게 쓸 수 있도록 분리한 독립 버전: https://github.com/Minchan6847/eda-flow-orchestrator

## Directory 구성

| Directory | 내용 |
|---|---|
| `rtl/` | Testbench. 프로세서 RTL(`rtl/cisc/cisc.v`)은 교육과정 제공 자료라 미포함 |
| `sdc/` | Timing and physical constraints(`sdc/cisc/`). 교육과정 제공 자료라 미포함 |
| `tcl/`, `sh/` | Flow script |
| `tools_cisc/` | tool별 작업 directory와 script. `vcs/src/`, `vcs/src_mod/`의 SAED32 cell model은 미포함 |
| `cisc_orchestrator/` | Flow 자동화 도구 |
| `document/` | 발표 자료와 대본, front-end와 back-end 보고서, timeline, block 사양 |
| `picture/` | front-end, back-end 작업 screenshot |
| `waveform/` | RTL 분석 중 그린 WaveDrom JSON |
| `verilog_pg/` | GLS에 쓰는 reference library Verilog. SAED32 EDK 라이선스상 미포함 |
| `lib/`, `tech/`, `TCAD/` | Library와 technology data. SAED32 EDK 라이선스상 미포함 |

내용이 빠진 각 폴더에는 그 이유를 설명하는 `README.md`가 남아 있습니다.

## 문서

`document/`에 있습니다.

- 발표 자료(PPT, PDF)와 대본
- Front-end 보고서, back-end 보고서
- 프로젝트 timeline
- CISC block 사양

요약한 내용은 포트폴리오에 있습니다: <https://minchan6847.github.io/#ko-cisc>.
