#!/usr/bin/env bash
# run_synth.sh - standalone Yosys synthesis to Sky130 standard cells
# Run INSIDE the LibreLane tool shell, from the project folder:
#     LIB=$PWD/lib/sky130_fd_sc_hd__tt_025C_1v80.lib bash scripts/run_synth.sh
set -euo pipefail
cd "$(dirname "$0")/.."

LIB=${LIB:-$PWD/lib/sky130_fd_sc_hd__tt_025C_1v80.lib}
YOSYS=${YOSYS:-yosys}

if [ ! -f "$LIB" ]; then
    echo "ERROR: liberty file not found: $LIB"
    exit 1
fi

mkdir -p results reports
SRC=$(ls src/*.v | tr '\n' ' ')

$YOSYS -l reports/synth.log -p "
    read_liberty -lib $LIB
    read_verilog $SRC
    synth -top risc8_uart_top -flatten -nofsm
    dfflibmap -liberty $LIB -dont_use *lpflow* -dont_use *probe*
    abc -D 5000 -liberty $LIB -dont_use *lpflow* -dont_use *probe* -showtmp
    hilomap -singleton -hicell sky130_fd_sc_hd__conb_1 HI -locell sky130_fd_sc_hd__conb_1 LO
    splitnets -ports
    opt_clean -purge
    tee -o reports/synth_stat.txt stat -liberty $LIB
    tee -o reports/synth_check.txt check -assert
    write_verilog -noattr -noexpr -nohex -nodec results/risc8_uart_top.synth.v
"

echo "Synthesis done."
echo "  Netlist : results/risc8_uart_top.synth.v"
echo "  Report  : reports/synth_stat.txt"
grep -E "Number of cells|Chip area" reports/synth_stat.txt || true
