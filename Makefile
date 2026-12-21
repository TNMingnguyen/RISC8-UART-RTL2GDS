CXX      ?= g++
CXXFLAGS ?= -std=c++17 -O2 -Wall -Wextra

.PHONY: sim synth sta lec gls summary clean

sim:
	bash scripts/run_sim.sh

synth:
	bash scripts/run_synth.sh

sta:
	bash scripts/run_sta.sh

lec:
	bash scripts/run_lec.sh

gls:
	bash scripts/run_gls.sh

scripts/signoff_summary: scripts/signoff_summary.cpp
	$(CXX) $(CXXFLAGS) -o $@ $<

summary: scripts/signoff_summary
	./scripts/signoff_summary

clean:
	rm -f sim/*.vcd sim/*.out sim/gate_flat.v scripts/signoff_summary scripts/asm8
