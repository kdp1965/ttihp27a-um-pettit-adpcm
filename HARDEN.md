# Harden log

Local LibreLane 3.1 runs (`harden/`, IHP-Open-PDK ihp-sg13cmos5l, the version LibreLane pins) of
tt_um_pettit_adpcm on the ttihp27a micro tile. The design is the sky130 / gf180mcu Micro ADPCM
unchanged; the recipe is `src/config.json`.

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

