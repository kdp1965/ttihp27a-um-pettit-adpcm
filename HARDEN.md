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

What would fit, for the record: a 12-bit codec (predictor and step registers of 12 bits, 8
flops fewer, a 24-clock PWM period) with a 3-bit sigma-delta would synthesize near 3700 um2 and
place at about 83% with the hold buffers, if the hold repair stays modest; it is a different
codec, so the encoder, the web player, the model and the tests would all get a 12-bit variant.
Or the design unchanged on a 1x1 tile (202.08 x 154.98 um, about 27K um2 of core), where it is
16% of the area and the micro tile's whole question disappears; the MicroCPU would share such
a tile with room to spare.
