# Micro-GPGPU SoC

A custom 4-SM SIMD General-Purpose GPU (GPGPU) System-on-Chip written in Verilog HDL, targeting the Xilinx PYNQ-Z2 (Zynq-7020 FPGA).

## Architecture Overview

![Micro-GPGPU SoC Architecture](docs/architecture.svg)

| Component | Quantity | Hardware Role |
| :--- | :---: | :--- |
| **GPC / Top Level** | 1 | Top-level wrapper with AXI BRAM interface and Warp Scheduler |
| **Streaming Multiprocessors (SM)** | 4 | Independent compute clusters with Shared Memory and RT Core |
| **Warps** | 16 (4 per SM) | SIMD dispatchers managing vector register files |
| **CUDA Cores** | 64 (4 per Warp) | 16-bit signed integer ALUs (ADD, SUB, MUL, AND, OR, XOR, SLL) |
| **Tensor Cores** | 16 (1 per Warp) | 2x2 systolic array matrix-vector multipliers (8-bit inputs, 16-bit outputs) |
| **RT Cores** | 4 (1 per SM) | Fixed-function 3D ray-normal dot product units |

### Estimated Zynq-7020 DSP Utilization
- 64 CUDA Cores: 64 DSPs
- 16 Tensor Cores: 64 DSPs
- 4 RT Cores: 12 DSPs
- **Total:** 140 / 220 DSP slices (~63.6%)

## Directory Structure
- `docs/` - Architecture diagram (`architecture.svg`)
- `rtl/` - Synthesizable Verilog RTL modules
- `tb/` - ModelSim testbench (`tb_gpu.v`)

## Instruction Format (32-bit)
`[31:28] Opcode | [27:24] Dest Reg | [23:20] Src1 Reg | [19:16] Src2 Reg | [15:0] Reserved`

- `0x0`: ADD
- `0x1`: SUB
- `0x2`: MUL
- `0x3`: AND
- `0x4`: OR
- `0x5`: XOR
- `0x6`: SLL
- `0xF`: HALT

## Simulation
Verified in ModelSim Intel FPGA Starter Edition using `tb/tb_gpu.v` at 100 MHz (10 ns clock period).
