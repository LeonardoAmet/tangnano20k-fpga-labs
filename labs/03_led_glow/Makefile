# SPDX-License-Identifier: MIT
# Makefile - Tang Nano 20K LED Glow (PWM)

DEVICE   := GW2AR-LV18QN88C8/I7
FAMILY   := GW2A-18C
BOARD    := tangnano20k

SRC_DIR  := src
CST_DIR  := constraints
BUILD    := build
BIT      := bit

TOP      := led_glow
SRC      := $(SRC_DIR)/$(TOP).v
CST      := $(CST_DIR)/tangnano20k.cst

YOSYS    := yosys
NEXTPNR  := nextpnr-himbaechel
PACKER   := gowin_pack
PROG     := openFPGALoader

JSON_SYN := $(BUILD)/$(TOP)_synth.json
JSON_PNR := $(BUILD)/$(TOP)_pnr.json
FS       := $(BIT)/$(TOP).fs

.PHONY: all bit synth pnr pack flash clean dirs

all: bit

bit: dirs synth pnr pack

$(JSON_SYN): $(SRC)
	@echo "\n[ YOSYS ] Synthesis HDL -> JSON"
	$(YOSYS) -p "read_verilog $(SRC); synth_gowin -family gw2a -top $(TOP) -json $(JSON_SYN)"

synth: $(JSON_SYN)

$(JSON_PNR): $(JSON_SYN) $(CST)
	@echo "\n[ NEXTPNR ] Place & Route"
	$(NEXTPNR) --json $(JSON_SYN) --write $(JSON_PNR) \
		--device $(DEVICE) \
		--vopt family=$(FAMILY) \
		--vopt cst=$(CST)

pnr: $(JSON_PNR)

$(FS): $(JSON_PNR)
	@echo "\n[ GOWIN_PACK ] Generating $(FS)"
	$(PACKER) -d $(FAMILY) -o $(FS) $(JSON_PNR)

pack: $(FS)

flash: $(FS)
	@echo "\n[ PROGRAM FPGA ]"
	$(PROG) -b $(BOARD) $(FS)

dirs:
	@mkdir -p $(SRC_DIR) $(CST_DIR) $(BUILD) $(BIT)

clean:
	rm -rf $(BUILD) $(BIT)
	@echo "\n[ CLEAN ] Removed temporary files."
