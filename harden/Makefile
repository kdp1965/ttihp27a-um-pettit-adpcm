# Harden tt_um_pettit_adpcm on IHP sg13cmos5l on this machine with LibreLane.
#
#   make harden TAG=t1 [OVERLAY=trial.json] [TO=OpenROAD.GlobalRouting]
#   make synth  TAG=s1          synthesis only: runs/s1/*-yosys-synthesis/reports/stat.rpt
#   make status RUN=runs/t1 ; make clean
#
# LibreLane and the tools come from the dev shell of a LibreLane checkout
# (LIBRELANE, 3.1 for the ihp-sg13cmos5l PDK), the PDK from PDK_ROOT (LibreLane
# fetches the version it pins into PDK_ROOT/ciel with ciel).
# Results: runs/<tag>/final/.
LIBRELANE ?= $(HOME)/projects/tiny_tapeout/librelane-3.1.0rc1
export PDK_ROOT ?= $(HOME)/projects/fossi
PDK = ihp-sg13cmos5l
TAG ?= $(shell date +%Y%m%d-%H%M%S)
TO ?=
OVERLAY ?=
CONF = $(if $(OVERLAY),--overlay=$(OVERLAY),)
FLOW = librelane --pdk-root $(PDK_ROOT) --pdk $(PDK) --hide-progress-bar --run-tag $(TAG)

ifeq ($(IN_NIX_SHELL),)
NIX_RUN = nix-shell $(LIBRELANE)/shell.nix --run
else
NIX_RUN = sh -c
endif

harden:
	$(NIX_RUN) "python3 configure.py $(CONF) && $(FLOW) $(if $(TO),--to $(TO),) config_merged.json"

synth:
	$(NIX_RUN) "python3 configure.py $(CONF) && $(FLOW) --to Yosys.Synthesis config_merged.json"

RUN ?=
status:
	python3 status.py $(RUN)

clean:
	rm -rf runs config_merged.json

.PHONY: harden synth status clean

# Copy a run's GDS, LEF and netlists to ../local_build/, for a gds workflow
# that publishes a local harden (TinyTapeout/tt-gds-action/custom_gds) instead
# of hardening on the runner:  make promote RUN=runs/t1
TOP = tt_um_pettit_adpcm
promote:
	@test -f $(RUN)/final/gds/$(TOP).gds || (echo "no final GDS in '$(RUN)'"; exit 1)
	mkdir -p ../local_build/gds ../local_build/lef ../local_build/nl ../local_build/pnl
	cp $(RUN)/final/gds/$(TOP).gds ../local_build/gds/
	cp $(RUN)/final/lef/$(TOP).lef ../local_build/lef/
	cp $(RUN)/final/nl/$(TOP).nl.v ../local_build/nl/
	cp $(RUN)/final/pnl/$(TOP).pnl.v ../local_build/pnl/

.PHONY: promote
