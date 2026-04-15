<div align="center">
  <h1>DSP48A1 Module Implementation</h1>
  <p><strong>A Professional Synthesizable Verilog Implementation of a DSP Slice</strong></p>
</div>

<br />

## 📌 Project Overview
This repository contains the Register-Transfer Level (RTL) Verilog code, exhaustive testbenches, and verification environment for the **DSP48A1** math slice IP Block. Designed for high-performance digital signal processing applications, it models the complex arithmetic behavior, pre-adders, multipliers, and pipelining stages of standard FPGA DSP hardware slices.

## 🗂️ Directory Architecture
The project strictly follows an industry-standard directory schema for seamless continuous integration and EDA toolchain hand-offs:

- **`rtl/`** — Synthesizable Verilog source files (`DSP48A1.v` and `REG_MUX_BLOCK.V`).
- **`tb/`** — Simulation testbenches (`DSP48A1_TB.V`).
- **`docs/`** — Technical specifications, state models, and architectural documentation (`DSP48A1.pdf`).
- **`constraints/`** — Physical pin mapping and timing constraints (`Constraints_basys3.xdc`) targeting the Basys 3 development board.
- **`questasim_project/`** — Mentor Graphics / Questasim simulation environment and database (`work`, `.mpf`, `.cr.mti`).
- **`vivado_project/`** — Xilinx Vivado `.xpr` design suite data for physical synthesis and bitstream generation.
- **`qlint_project/`** — Siemens EDA / Questa Lint static code analysis rules, reports, and `.qverify` environments.
- **`reg_mux_block_project/`** — Modularized separation for the underlying register multiplexing blocks.

## 🛠️ Toolchain and Environment
This core relies on industry-standard EDA tools to ensure robust logic validation and maximum physical efficiency:
- **Simulation**: Mentor Graphics Questasim
- **Linting & Code Quality**: Siemens EDA Questa Lint (QLint) 
- **Synthesis & Implementation**: Xilinx Vivado

## 🚀 Getting Started

### 1. Verification and Simulation (Questasim)
You can directly run behavioral tests using the Questasim workspace:
1. Launch **Questasim**.
2. Navigate terminal to `questasim_project/` and open the existing project `.mpf`.
3. Compile all designs found in the `rtl/` directory alongside `DSP48A1_TB.V`.
4. Run `vsim` to inspect the arithmetic waveform results.

### 2. Static Code Analysis (Questa Lint)
Load the `.qverify` environment located inside `qlint_project/` through your **QLint GUI** to review strict RTL structural checks, automatic FSM extractions, and pipeline registers coverage. Lint reports (`lint.rpt`, `lint.db`) provide deep diagnostics into potential simulation/synthesis mismatches.

### 3. Synthesis (Vivado)
Open the pre-configured system project within `vivado_project/` using **Xilinx Vivado**. Note that the primary layout already points to the constraints required for mapping.
1. Double-click the Vivado `.xpr` project wrapper.
2. Select **Run Synthesis** to check netlist utilization, followed by **Run Implementation** for place-and-route evaluation.

---
*Maintained and structured for professional portfolio showcasing and ASIC/FPGA digital design principles.*
