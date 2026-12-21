GHDL ?= ghdl
FLAGS = --std=08
SOURCES = src/SC.vhd src/Shiftl.vhd src/Shiftr.vhd src/ULA.vhd src/reg8.vhd src/mux4_1.vhd src/soma_sub.vhd src/datapath.vhd src/bin2bcd.vhd src/bcd7seg.vhd src/FSM.vhd
TB = sim/fsm_tb.vhd

.PHONY: test clean
test:
	mkdir -p build
	$(GHDL) -a $(FLAGS) --workdir=build $(SOURCES) $(TB)
	$(GHDL) -e $(FLAGS) --workdir=build fsm_tb
	$(GHDL) -r $(FLAGS) --workdir=build fsm_tb --assert-level=error --wave=build/fsm_tb.ghw

clean:
	rm -rf build fsm_tb
