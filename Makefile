SIM ?= iverilog

all: sim

sim:
	$(SIM) -g2012 -o alu_sim common_pkg.sv alu.sv alu_tb.sv
	vvp alu_sim

clean:
	rm -f alu_sim alu.vcd
