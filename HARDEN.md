# Harden log

Local LibreLane 3.1 runs (`harden/`, IHP-Open-PDK ihp-sg13cmos5l, the version LibreLane pins) of
tt_um_pettit_adpcm on the ttihp27a micro tile. The design is the sky130 / gf180mcu Micro ADPCM,
its 16-bit codec, with every flop but the PWM's on the asynchronous reset; the recipe is
`src/config.json`, `src/tt_um_pettit_adpcm.sdc` and, for the published build, the margin-stripe
tile of `harden/trials/trial_margin16.json` through `harden/flow.py` (the last section). From
2026-12-25 to 2026-12-26 the design was a 12-bit codec, the only one that fit the tile as the
shuttle lays it out; the sections in between say why, and how the margin stripes undid that.

## The tile (2026-12-25)

The sg13cmos5l micro tile is 86.40 x 68.04 um: a core of 16 rows of 168 sites (0.48 x 3.78 um),
4877 um2, all of it placeable (no blockage in the DEF, fixed-instance area 0), with signal
routing on Metal1 to Metal3 and the pins on Metal3 at the right edge. One pair of 1.2 um Metal2
power stripes at each end of the core ties the Metal1 rails together; they are not blockages
either, though the detailed placer's "blocked layers" check refuses some cells under them. The library has no plain flop: the smallest, dfrbpq_1, is 49.0 um2 (sky130's dfxtp_1
is 20.0, gf180's dffq_1 63.7); a nand2_1 is 7.26 (3.75 / 11.0), an xor2_1 14.5, a mux2_1 18.1.

## Runs

| run | synth um2 | result |
|-----|-----------|--------|
| s1 | 5372 | LibreLane 3.1's default strategy, DELAY 4: 58 dfrbpq_1 2841 um2, 58 tiehi 421 (one per flop's RESET_B pin: the library has no flop without one), 243 of buffers |
| s_area0 .. s_area3 | 4715 | AREA 0 to 3 give one and the same netlist: the ties stay, the buffers go. The recipe is AREA 0 since |
| h1 | 4715 | the AREA 0 netlist hardened: stopped at global placement, GPL-0301, utilization 102.2%. The placer's figure is the cell area plus its pin-density inflation (about 226 um2) over the whole 4877 um2 core; 4715 alone is 96.7% |
| s_async | 4327 | `trials/tt_um_pettit_adpcm_async.v`: every flop but the PWM's on an asynchronous rst_n, so 57 tie cells go (-414) and the synchronous-reset gating with them; the logic itself came out 26 um2 larger. 88.7% of the core before any buffer (93.4% in the placer's inflated figure) |
| h2 | 4327 | the variant at target density 96: repair_design inserted 15 fanout buffers (MAX_FANOUT 24), 4436 um2 = 91.0%, and the legalizer did not converge (DPL-0033: 4 overlaps, 4 padding, 8 blocked-layer cells) |
| h3 | 4327 | h2 with CLOCK_UNCERTAINTY_CONSTRAINT 0.1 ns instead of the PDK's 0.25: the same failure at the same step (the hold repair, which the uncertainty drives, was never reached) |

The MicroCPU (ttgf26e-um-pettit-microcpu, 6140 um2 on gf180) synthesizes to 4311 um2 on
sg13cmos5l with the same recipe: 40 dfrbpq_1 1960, 25 tiehi 181, logic 2170. 93% of the same
core.

## Where that leaves the port (2026-12-25)

The sg13cmos5l micro tile's core is 4877 um2, and a design has to stay near 85-90% of that
after the flow's fanout, clock and hold buffers to legalize and route (91% did not legalize). With a
49 um2 flop that is roughly 40 flops and 1000 um2 of logic. The decoder is 58 flops (2841 um2,
58% of the core by themselves) and 1480 um2 of logic; the sky130 micro tile (2999 um2 of core,
a 20 um2 flop) took it at 88% utilization, the gf180 one (8495 um2, a 63.7 um2 flop) at 85%.
Nothing in the recipe closes a 20% gap: the ties and the strategy were worth 1057 um2 together
and the design is still 89% of the core before the flow adds anything.

