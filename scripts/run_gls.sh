#!/usr/bin/env bash
# run_gls.sh - gate-level simulation of a Sky130 netlist
#     LIB=$PWD/lib/sky130_fd_sc_hd__tt_025C_1v80.lib bash scripts/run_gls.sh
set -euo pipefail
cd "$(dirname "$0")/.."

NETLIST=${1:-results/risc8_uart_top.synth.v}
LIB=${LIB:-$PWD/lib/sky130_fd_sc_hd__tt_025C_1v80.lib}
YOSYS=${YOSYS:-yosys}

[ -f "$NETLIST" ] || { echo "ERROR: netlist not found: $NETLIST"; exit 1; }
[ -f "$LIB" ]     || { echo "ERROR: liberty file not found: $LIB"; exit 1; }
mkdir -p sim

$YOSYS -q -p "
    read_liberty -ignore_miss_func $LIB
    read_verilog $NETLIST
    hierarchy -top risc8_uart_top
    flatten
    opt_clean
    write_verilog -noattr sim/gate_flat.v
"
iverilog -g2005 -DGATE_LEVEL -o sim/gls_sim.out tb/tb_risc8_uart.v sim/gate_flat.v
cd sim && vvp -n gls_sim.out
