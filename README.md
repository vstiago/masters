# Evolutionary Algorithms for Frequency & Phase Estimation in FPGAs

Archive of my Master's degree research at **ICMC-USP** (Instituto de Ciências Matemáticas e de Computação, Universidade de São Paulo — São Carlos, Brazil), covering work developed between **2006 and 2014**, including undergraduate research (IC/FAPESP) that led directly into the thesis.

- **Author:** Tiago Vieira da Silva
- **Advisor:** Prof. Dr. Alexandre Cláudio Botazzo Delbem
- **Archive Page (GitHub Pages):** [Português](https://vstiago.github.io/masters/) · [English](https://vstiago.github.io/masters/en/)
- **Dissertation (official USP record):** [Biblioteca Digital de Teses e Dissertações — USP](http://www.teses.usp.br/teses/disponiveis/55/55134/tde-14012014-105606/pt-br.php)
- **Original plain-text notes:** The original [README](README) is preserved untouched.

---

## About the Algorithm (`aemt`)

The `src/` directory contains the hardware-oriented C implementation of the **AEMT** (*Algoritmo Evolutivo Multiobjetivo com Tabelas* / Multi-objective Evolutionary Algorithm with Tables), written alongside the VHDL/FPGA frequency-relay implementation.

Key design characteristics (see [`src/definitions.h`](src/definitions.h) and [`src/main.c`](src/main.c)):

- **Sliding-window estimation:** Estimates frequency (**55–65 Hz**), phase angle, and amplitude of three-phase power-system signals over consecutive 16-sample windows (`WINDOW_SIZE = 16`, `SAMPLING_FREQUENCY = 769.230769 Hz`).
- **Hardware-friendly fixed-point arithmetic:** Uses integer representations and bit-shift operations (`P_FREQ = 30`, `P_AMPL = 16`, `P_FASE = 16`, `P_SENO = 16`, `P_SINAL = 16`) so the logic maps cleanly to FPGA hardware (`ANGLE_CALC` and `SINAL_CALC` macros).
- **Multi-population table architecture:** Evaluates three individual phases plus a combined population (`PHASE_NUMBER = 3`, `POPULATION_NUMBER = 4`, `POPULATION_SIZE = 5`, `GENERATION_NUMBER = 5000`).
- **Generator-inertia regularization:** Bounds the frequency search interval `[f_min, f_max]` between consecutive windows using physical inertia constraints (`GENERATOR_INERTIA_H = 3`, `BASIC_INERTIA = 1742040`).

---

## Build & Usage

Originally developed and tested on Linux (should also build on Windows with MinGW/MSYS or WSL).

### Compile `aemt`

```bash
make
```

This compiles `src/*.c` into object files under `obj/` and produces `bin/aemt`. To remove build artifacts:

```bash
make clean
```

### Run

```bash
./bin/aemt data/phase_a.mif data/phase_b.mif data/phase_c.mif
```

### Helper Scripts (`scripts/`)

- [`scripts/geramif.c`](scripts/geramif.c) — Converts raw waveform `.txt` files into `.mif` input files (kept outside `src/` so `Makefile`'s `wildcard src/*.c` does not hit duplicate `main()` symbols).
- [`scripts/run-aemt.sh`](scripts/run-aemt.sh) — Example shell script demonstrating the `geramif` + `aemt` pipeline.
- [`scripts/gnuplot/`](scripts/gnuplot/) — Gnuplot and batch scripts used to plot frequency, phase, amplitude, and sliding-window figures.

---

## Repository Structure

| Path | Description |
| --- | --- |
| [`src/`](src/) | C source code for the evolutionary estimator (`main.c`, `ga.c`, `data.c`, headers). |
| [`Makefile`](Makefile) | Build file for compiling `bin/aemt`. |
| [`bin/`](bin/), [`obj/`](obj/) | Build output directories (tracked via `.gitkeep`). |
| [`data/`](data/) | Three-phase input waveforms (`phase_{a,b,c}.mif`), AGDMO cases (`agdmo-20/`, `agdmo-5/`), result plots (`plots-agdmo/`), and May 2014 simulation data (`simulations-2014/`). |
| [`scripts/`](scripts/) | Auxiliary tools: `geramif.c`, `run-aemt.sh`, and `gnuplot/` plotting scripts. |
| [`vhdl/`](vhdl/) | FPGA/VHDL implementations (`rele.vhdl`, `rele_2011.vhdl`, `prj_rele833/`, `prj_rele_Serial_ok.qar`, `nde.vhd`, `prj_rele.qpf`, `ReleDesc.odt`, `vhdls.rar`). |
| [`thesis/`](thesis/) | Revised dissertation PDF ([`dissertaçãoTVS.pdf`](thesis/dissertaçãoTVS.pdf)), LaTeX source ([`latex/`](thesis/latex/)), qualification ([`qualificacao/`](thesis/qualificacao/)), and defense slides/animations ([`defesa/`](thesis/defesa/)). |
| [`papers/`](papers/) | Manuscripts, LaTeX sources, figures, and PDFs organized by venue (2007–2013). |
| [`ic-fapesp/`](ic-fapesp/) | Undergraduate research (2006–2008): FAPESP proposals/reports and SIICUSP posters & abstracts. |
| [`README`](README) | Original plain-text README preserved intact. |
| [`INVENTARIO.md`](INVENTARIO.md) | File-count and size inventory of the tracked repository. |

> **Note:** Third-party reference theses/papers, publisher-copyrighted final PDFs, and internal coauthor review drafts are intentionally excluded from this public repository via [`.gitignore`](.gitignore).

---

## Dissertation, Qualification & Defense

- **Title:** *Algoritmos evolutivos como estimadores de frequência e fase de sinais elétricos: métodos multiobjetivos e paralelização em FPGAs* (ICMC-USP, São Carlos, 2013)
- **Dissertation PDF (revised, Nov 2013):** [`thesis/dissertaçãoTVS.pdf`](thesis/dissertaçãoTVS.pdf)
- **LaTeX Source:** [`thesis/latex/`](thesis/latex/) (build artifacts cleaned)
- **Qualification (2010–2011):** [`thesis/qualificacao/`](thesis/qualificacao/) — research proposal, qualification text (`QualificaçãoTVS.pdf`), and presentation slides (`QualificaçãoTVS.odp`)
- **Defense (Sep 2013):** [`thesis/defesa/`](thesis/defesa/) — defense slides (`defesa_tvs.odp`), abstract (`resumo.docx`), and animated GIF examples (`exemplo/`)
- **Official Record:** http://www.teses.usp.br/teses/disponiveis/55/55134/tde-14012014-105606/pt-br.php

---

## Publications

### Published IEEE Articles

- **COURY, D. V.; DELBEM, A. C. B.; CARVALHO, J. R.; OLESKOVICZ, M.; SIMÕES, E. V.; BARBOSA, D. A.; SILVA, T. V.** *Frequency estimation using a genetic algorithm with regularization implemented in FPGAs.* IEEE Transactions on Smart Grid, vol. 3, no. 3, 2012, pp. 1353–1361. DOI: [10.1109/TSG.2012.2198675](https://doi.org/10.1109/TSG.2012.2198675) (See [`papers/2012-ieee-smart-grid/README.md`](papers/2012-ieee-smart-grid/README.md).)
- **COURY, D. V.; OLESKOVICZ, M.; DELBEM, A. C. B.; SIMÕES, E. V.; SILVA, T. V.; CARVALHO, J. R.; BARBOSA, D.** *Genetic Based Algorithm for Frequency Relaying Using FPGAs.* In: IEEE PES General Meeting, Calgary, 2009, pp. 1–8. DOI: [10.1109/PES.2009.5275416](https://doi.org/10.1109/PES.2009.5275416)
- **COURY, D. V.; OLESKOVICZ, M.; DELBEM, A. C. B.; SIMÕES, E. V.; SILVA, T. V.; CARVALHO, J. R.; BARBOSA, D.** *Frequency Relaying based on Genetic Algorithm Using FPGAs.* In: XV International Conference on Intelligent System Application to Power Systems (ISAP), Curitiba, 2009, pp. 1–7. DOI: [10.1109/ISAP.2009.5352830](https://doi.org/10.1109/ISAP.2009.5352830)
- **SOUZA, S. A.; OLESKOVICZ, M.; COURY, D. V.; SILVA, T. V.; DELBEM, A. C. B.; SIMÕES, E. V.** *FPGA – Implementation of genetic algorithms for frequency estimation in power systems.* In: IEEE Power & Energy Society General Meeting, Pittsburgh, PA, USA, 2008, pp. 1–6. DOI: [10.1109/PES.2008.4596275](https://doi.org/10.1109/PES.2008.4596275)

### Archived Paper Materials (`papers/`)

- [`papers/2007-iecon/`](papers/2007-iecon/) — IECON 2007 paper and FPGA/GA description document.
- [`papers/2008-2009-reconfig/`](papers/2008-2009-reconfig/) — ReConFig 2008/2009 article PDF.
- [`papers/2012-ieee-smart-grid/`](papers/2012-ieee-smart-grid/) — Citation and copyright notice (publisher PDF omitted per IEEE policy).
- [`papers/2012-wtd/`](papers/2012-wtd/) — Workshop of Theses and Dissertations (WTD 2012) paper (`paperTVS.pdf`).
- [`papers/2013-ieee-multiobjective/`](papers/2013-ieee-multiobjective/) — Multi-objective IEEE submission (`SilvaTV_IEEE2013.pdf`), review proof, comparison spreadsheet, and LaTeX/EPS sources.

---

## Undergraduate Research (IC / FAPESP, 2006–2008)

Earlier work that laid the foundation for the FPGA implementation and evolutionary relay algorithms is organized under [`ic-fapesp/`](ic-fapesp/):

- **[`bolsa-1-2006-2007/`](ic-fapesp/bolsa-1-2006-2007/)** — FAPESP grant `2006/04290-0` proposal and final reports (`.odt` and `.pdf`).
- **[`bolsa-2-2007-2008/`](ic-fapesp/bolsa-2-2007-2008/)** — FAPESP grant `2007/05578-0` proposal, partial report PDF, and final report (`.odt`).
- **[`siicusp-e-apresentacoes/`](ic-fapesp/siicusp-e-apresentacoes/)** — SIICUSP 2007 & 2008 abstracts, posters (`.odg`/`.svg`), and presentation slides.
