# RISC8 CPU + UART — RTL to GDSII (Sky130)

Author: Than Nguyen Minh Nguyen

A small 8-bit CPU with a UART, written in Verilog and taken from RTL all the way to a GDSII layout with open-source tools on the SkyWater 130 nm PDK.

## Block diagram

```
 +--------------------------------------------------------+
 |                     risc8_uart_top                     |
 |                                                        |
 |  +-----------+     +--------------+     +-----------+  |
 |  | prog_rom  |---->|  risc8_core  |<--->| data_ram  |  |
 |  | 256 x 16  |     |  3-cycle     |     | 16 bytes  |  |
 |  +-----------+     |  regfile x8  |     +-----------+  |
 |                    |  alu         |                    |
 |                    +------+-------+                    |
 |                           |  0xF0-0xF2                 |
 |               +-----------+-----------+                |
 |               |                       |                |
 |         +-----v-----+           +-----+-----+          |
 |         |  uart_tx  |           |  uart_rx  |          |
 |         +-----+-----+           +-----^-----+          |
 +---------------|-----------------------|----------------+
                 v tx                    | rx
```

## Design

| Item         | Value                                            |
|--------------|--------------------------------------------------|
| CPU          | 8-bit, 3 cycles per instruction (fetch, decode, execute) |
| Instructions | 16-bit, 16 opcodes (ALU, LDI/ADDI, LD/ST, branch, JMP, HALT) |
| Registers    | 8 x 8-bit, r0 always reads 0                     |
| Program ROM  | 256 x 16-bit                                     |
| Data RAM     | 16 bytes (0x00-0x0F)                             |
| UART         | 115200 baud, 8N1, TX + RX, mapped at 0xF0-0xF2   |
| Test program | `programs/boot_echo.asm`: prints "OK!" then echoes every byte it receives |
| PDK          | Sky130, `sky130_fd_sc_hd`                        |
| Clock        | 5 ns (200 MHz)                                   |

## Results

| Check                  | Result                                          |
|------------------------|-------------------------------------------------|
| RTL simulation         | TEST PASSED                                     |
| Synthesis              | 1,239 cells, about 14,140 µm²                   |
| STA (typical corner)   | setup slack +1.31 ns, hold slack +0.115 ns      |
| Equivalence (LEC)      | 306 / 306 points proven                         |
| Gate-level simulation  | TEST PASSED                                     |
| Layout (die)           | 178.5 x 189.2 µm                                |

## Jitter experiment

I added clock jitter in simulation and swept the clock uncertainty in STA to see how much margin the design has:

| Setup uncertainty | Setup WNS | Status   |
|-------------------|-----------|----------|
| 0.25 ns (SDC)     | +1.313 ns | MET      |
| 1.00 ns           | +0.563 ns | MET      |
| 1.50 ns           | +0.063 ns | MET      |
| 2.00 ns           | -0.437 ns | VIOLATED |

Hold breaks at 0.40 ns uncertainty. Full table in `reports/sta_jitter.rpt`.

## Folders

| Folder         | What's inside                                    |
|----------------|--------------------------------------------------|
| `src/`         | RTL: core, ALU, regfile, ROM, RAM, UART TX/RX    |
| `tb/`          | Self-checking testbench                          |
| `programs/`    | Assembly program for the CPU                     |
| `scripts/`     | Sim / synth / STA / LEC / GLS scripts, C++ tools |
| `constraints/` | SDC file                                         |
| `reports/`     | Synthesis, STA and LEC reports                   |
| `results/`     | Synthesized netlist                              |
| `sim/`         | GTKWave view scripts                             |

## How to run

```bash
make sim       # RTL simulation (Icarus Verilog)
make synth     # Yosys synthesis
make sta       # OpenSTA timing
make lec       # equivalence check RTL vs netlist
make gls       # gate-level simulation
make summary   # C++ tool that prints a signoff summary of the LibreLane run

librelane config.json   # full RTL-to-GDSII flow
```

`synth`, `sta`, `lec` and `gls` need the Sky130 liberty file `sky130_fd_sc_hd__tt_025C_1v80.lib` in `lib/` (not included because of its size).

`scripts/asm8.cpp` is a small assembler I wrote. It turns `programs/boot_echo.asm` into `src/prog_rom.v`:

```bash
g++ -std=c++17 -O2 -o scripts/asm8 scripts/asm8.cpp
./scripts/asm8 programs/boot_echo.asm src/prog_rom.v
```

LibreLane output (`runs/`) and waveform files are not in the repo.
