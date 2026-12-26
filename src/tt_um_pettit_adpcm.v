/*
 * Copyright (c) 2026 Ken Pettit
 * SPDX-License-Identifier: Apache-2.0
 *
 * tt_um_pettit_adpcm - a streaming ADPCM decoder with a 1.33 MHz PWM output,
 * for the Tiny Tapeout micro tile (86.40 x 68.04 um of IHP SG13CMOS5L; clk, rst_n,
 * ui_in and uo_out only).
 *
 * The host (the RP2350: a PIO state machine fed by DMA) puts a 4-bit code on
 * ui[3:0] and raises the strobe ui[4], once a sample.  The codec ("uADPCM",
 * tools/uadpcm.py) is an adaptive differential PCM whose two updates are
 * shifts and adds of the step size, with no table.  For a code {sgn, m[2:0]},
 * a 12-bit predictor (0x600 after reset) and a 12-bit step (16 after reset):
 *
 *     pred -/+= step>>3 + (m2 ? step : 0) + (m1 ? step>>1 : 0) + (m0 ? step>>2 : 0)
 *     step   = m2 ? step + (step >> (3 - m[1:0])) : step - (step >> 4)
 *
 * This is the 12-bit version of the 16-bit codec of the sky130 and gf180
 * chips: the sg13cmos5l micro tile has room for 50 of its 49 um2 flops, not
 * 58 (HARDEN.md), and its streams are not those of the other two chips.
 *
 * Everything is bit-serial.  The predictor and the step are two shift
 * registers that rotate all the time, least significant bit first, once
 * every 12 clocks; one full adder adds (or subtracts) a tap of the step
 * register, which is the step shifted right, to whichever register is being
 * updated as it goes by.  A sample is five such passes, 60 clocks.  There
 * are no clamps: the encoder never emits a code that would overflow.
 *
 * Two rotations are one PWM period of 24 clocks, 1.33 MHz at 32 MHz.  At its
 * start the registers are back in place and the top 5 bits of the predictor
 * are taken as the duty; the next 5 feed a first-order sigma-delta whose
 * carry lengthens the pulse by one clock.  A 5-bit duty in a 24-clock period
 * saturates at 23, so the codec's range is 0..0xBFF around 0x600, the 50%
 * duty; in reset the output toggles every clock, 50% as well, so going into
 * reset and coming out of it are silent.  uo[6] is the complement of the PWM.
 *
 * The ramp counts a period as 0..11 then 16..27 (bit 4 is the second
 * rotation; 12..15 and 28..31 never occur), so its low nibble is always the
 * bit going by, and the PWM compares the linear position i + 12 * ramp[4].
 *
 * Every flop but the PWM's has an asynchronous reset: the library's only
 * flop has a reset pin, and a tied one costs a tie cell.
 */

