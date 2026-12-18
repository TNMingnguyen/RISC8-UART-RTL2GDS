# RISC8 CPU + UART — RTL to GDSII (Sky130)

A small 8-bit CPU with a UART, written in Verilog and taken from RTL all the way to a GDSII layout with open-source tools on the SkyWater 130 nm PDK.

## Block diagram

```
 +--------------------------------------------------------+
 |                     risc8_uart_top                     |
 |                                                        |
 |  +-----------+     +--------------+     +-----------+  |
 |  | prog_rom  |---->|  risc8_core  |<--->| data_ram  |  |
 |  +-----------+     |  3-cycle     |     | 16 bytes  |  |
 |                    |  regfile x8  |     +-----------+  |
 |                    |  alu         |                    |
 |                    +------+-------+                    |
 |                           |                            |
 |               +-----------+-----------+                |
 |               |                       |                |
 |         +-----v-----+           +-----+-----+          |
 |         |  uart_tx  |           |  uart_rx  |          |
 |         +-----+-----+           +-----^-----+          |
 +---------------|-----------------------|----------------+
                 v tx                    | rx
```

## Design

| Item         | Value                                   |
|--------------|-----------------------------------------|
| CPU          | 8-bit, 3 cycles per instruction         |
| Registers    | 8 x 8-bit                               |
| Data RAM     | 16 bytes                                |
| UART         | 115200 baud, 8N1, TX + RX               |
| Test program | `programs/boot_echo.asm` (UART echo)    |
| PDK          | Sky130, `sky130_fd_sc_hd`               |
| Clock        | 5 ns (200 MHz) in `config.json`         |

## Results

| Check                  | Result                                 |
|------------------------|----------------------------------------|
| RTL simulation         | pass                                   |
| Synthesis area         | about 14,140 µm²                       |
| Equivalence (LEC)      | 306 / 306 points proven                |
| Gate-level simulation  | pass                                   |
| Layout                 | about 179 x 190 µm                     |

## Folders

| Folder         | What's inside                                   |
|----------------|-------------------------------------------------|
| `src/`         | RTL: core, ALU, regfile, ROM, RAM, UART TX/RX   |
| `tb/`          | Testbench                                       |
| `programs/`    | Assembly program for the CPU                    |
| `scripts/`     | Sim / synth / STA / LEC / GLS scripts, C++ tools|
| `constraints/` | SDC file                                        |
| `reports/`     | Synthesis, STA and LEC reports                  |
| `results/`     | Synthesized netlist                             |
| `sim/`         | GTKWave view scripts                            |

## How to run

```bash
make sim       # RTL simulation (Icarus Verilog)
make synth     # Yosys synthesis
make sta       # OpenSTA timing
make lec       # equivalence check RTL vs netlist
make gls       # gate-level simulation
make summary   # small C++ tool that prints a signoff summary

librelane config.json   # full RTL-to-GDSII flow
```

I also tried adding clock jitter in simulation and STA (`run_sim_jitter.sh`, `run_sta_jitter.sh`) to see how it eats into the timing slack.

`scripts/asm8.cpp` is a small assembler I wrote to turn the `.asm` program into ROM contents.

Note: `lib/` (Sky130 liberty file) and `runs/` (LibreLane output) are not in the repo because they are large.
