# Tools
VLIB = vlib
VMAP = vmap
VLOG = vlog
VSIM = vsim

# Default to GUI mode
.DEFAULT_GOAL := gui

# Paths and sources (Makefile lives in sim/, IP root is ..)
IP_DIR   = ..
SIM_DIR  = .
YML_FILE = $(IP_DIR)/src_files.yml
TOP_TB   = udma_gcd_top_tb
TB_SRCS  = $(IP_DIR)/rtl/testbench/udma_gcd_top_tb.sv
WAVE_DO  = $(SIM_DIR)/wave.do

# Extract file paths from src_files.yml and prefix with $(IP_DIR)/
RTL_SRCS := $(shell python3 -c 'import re, pathlib; txt = pathlib.Path("$(YML_FILE)").read_text(); m = re.search(r"files\s*:\s*\[(.*?)\]", txt, re.S); print(" ".join(f"$(IP_DIR)/{x.strip()}" for x in m.group(1).split(",") if x.strip()))')

# Library and output paths (all inside sim/)
LIB_NAME = work
LIB_PATH = $(SIM_DIR)/$(LIB_NAME)
INI_PATH = $(SIM_DIR)/modelsim.ini
LOG_PATH = $(SIM_DIR)/transcript
WLF_PATH = $(SIM_DIR)/vsim.wlf

VLOG_FLAGS = -sv +acc +incdir+$(IP_DIR)/rtl +incdir+$(IP_DIR)/rtl/testbench -modelsimini $(INI_PATH) -work $(LIB_PATH) -l $(LOG_PATH)
VSIM_FLAGS = -c -modelsimini $(INI_PATH) -l $(LOG_PATH) -wlf $(WLF_PATH) -do "run -all; quit -f"

.PHONY: all compile sim gui clean print-srcs

all: gui

print-srcs:
	@echo "RTL_SRCS = $(RTL_SRCS)"

$(LIB_PATH):
	$(VLIB) $(LIB_PATH)
	cp $(shell which vsim | xargs dirname)/../modelsim.ini $(INI_PATH) 2>/dev/null || touch $(INI_PATH)
	chmod u+w $(INI_PATH)
	$(VMAP) -modelsimini $(INI_PATH) $(LIB_NAME) $(LIB_PATH)

compile: $(LIB_PATH)
	$(VLOG) $(VLOG_FLAGS) $(RTL_SRCS) $(TB_SRCS)

# Batch (command-line) simulation
sim: compile
	$(VSIM) $(VSIM_FLAGS) $(LIB_NAME).$(TOP_TB)

# Interactive GUI simulation (loads wave.do if present; wait for manual Run)
gui: compile
	@if [ -f "$(WAVE_DO)" ]; then \
		$(VSIM) -gui -modelsimini $(INI_PATH) -l $(LOG_PATH) -wlf $(WLF_PATH) -do "do wave.do" $(LIB_NAME).$(TOP_TB) & \
	else \
		$(VSIM) -gui -modelsimini $(INI_PATH) -l $(LOG_PATH) -wlf $(WLF_PATH) $(LIB_NAME).$(TOP_TB) & \
	fi

clean:
	rm -rf $(LIB_PATH) $(INI_PATH) $(LOG_PATH) $(WLF_PATH) $(SIM_DIR)/wlft* $(SIM_DIR)/*.vstf