`default_nettype none

module tt_um_pettit_adpcm #(
    parameter SD = 5            // sigma-delta bits below the 5 PWM bits
) (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  localparam N = 12;            // the predictor's and the step's width

  wire       sgn    = ui_in[3];     // the code: held by the host until the next one
  wire [2:0] m      = ui_in[2:0];
  wire       strobe = ui_in[4];     // rising edge: a new code is on ui[3:0]

  // ----------------------------------------------------------------- time
  reg  [4:0] ramp;                  // the PWM period; ramp[3:0] is the bit going by
  wire [3:0] i     = ramp[3:0];
  wire       half  = ramp[4];       // the second rotation of the period
  wire       last  = (i == N - 1);  // the last bit of a pass
  wire       first = ~|i;
  wire [4:0] pos   = {1'b0, i} + (half ? 5'd12 : 5'd0);   // the clock of the period, 0..23

  // ---------------------------------------------------------- the strobe
  reg [2:0] sync;
  reg       pend;                   // a code is waiting for the next pass
  wire      rise = sync[1] & ~sync[2];

  // --------------------------------------------------------- the datapath
  reg [N-1:0] pred, step;
  reg   [2:0] phase;                // 0 idle, 1..4 the predictor's passes, 5 the step's
  reg         init;                 // the pass after reset: loads 0x600 and 16
  reg         cy;

  // idle passes add nothing to the predictor, which is the same as leaving it
  wire to_step = (phase == 3'd5);
  wire to_pred = ~to_step;

  // this pass: add or subtract step >> k, or nothing
  reg [2:0] k;
  reg       en, sub;
  always @* begin
    case (phase)
      3'd1:    begin k = 3'd3; en = 1'b1; sub = sgn; end
      3'd2:    begin k = 3'd0; en = m[2]; sub = sgn; end
      3'd3:    begin k = 3'd1; en = m[1]; sub = sgn; end
      3'd4:    begin k = 3'd2; en = m[0]; sub = sgn; end
      3'd5:    begin k = m[2] ? {1'b0, ~m[1:0]} : 3'd4; en = 1'b1; sub = ~m[2]; end
      default: begin k = 3'd0; en = 1'b0; sub = 1'b0; end
    endcase
  end

  // bit i + k of the step is at step[k]; past bit 11 it is 0
  wire [4:0] ik   = {1'b0, i} + {2'b00, k};
  wire       tap  = step[k] & (ik < N);
  wire       a    = to_step ? step[0] : pred[0];
  wire       b    = en & (tap ^ sub);
  wire       cin  = first ? (en & sub) : cy;
  wire       sum  = a ^ b ^ cin;
  wire       cout = (a & b) | (a & cin) | (b & cin);

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      ramp  <= 5'd0;
      sync  <= 3'b111;            // no edge until the strobe has been low
      cy    <= 1'b0;
      pred  <= {N{1'b0}};
      step  <= {N{1'b0}};
      init  <= 1'b1;
      phase <= 3'd0;
      pend  <= 1'b0;
    end else begin
      ramp <= last ? {~half, 4'd0} : ramp + 5'd1;
      sync <= {sync[1:0], strobe};
      cy   <= cout;

      // the bit shifted in at clock i lands in bit i: 0x600 is bits 10 and 9, 16 is bit 4
      pred <= {init ? (i == 4'd10 || i == 4'd9) : (to_pred ? sum : pred[0]), pred[N-1:1]};
      step <= {init ? (i == 4'd4)                : (to_step ? sum : step[0]), step[N-1:1]};

      if (rise) pend <= 1'b1;
      if (last) begin
        init <= 1'b0;
        if (init)               phase <= 3'd0;
        else if (phase == 3'd0) begin
          if (pend) begin
            phase <= 3'd1;
            if (!rise) pend <= 1'b0;
          end
        end else                phase <= (phase == 3'd5) ? 3'd0 : phase + 3'd1;
      end
    end
  end

  // ------------------------------------------------------------------ PWM
  reg [4:0]    duty;
  reg [SD-1:0] acc;
  reg          extra;
  reg          pwm;
  wire         zero = (ramp == 5'd0);
  wire         load = zero & ~init;     // not before the constants are in
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      {extra, acc} <= {(SD + 1) {1'b0}};
      duty         <= 5'd12;            // mid-scale: 12 of 24
    end else if (load) begin
      {extra, acc} <= {1'b0, acc} + {1'b0, pred[N-6:N-5-SD]};
      duty         <= pred[N-1:N-5];
    end
  end
  // High from position 1 for duty (+1) clocks.  In reset the output toggles
  // every clock: half the clock's frequency at 50%, which a low-pass filter
  // cannot tell from the mid-scale PWM that follows.  The one flop that is
  // not reset.
  always @(posedge clk)
    pwm <= rst_n ? (~zero & ({1'b0, pos} <= {1'b0, duty} + {5'd0, extra})) : ~pwm;

  // uo[7] PWM (the audio Pmod's pin), uo[6] its complement (a speaker
  // between the two sees twice the swing), uo[5] busy, uo[4:0] the duty
  assign uo_out = {pwm, ~pwm, pend | (phase != 3'd0), duty};

endmodule
