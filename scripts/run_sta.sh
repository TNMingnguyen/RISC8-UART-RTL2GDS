#!/usr/bin/env bash
# run_sta.sh - run OpenSTA on the synthesized netlist
# Run INSIDE the LibreLane tool shell after scripts/run_synth.sh:
#     bash scripts/run_sta.sh
set -euo pipefail
cd "$(dirname "$0")/.."
export LIB=${LIB:-$PWD/lib/sky130_fd_sc_hd__tt_025C_1v80.lib}

[ -f results/risc8_uart_top.synth.v ] || { echo "ERROR: run scripts/run_synth.sh first"; exit 1; }
[ -f "$LIB" ] || { echo "ERROR: liberty file not found: $LIB"; exit 1; }
mkdir -p reports

if command -v sta >/dev/null 2>&1; then
    sta -no_splash -exit scripts/sta.tcl | tee reports/sta_presynth.rpt
else
    openroad -no_splash -exit scripts/sta.tcl | tee reports/sta_presynth.rpt
fi
echo "Report saved: reports/sta_presynth.rpt"