Or the design unchanged on a 1x1 tile (202.08 x 154.98 um, about 27K um2 of core), where it is
16% of the area and the micro tile's whole question disappears; the MicroCPU would share such
a tile with room to spare.

## The 12-bit design hardened (2026-12-25)

Ken chose the 12-bit codec (14 bits would have sounded the same and saved nothing).  The design
is now src/tt_um_pettit_adpcm.v with 12-bit registers, a 12-clock pass, a 24-clock PWM period
(1.33 MHz at 32 MHz) and the range 0..0xBFF around 0x600 (a 5-bit duty saturates at 23 of 24;
0x600 is duty 12, the 50% that the pin also shows in reset); tools/uadpcm.py, test/model.py and
test/test.py are the 12-bit codec, the datasheet and the READMEs say so, and the streams are no
longer those of the sky130 and gf180 chips.  The bench passes (3000 samples, 388,096 clocks, 0
mismatches, the PWM's 768-clock high time equal to the top 10 bits).  Synthesis 3972 um2, 50
flops (211 cells, one tiehi).

| run | change | result |
|---|---|---|
| r1 | the design as is (clock uncertainty 0.25 ns) | 83.2% after placement, 86.6% after the 9 clock buffers, then the post-CTS hold repair inserted 62 dlygate4sd3 (900 um2): 107.3%, DPL-0038. The hold "skew" of 0.31 ns was 0.25 of uncertainty, 0.03 of CRPR and 0.03 of real skew; 23 shift-register neighbours at -0.08 ns worst (typical), 47 at -0.11 (fast) |
| r2 | CLOCK_UNCERTAINTY_CONSTRAINT 0.1 | no hold violation at typical (+0.07); the repair still found 20 endpoints under its 0.04 margin at the fast corner and inserted 20 dlygates: 93.3%, DPL-0033 |
| r3 | src/tt_um_pettit_adpcm.sdc (base.sdc with `set_clock_uncertainty -hold 0.05`, setup 0.25 as before) as PNR_SDC_FILE and SIGNOFF_SDC_FILE; EXTRA_EXCLUDED_CELLS the three dlygates | CLEAN: 84.9% after placement (13 fanout buffers in 4 nets), 88.2% after CTS, no hold buffer; router 262 301 324 151 91 70 63 32 30 30 7 7 0 (13 iterations); route DRC 0, Magic DRC 0, LVS 0, antenna 0, slew 0; hold +0.063 fast / +0.120 typ / +0.216 slow; setup +21.9 ns at slow; 4302 um2 of standard cells, wire 8663 um; the gate-level bench passes on final/nl (0 mismatches) |

Why the hold uncertainty: 0.25 ns is LibreLane's one number for setup and hold.  For hold on a
shift register, launch and capture are the same clock edge through a two-level tree inside an
86 um tile, the analysis has the tree's real skew (0.03 ns) and the 5% derates already separate
the two paths; 0.05 ns on top covers what is left.  Setup has 22 ns of slack and keeps 0.25.
The shuttle's flow reads the same src/config.json and SDC.

### The shuttle's own flow and the precheck (2026-12-25)

`tt/tt_tool.py --pdk ihp-sg13cmos5l --create-user-config --harden` (tt-support-tools main, the
container's micro configuration; `make ttharden` in harden/) reproduced r3 to the digit: the
same netlist, placement, router trail (262 ... 7 7 0) and signoff, hold +0.063 ns, 88.2%.  The
precheck on its GDS passed every check (pin labels, the sg13cmos5l KLayout DRC, zero area,
the micro tile's forbidden layers, pins, boundary, cell names, the netlist's syntax):
`make precheck RUN=../runs/wokwi`.  The two traps: the precheck reads the PDK's name from the
environment variable PDK (the default is sky130A), and wants the GDS in a submission-shaped
directory (gds/, lef/, the netlist as gds/<top>.v) with an info.yaml above it; the tool's
`python -m librelane` must find the nix shell's python first on the PATH and yowasp-yosys from
the tools' venv after it.

### The shuttle's runner failed where r3 passed: the tile's usable area (2026-12-26)

The first push's gds workflow (tt-gds-action@ttihp27a, LibreLane 3.1.0) failed in OpenROAD.CTS
with DPL-0033: its global placement came out a little different from the local one (HPWL 2944
vs 2926 um, two overflowed bins), and after the clock buffers, at 88.4%, the legalizer could
not place one xnor2 (`_262_`) anywhere its Metal1 pins would not short to the power stripes'
via metal ("Blocked layers check failed").  Eight local draws of r3's recipe through CTS
(PL_TARGET_DENSITY_PCT 90 / 91 / 93 / 94, and 88 / 90 / 92 / 94 with PL_ROUTABILITY_DRIVEN
off; harden/trials/trial_d*.json, trial_nr*.json) legalized in four and failed in four, with
no pattern in the density or the routability mode.  r3 was a coin flip.

Why it is so tight: no logic cell is ever placed in the 8 leftmost or the 8 rightmost site
columns of any row, in r3's placement or the runner's.  Those columns are under the pairs of
Metal2 power stripes (x 3.84-6.96 and 80.64-83.76 um) whose Via1 arrays to the Metal1 rails
the legalizer keeps pins away from.  16 of 168 sites in each of the 16 rows, 464 um2, 9.5% of
the core: the usable core is 4413 um2, and r3's 4302 um2 of cells fill 97.5% of it.  (The
earlier statement that the whole core is placeable is about the DEF; the via metal is what
takes the columns.)  A second fixed cost: the IHP liberty's `default_max_fanout : 8` makes
the resizer buffer every net with more than 8 loads whatever MAX_FANOUT_CONSTRAINT says
(the 13 buffers in 4 nets here; 18 in 11 nets in the MicroCPU).

Decision (Ken): the shuttle gets the clean local build.  local_build/ holds r3's GDS, LEF and
netlists, and the gds workflow publishes and prechecks them with the custom_gds action
instead of hardening on the runner, as the gf180 MicroCPU's does.  A robust re-harden would
need about 300 um2 less: a 3-bit sigma-delta instead of the 5-bit one (-276 um2, measured
above; 8 effective PWM bits, still under the codec's own noise) is the lever if the RTL ever
has to change.

## A smaller codec, measured (2026-12-25)

harden/trials/tt_um_pettit_adpcm_n.v is the decoder with the codec's width N as a parameter
(asynchronous reset as in the 4327 um2 variant; VERILOG_DEFINES ADPCM_N / ADPCM_SD in the
trials/trial_n*.json overlays).  A pass is N clocks and the PWM period 2N; for N < 16 the ramp
keeps the bit index in its low nibble and skips the values N..15, and the pulse compares a
linear position i + N*half with the duty.  Checked with Icarus against the codec's reference
decoder at N = 16, 14 and 12 (3000 encoded samples: predictor and step equal after every one,
9000 PWM periods of 2N clocks with the right pulse widths), and the N = 16 build passes the
clock-exact cocotb bench unchanged.  Synthesis, AREA 0:

| codec | sigma-delta | flops | um2 | of the 4877 core |
|---|---|---|---|---|
| 16-bit (tt_um_pettit_adpcm_async.v) | 5 | 58 | 4327 | 88.7% |
| 16-bit, the parameterized file | 5 | 58 | 4238 | 86.9% |
| 14-bit | 5 | 54 | 4231 | 86.8% |
| 12-bit | 5 | 50 | 3941 | 80.8% |
| 16-bit | 3 | 56 | 3995 | 81.9% |
| 14-bit | 3 | 52 | 3982 | 81.7% |
| 12-bit | 3 | 48 | 3665 | 75.1% |

(The two 16-bit lines are the same logic written two ways: ABC's AREA 0 result moves 2% with
the expression.)  A 14-bit codec saves nothing: its four flops (196 um2) are paid back by the
counter, which stops being free when a pass is not 16 clocks (the ramp's jump, the position
adder, the tap's limit: 24 more cells, +190 um2 of logic).  Only 12 bits saves, 300 um2 with
the 5-bit sigma-delta and 570 with a 3-bit one, and 4231 (14-bit) is within 2% of the 4327
that did not legalize.  So the micro tile takes a 12-bit codec or nothing.

The codec at 16, 14 and 12 bits (tools/uadpcm.py with its width changed, 5 s of the SpaceLove
clip at 31250 Hz, SNR against the input; IMA ADPCM 36.9 dB at 0 dB):

| input level | 16-bit | 14-bit | 12-bit |
|---|---|---|---|
| 0 dB (peak -4 dBFS) | 39.5 | 39.6 | 39.4 |
| -20 dB | 39.6 | 37.4 | 28.4 |
| -40 dB | 32.4 | 20.6 | 9.5 |

At full level the width does not matter (the quantization noise is the step's), at low level
it does: the step cannot fall below 15 LSB (step - step >> 4 is step for step < 16), so the
smallest change the decoder can make is about 2 LSB of the codec's width.  After a tone stops
the decoded output idles at -93 dBFS (16-bit), -77 (14-bit), -65 (12-bit); the PWM output's own
floor is 10 bits, -60 dBFS.  A 12-bit codec is audibly noisier in quiet passages (-20 dB
material at 28 dB SNR), which is Ken's objection to it; 14 bits would have been fine and does
not fit.


## The 16-bit codec on a tile with the Metal2 stripes in the margins (2026-12-26)

Ken's idea, worked out in the MicroCPU repository's HARDEN.md ("The Metal2 power stripes in
the margins"): the tile's Metal2 power stripe pairs are internal (the container feeds a micro
tile through the Metal3 straps alone), so one stripe per die margin (VPWR at x 0.84-2.04, VGND
at 83.88-85.08) with the rows and the Metal1 rails widened to x 0.48-85.92 and hard placement
blockages keeping the cells inside the original core gives back the 16 site columns the pairs
took: 4877 um2 placeable instead of 4413. Pending Uri's word that it is allowed. The recipe is
`harden/trials/trial_margin16.json` through `make hardenpy` (`harden/flow.py` adds the blockage
step; `odb_blockages.py`): the 16-bit codec of `trials/tt_um_pettit_adpcm_async.v`, AREA 0,
density 94, `CTS_APPLY_NDR` none.

| run | synthesized | after CTS (of 4877) | Metal2 / Metal3 at GRT | router | result |
|---|---|---|---|---|---|
| h2 (the old tile) | 4327 | 4436 after the fanout buffers, 100.5% of the usable 4413 | - | - | the legalizer did not converge |
| ma1 (margin stripes) | 4235 | 4623, 94.8% | 44.3% / 37.5% | 86 119 85 6 0 | CLEAN at the first draw: route DRC 0, Magic 0, LVS 0, antenna 0, slew 0; hold +0.059 fast, +0.114 typ, +0.207 slow; setup +22.1 ns; precheck PASSED on its GDS; every cell between x 2.88 and 83.52 |

The 16-bit decoder, which did not fit this tile as published, fits it with the stripes moved,
with room (the 12-bit r3 sat at 97.5% of the old usable area and was a coin flip; this is
94.8% of the new).

PROMOTED (Ken, 2026-12-26): the 16-bit codec is the repository's design again. src/ holds the
RTL ma1 was hardened from (the async-reset variant of the original port, with its header), the
tools, the model, the bench, the datasheet, the READMEs and info.yaml are the 16-bit ones of
5a1358e (the model's strobe synchronizer starts at 111 as the RTL's does; the reset is a pulse
now, not 16 clocks); src/config.json gained `CTS_APPLY_NDR` none. The bench: 3000 samples,
388,096 clocks, 0 mismatches at RTL and on ma1's final/nl netlist (TESTS=1 PASS=1 both).
`make promote RUN=runs/ma1`: local_build/ is ma1 (GDS byte-identical to the run's), the gds
workflow publishes and prechecks it; the precheck passed locally. Pending Uri's word on the
margin stripes; the 12-bit build (r3) is in the history (ecdd459) should it be needed.

## The container's gate: the LEF's power pins (2026-12-26)

tt-support-tools' `shuttle.py` runs `micro_container.check_micro_tile` on every micro tile when
the shuttle is configured, and exits on any error: the LEF's pins on Metal3 must be exactly the
template's, the 18 signal pins and the four power straps as rectangles from x 2.88 to 83.52
(the Metal2 stripes are not compared; the precheck does not run this check). Magic's LEF
writer declares the whole labeled strap the pin, so ma1, whose straps run from 0.48 to 85.92,
fails it ("pins or power stripes are not at the micro tile template positions") although the
precheck passed. The fix, from the MicroCPU repository (its HARDEN.md has the full account):
`Tile.TemplatePowerPins` in harden/flow.py right after `Magic.WriteLEF` (`lef_template_pins.py`,
`TEMPLATE_POWER_PIN_X: [2.88, 83.52]` in trial_margin16.json) trims the Metal3 power pin
rectangles to the template's extent and adds the eight trimmed strap ends to the Metal3
obstructions; the layout does not change. ma1p, hardened with it, is ma1 to the polygon (GDS
XOR 0 on all 17 layers, netlist byte-identical, 4623 um2, 6428 um of wire, hold +0.059, setup
+22.1 ns, every signoff count 0), its precheck passed and `check_micro_tile` says OK.
local_build still holds ma1, whose LEF the shuttle would refuse; replacing it with ma1p waits
for Ken's word.

PROMOTED (Ken, 2026-12-26: "promote mc2p and ma1p as the local builds"): `make promote
RUN=runs/ma1p`; local_build/ is ma1p, the ma1 layout (GDS XOR 0, netlist byte-identical, so the
gate-level bench's 0 mismatches hold) with the LEF whose Metal3 power pins are the template's
straps and whose strap ends are obstructions; precheck passed, `check_micro_tile` OK on
local_build itself. Pushed to GitHub main on Ken's word the same evening (87ffb29; the gds, test,
fpga and docs workflows all green). Still pending Uri's word on the margins.

## A stripe pair in each margin (2026-12-26)

Ken, looking at the GDS: both nets would fit in each 2.88 um margin without giving up any cell
area. They do. pdngen's Via1 patch on Metal1 is centred on the stripe and no wider than it
(1.11 um for a 1.2 um stripe, the rail's 0.44 um tall), so the 8 columns lost under the
template's pairs were simply the sites the two stripes overlap; a pair whose inner stripe ends
at the row edge x 2.88 touches no site. Two geometries, both on ma1's recipe (density 94,
`CTS_APPLY_NDR` none, the LEF pin trim), the keepout unchanged:

| run | stripes | Via1 cuts a crossing | wire | router | IR drop worst / avg | result |
|---|---|---|---|---|---|---|
| ma1p (one stripe per margin) | VPWR 0.84-2.04, VGND 83.88-85.08 | 3, one end | 6428 | 86 119 85 6 0 | 209 / 118 uV | clean |
| ma1b (`trials/trial_margin16b.json`) | 1.0 um at 0.24: VPWR 0.28-1.28 + VGND 1.52-2.52 left, VPWR 83.66-84.66 + VGND 84.90-85.90 right | 2, both ends | 6410 | 87 109 94 45 15 15 0 | 112 / 79 uV | CLEAN: every signoff count 0; hold +0.059; setup +22.2 ns |
| ma1c (`trials/trial_margin16c.json`) | 1.2 um at 0.24: VPWR 0.24-1.44 + VGND 1.68-2.88 left, VPWR 83.52-84.72 + VGND 84.96-86.16 right | 3, both ends | 6409 | 87 109 94 45 15 15 0 | 81 / 56 uV | CLEAN: every signoff count 0; hold +0.059; setup +22.2 ns |

All three place the same 309 cells between x 2.88 and 83.04 (the leftmost cell at the first
site, the rightmost ending at 83.52): no cell area given up. The netlists are byte-identical to
ma1p's, so the gate-level bench's 0 mismatches hold. Both precheck PASSED and both pass
`check_micro_tile` (the Metal3 pins are the template's; the Metal2 stripes are not compared).
The pair feeds every rail from both ends again, as the template tile does, and halves the
(already negligible) IR drop; its real gain is two via clusters per rail instead of one.

PROMOTED (Ken, 2026-12-26: "Promote the 1.2 um pair local hardens as the submission candidates and
push"): `make promote RUN=runs/ma1c`; local_build/ is ma1c, the netlist byte-identical to ma1p's
(the gate-level bench's 0 mismatches hold), the GDS and LEF with the 1.2 um stripe pair in each
margin; precheck passed, `check_micro_tile` OK on local_build itself; pushed.

## The pair at the template's spacing: 0.8 um stripes, 0.72 um apart (2026-12-26)

Ken, looking at the Metal2 pins: VPWR and VGND are closer than power nets are usually kept.
They were at the rule. The tech LEF's Metal2 spacing table says 0.21 um, 0.24 for metal wider
than 0.39, 0.60 above 10 um wide: the 1.2 um pair at 0.24 sat exactly on the minimum, where the
template keeps its pair at 0.72 (and its Metal3 straps 13.92 apart). A VPWR-VGND bridge is the
one defect that does not stay in this tile, and the bridging risk falls with about the square
of the gap, so the template's three-times-minimum is cheap insurance. It fits the margin with
0.8 um stripes (`trials/trial_margin16d.json`): VPWR 0.24-1.04 + VGND 1.76-2.56 on the left,
VPWR 83.84-84.64 + VGND 85.36-86.16 on the right (pdngen centre 0.64, pitch 83.60), 0.24 from
the die edge and 0.32 from the rows; two Via1 cuts a crossing (`via1_2_800_440_1_2`), a 2x2
Via2 array to each strap. Stripe width costs nothing here: the tile draws 143 uW and the drop
lives in the Metal1 rails.

| run | stripes | spacing | wire | router | IR drop worst / avg | result |
|---|---|---|---|---|---|---|
| ma1c (promoted) | 1.2 um pair | 0.24 | 6409 | 87 109 94 45 15 15 0 | 81 / 56 uV | clean |
| ma1d / ma1e | 0.8 um pair | 0.72 | 6431 | 87 109 94 38 0 | 113 / 79 uV | CLEAN: every signoff count 0; hold +0.059; setup +22.2 ns; same 309 cells between x 2.88 and 83.52; netlist byte-identical to ma1c's and ma1p's (the gate-level 0 mismatches hold) |

The precheck caught something on ma1d: its pin check wants every power-pin rectangle of a
micro tile at least 1.0 um wide on Metal2 or Metal3 (`pin_check.py`,
`micro_power_pins_min_width`), and Magic declares the Metal2 margin stripes as ports of VPWR
and VGND, so four 0.8 um rectangles failed it ("Port VGND has too small width: 0.8 < 1.0 um").
The container never connects on Metal2 (its Via3 land on the Metal3 straps from Metal4, and
`check_micro_tile` compares Metal3 pins only); the stripes are tile-internal distribution like
the Metal1 rails, which Magic does not declare. So `Tile.TemplatePowerPins` grew
`TEMPLATE_POWER_OBS_LAYERS` (`lef_template_pins.py --obs Metal2`): the power pins' ports on
those layers become obstructions, as the strap ends already do; the GDS is untouched, and
without the option the step reproduces ma1c's LEF byte for byte. ma1e is ma1d re-hardened
with it: GDS XOR 0 polygons on all 17 layers against ma1d, netlist identical, precheck PASSED,
`check_micro_tile` OK.

PROMOTED (Ken, 2026-12-26: "Promote both and push"): `make promote RUN=runs/ma1e`; local_build/ is ma1e,
the netlist byte-identical to ma1c's and ma1p's (the gate-level 0 mismatches hold), the GDS with the
0.8 um stripe pair at 0.72 um in each margin, the LEF with the power pins on Metal3 only; precheck
passed, `check_micro_tile` OK on local_build itself; pushed.
