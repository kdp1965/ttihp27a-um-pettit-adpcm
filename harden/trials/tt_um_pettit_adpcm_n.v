/*
 * Copyright (c) 2026 Ken Pettit
 * SPDX-License-Identifier: Apache-2.0
 *
 * tt_um_pettit_adpcm_n - the decoder with the codec's width as a parameter,
 * for pricing a smaller codec on the sg13cmos5l micro tile (HARDEN.md).  Not
 * the chip's RTL: N = 16 is the design (with the asynchronous reset of
 * tt_um_pettit_adpcm_async.v), 14 and 12 are the smaller codecs.
 *
 * A pass is N clocks and the PWM period two passes, 2N clocks.  For N < 16
 * the ramp counts 0..N-1 in its low nibble and uses bit 4 for the second
 * pass (the values N..15 and 16+N..31 never occur), so the bit going by is
 * still ramp[3:0]; the pulse compares the linear position i + N*half with
 * the duty.  The duty is the predictor's top 5 bits as before, so with a
 * 2N-clock period a pulse saturates at 2N-1 clocks: the encoder keeps the
 * samples below (2N-1)/32 of full scale (a 14-bit codec: 27/32, -1.5 dB).
 * Synthesize with VERILOG_DEFINES ADPCM_N=14 (and ADPCM_SD=3 for a 3-bit
 * sigma-delta).
 */

`default_nettype none
`ifndef ADPCM_N
`define ADPCM_N 16
`endif
`ifndef ADPCM_SD
`define ADPCM_SD 5
`endif

module tt_um_pettit_adpcm #(
    parameter N  = `ADPCM_N,    // the predictor's and the step's width
    parameter SD = `ADPCM_SD    // sigma-delta bits below the 5 PWM bits
) (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset (N clocks or more)
);

  localparam [4:0] NN = N;

  wire       sgn    = ui_in[3];     // the code: held by the host until the next one
  wire [2:0] m      = ui_in[2:0];
  wire       strobe = ui_in[4];     // rising edge: a new code is on ui[3:0]

  // ----------------------------------------------------------------- time
  reg  [4:0] ramp;                  // the PWM period; ramp[3:0] is the bit going by
  wire [3:0] i     = ramp[3:0];
  wire       half  = ramp[4];       // the second pass of the period
  wire       last  = (i == N - 1);  // the last bit of a pass
  wire       first = ~|i;
  wire [4:0] ramp_next = (N != 16 && last) ? {~half, 4'd0} : ramp + 5'd1;
  wire [4:0] pos   = {1'b0, i} + (half ? NN : 5'd0);   // the clock of the period, 0..2N-1

  // ---------------------------------------------------------- the strobe
  reg [2:0] sync;
  reg       pend;                   // a code is waiting for the next pass
  wire      rise = sync[1] & ~sync[2];

  // --------------------------------------------------------- the datapath
  reg [N-1:0] pred, step;
  reg   [2:0] phase;                // 0 idle, 1..4 the predictor's passes, 5 the step's
  reg         init;                 // the pass after reset: loads 1 << (N-1) and 16
  reg         cy;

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

  // bit i + k of the step is at step[k]; past bit N-1 it is 0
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
      ramp <= ramp_next;
      sync <= {sync[1:0], strobe};
      cy   <= cout;

      pred <= {init ? last       : (to_pred ? sum : pred[0]), pred[N-1:1]};
      step <= {init ? (i == 4'd4) : (to_step ? sum : step[0]), step[N-1:1]};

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
      duty         <= 5'd16;
    end else if (load) begin
      {extra, acc} <= {1'b0, acc} + {1'b0, pred[N-6:N-5-SD]};
      duty         <= pred[N-1:N-5];
    end
  end
  // High from position 1 for duty (+1) clocks; in reset the output toggles.
  always @(posedge clk)
    pwm <= rst_n ? (~zero & ({1'b0, pos} <= {1'b0, duty} + {5'd0, extra})) : ~pwm;

  assign uo_out = {pwm, ~pwm, pend | (phase != 3'd0), duty};

endmodule
