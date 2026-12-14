# MSc Thesis — Generative Voice Agents with Reasoning Capabilities on Edge Devices

> *"Agenti generativi con capacità di ragionamento e interfaccia vocale: implementazione e analisi sperimentale su dispositivi edge"*

- **Compiled Thesis (PDF):** [`build/main.pdf`](https://github.com/CatoMaior/MSc-Thesis/raw/main/build/main.pdf) (Cover page: [`build/coverpage.pdf`](https://github.com/CatoMaior/MSc-Thesis/raw/main/build/coverpage.pdf))
- **Companion Source Code:** **[`CatoMaior/edge-voice-agent`](https://github.com/CatoMaior/edge-voice-agent)**

> **Note:** The thesis manuscript is written in Italian.

---

## Overview

- **Author:** Pietro Firpo
- **Degree:** MSc in Electronic Engineering (*Laurea Magistrale in Ingegneria Elettronica*)
- **Institution:** University of Genoa (*Università degli Studi di Genova*) — Scuola Politecnica, DITEN
- **Academic Year:** 2024–2025
- **In collaboration with:** **STMicroelectronics S.r.l.**
- **Supervisors:** Prof. Riccardo Berta, Prof. Francesco Bellotti, Dott. Ing. Danilo Pietro Pau

This thesis investigates the feasibility, performance, and energy trade-offs of running an **end-to-end, cloud-free generative voice agent** entirely on edge hardware. The proposed pipeline integrates:

- **Speech-to-Text (STT):** [Moonshine](https://github.com/usefulsensors/moonshine) (ONNX Runtime)
- **Local LLM Reasoning:** [Granite 3.3 8B](https://huggingface.co/ibm-granite/granite-3.3-8b-instruct) via [Ollama](https://github.com/ollama/ollama)
- **Text-to-Speech (TTS):** [Piper](https://github.com/OHF-Voice/piper1-gpl)

The system is evaluated on two **Agentic Edge AI** use cases—a **smart thermostat** and a **smart washing machine**—and characterized quantitatively (memory footprint, latency / Real-Time Factor / throughput, power consumption, and energy efficiency) across three heterogeneous edge platforms:

1. **NVIDIA Jetson AGX Orin**
2. **Raspberry Pi 5**
3. **STMicroelectronics STM32MP257F-EV1**

---

## Companion Code Repository

All Python source code, setup scripts, benchmarks, and deployment configurations developed for this thesis are available in a separate public repository:

- **[`CatoMaior/edge-voice-agent`](https://github.com/CatoMaior/edge-voice-agent)**

It includes the end-to-end voice agent pipeline (`general`, `thermostat`, and `washing_machine` modes), hardware-specific setup scripts, and the characterization tooling used to collect the experimental results reported in the thesis.

---

## Repository Structure

```text
.
├── main.tex                    # Main LaTeX entrypoint
├── coverpage.tex               # Standalone cover page
├── Makefile                    # Build targets (builds into build/)
├── preamble/                   # Packages, custom commands, header/footer styles
├── chapters/                   # Title page, abstract, chapters 1–5, acknowledgments
├── appendices/                 # Appendix A (detailed STM32MP257F-EV1 measurements)
├── bib/                        # BibLaTeX bibliography (bibliografia.bib)
├── figs/                       # Figures, hardware photos, diagrams, and conference poster
└── build/                      # Compiled PDFs (main.pdf, coverpage.pdf)
```

---

## Building from Source

Requirements: a TeX Live distribution with `latexmk`, `pdflatex`, `biber`, and `biblatex`.

```bash
# Build both main.pdf and coverpage.pdf into build/
make

# Or build a single target
make main
make coverpage

# Remove LaTeX auxiliary files (keeps PDFs in build/)
make clean
```

---

## Related Dissemination

Part of this work was presented as a poster at the *Applications in Electronics Pervading Industry, Environment and Society* (**ApplePies**) conference in Turin (*"Turning a Thermostat into an Agent at the Edge"*; poster available at [`figs/poster.pdf`](figs/poster.pdf)).
