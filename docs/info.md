## How it works

Micro ADPCM is a streaming audio decoder in a Tiny Tapeout **micro tile**: 86.40 x 68.04 um of
IHP SG13CMOS5L, a quarter of a 1x1 tile, with only `clk`, `rst_n`, `ui_in` and `uo_out`. A host (the demo
board's microcontroller) sends one 4-bit code per audio sample; the chip turns each code into a
12-bit sample and plays it as 1.33 MHz pulse-width modulation, which a low-pass filter makes into
audio. A 3.6 minute song at 31250 samples a second is 3.4 MB of codes. The whole design is 50
flip-flops and about 160 gates.

It is the 12-bit version of the 16-bit codec of the sky130 and gf180 Micro ADPCM chips: this
tile has room for 50 of its 49 um2 flops, not 58. The pins, the protocol and the stream file
format are the same, but a stream made for one codec plays as noise on the other.

![Block diagram of the decoder](block_diagram.png)

### The codec: uADPCM

Adaptive differential PCM sends, instead of each sample, how far it is from the previous one,
measured in units of a step size that adapts: after a large code the step grows, so that loud or
fast passages can be followed, and after a small code it shrinks, so that quiet ones are fine
grained. The decoder keeps two numbers, the *predictor* (the current sample, 12 bits unsigned,
0x600 after reset) and the *step* (12 bits, 16 after reset). The encoder runs the same
arithmetic, so the two stay together with nothing but the codes passing between them.

A code is 4 bits, `{sign, m2, m1, m0}`. Each one does two things:

    delta = step/8 + (m2?step:0) + (m1?step/2:0) + (m0?step/4:0)
    pred  = sign ? pred - delta : pred + delta

    step  = m2 ? step + (step >> (3 - {m1,m0}))  x 1.125,1.25,1.5 or 2
               : step - step/16                  x 0.94

The magnitude `m` moves the predictor by (2m + 1)/8 of a step, so the eight magnitudes cover
1/8 to 15/8 of a step. Magnitudes 0 to 3 mean the step was large enough and let it decay;
magnitudes 4 to 7 mean it was too small and grow it, the more the larger the code. Every term
is the step shifted right by 0 to 4 places: the decoder needs no table and no multiplier.

It has no limiters either. The encoder simulates the decoder and, for every sample, picks the
code whose result is nearest the input *among those that keep the predictor in 0..0xBFF and the
step inside 12 bits*, so a valid stream cannot overflow. The range stops at 0xBFF because the
PWM period is 24 clocks (below), and is centred on 0x600, the 50% duty: a 16-bit sample s is
0x600 + 3s/64. At 4 bits a sample the quality at full level is that of the common table-driven
ADPCM codecs: 36.0 dB signal-to-noise over a minute of a pop song at 31250 Hz, against 36.1 dB for IMA
ADPCM on the same audio. The 12 bits show in quiet passages: the step cannot fall below 15 (the
decay `step - step/16` is zero there), so at 20 dB below full scale the SNR is 27 dB where the
16-bit chips keep 40, and after a tone stops the output idles about 67 dB below full scale.
The encoder's `--autoboost` keeps the level up for that reason.

### The datapath: one full adder

Everything is bit-serial. The predictor and the step are two 12-bit shift registers that rotate
all the time, least significant bit first, one turn every 12 clocks; a 5-bit counter `ramp`
counts the clocks of a PWM period as 0..11 and 16..27 (its top bit is the second turn), so its
low 4 bits always say which bit is going by. A register that is not being
updated shifts its bit 0 back in at the top. One that is being updated shifts in the output of
the single full adder instead, so after a turn it holds the sum. A shift register built this
way needs no enables and no multiplexers in front of its flops, which is what makes it fit.

The adder's second operand is a *tap* of the step register. While bit `i` of the step is at the
bottom of the register, bit `i + k` is `k` places up, so reading the register at position `k`
gives the step shifted right by `k`, with no shifter at all (the tap is forced to 0 once
`i + k` passes 11, where the register has wrapped round). Subtracting is adding the inverted
tap with the carry set on the first bit.

One sample is five turns ("passes"), 60 clocks:

| pass | updates | adds | when |
|------|---------|------|------|
| 1 | predictor | step >> 3 | always |
| 2 | predictor | step | `m2` |
| 3 | predictor | step >> 1 | `m1` |
| 4 | predictor | step >> 2 | `m0` |
| 5 | step | step >> (3 - `{m1,m0}`), or minus step >> 4 | `m2`, or not |

Passes 1 to 4 subtract when the sign bit is set. In pass 5 the step is read at the tap while
its new value is shifted in at the top, which is safe because the new bits do not reach the tap
before the turn ends.

The strobe from the host goes through a three-flop synchronizer; its rising edge sets a
"pending" flag, and the next turn that starts with the flag set is pass 1. The code itself is
not stored: the datapath reads `ui[3:0]` during the five passes, which is why the host must
hold it (see below). The first turn after reset is an initialisation pass that shifts the
constants 0x600 and 16 into the two registers.

### The output: 1.33 MHz PWM with sigma-delta

With a 32 MHz clock, two turns of the registers are 24 clocks, one period of 1.33 MHz. At the
start of each period the registers are back in their home position, and the top 5 bits of the
predictor are taken as the duty: the output is high for that many of the 24 clocks (the
counter's gap means the comparison uses the clock's position in the period, `i + 12` in the
second turn). A 5-bit duty can ask for up to 32 clocks of a 24-clock period, so the codec
stops at 0xBFF, duty 23, and its mid-scale 0x600 is duty 12, exactly 50%. The next 5 bits are
added into a 5-bit accumulator each period, and when it overflows the pulse is one clock
longer. Over 32 periods (0.77 of a sample at 31250 Hz) the high time averages to the top 10 of
the sample's 12 bits, and the error that is left is pushed up to frequencies the output filter
removes. The Tiny Tapeout audio Pmod's filter rolls off gently from about 200 kHz, so 1.33 MHz
serves as well as the 1 MHz of the other two chips.

The output is at mid-scale in reset too. There the counter is held, so there is no PWM period
to count; the pin toggles on every clock instead, a 16 MHz square wave at 50%, which the
output filter cannot tell from the 50% PWM of silence. The first period after reset is taken
from a duty register that reset sets to 12 of 24. Going into reset and coming out of it are
therefore silent: no step, no pop.

`uo[6]` carries the complement of the PWM. An amplifier with a differential (bridge) input, or
a piezo sounder, between `uo[7]` and `uo[6]` sees twice the swing of one pin; the pins cannot
drive a low-impedance speaker directly.

While a code is being decoded the predictor passes through up to three intermediate values
(one per term added), each on the way from the old sample to the new one; a PWM period that
starts in those 2 microseconds plays one of them.

## How to test

Connect the [Tiny Tapeout audio Pmod](https://github.com/MichaelBell/tt-audio-pmod) so that its
input is `uo[7]`, set the clock to 32 MHz and pulse the reset (it is asynchronous). The output
idles at 50% duty (silence), in reset and out of it.

Make a stream with `tools/audio2ua.py song.mp3 song.ua --trim --autoboost` (it encodes for this
chip's 12-bit codec) and play it with `python3 host/stream_ua.py song.ua PORT`, which streams
the file through the demo board's USB port, or copy it to the board and run `host/play_ua.py`
there. The web player, **https://kdp1965.github.io/uadpcm-player/**, converts and streams in the
browser for the sky130 and gf180 chips, whose codec is 16 bits wide; it needs a 12-bit mode
before it can play on this chip.

### On the FPGA breakout, before the chip exists

The design runs on the Tiny Tapeout FPGA breakout (an RP2350 and an iCE40UP5K in place of the
chip): the bitstream is built by this repository's `fpga` GitHub action (the `fpga_bitstream`
artifact) and by `make` in `fpga/`, with the OSS CAD Suite; `make upload` copies it to the
board's `/bitstreams` folder with mpremote. Plug the audio Pmod into the output (`uo`) port,
load the bitstream, and play `.ua` files made by `tools/audio2ua.py` with `host/stream_ua.py`
or `host/play_ua.py`. The web player's bitstream and ready-made songs are the 16-bit design's
and do not play on this one.

### On the real ttihp27a Chip / Demo board

The goal is for this same web app to detect and work with the actual micro tile.  However 
until the tapeout has occurred, the project and sub-tile ID are unknown (assuming this
design is selected for inclusion).  Once real hardware is back, the app will need an update
to detect the ttihp27a board, choose the proper design and micro tile, configure the clock,
etc.

### Pins

| Pin | Function |
|-----|----------|
| `ui[3:0]` | CODE: `ui[3]` sign (1 = down), `ui[2:0]` magnitude |
| `ui[4]`   | STROBE: a rising edge takes the code |
| `uo[7]`   | PWM audio, 1.33 MHz |
| `uo[6]`   | PWM audio, inverted: the complement of `uo[7]` |
| `uo[5]`   | BUSY: a code is waiting or being decoded |
| `uo[4:0]` | the PWM duty: the top 5 bits of the sample |

### The host's protocol

For every sample the host puts the code on `ui[3:0]`, then raises `ui[4]` (STROBE), and leaves
the code there for at least 2.5 microseconds (80 clocks: the synchronizer, up to a turn of
waiting, then the five passes) after the rising edge; the strobe must be low again for 100 ns
or more before the next one. The strobe is synchronized in the chip, so the host needs no
relation to the chip's clock, and the sample rate is simply the host's strobe rate: 31250 Hz
by default, anything up to about 350 kHz.

There is no framing and no resynchronisation: a lost or repeated code shifts everything after
it. Reset the chip before each stream (streams are encoded from the reset state). Sending code
0 repeatedly lets the step fall back to its minimum.

On the demo board the RP2 microcontroller does this with a two-instruction PIO program at 16
PIO clocks per sample, fed by DMA, so that the processor only refills buffers:

    out(pins, 4).side(0)[7]      ; the next code; strobe low for half a sample
    nop().side(1)[7]             ; strobe high; the code stays until the next one

`host/play_ua.py` is that player in MicroPython, with two DMA channels chained to each other so
that there is no gap between blocks; `host/stream_ua.py` runs on a computer and streams a file
of any length through the board's USB port.

### Making a stream

`tools/audio2ua.py song.mp3` converts a music file (mp3, m4a, wma, flac, wav, ... or a MIDI
file) into a `.ua` stream: it decodes the file, mixes it to mono, optionally trims silence and
raises the level under a look-ahead peak limiter, fades the ends, resamples to 31250 Hz and
encodes on the codec's 12-bit scale. `--wav check.wav` also writes exactly what the chip will
play. A `.ua` file is the
four characters `uADP`, the number of samples and the sample rate (two little-endian 32-bit
numbers), then the codes, two to a byte, the first in the low nibble.

The web player does the same conversion in the browser, for the 16-bit chips.

The 16-bit design and these players were run on the FPGA breakout with a logic analyser on
`uo_out`: the duty after each of 116,518 consecutive codes of a streamed song was the reference
decoder's, and likewise for about 87,000 codes played from the Pmod's flash and from its PSRAM.
The 12-bit design has been checked in simulation so far: the cocotb bench streams 3000 encoded
samples and compares every clock of `uo_out` with the cycle-exact model and the predictor after
every sample with the reference decoder.

## External hardware

[Tiny Tapeout audio Pmod](https://github.com/MichaelBell/tt-audio-pmod) (or any low-pass filter
and amplifier) on `uo[7]`; optionally a differential-input amplifier or a piezo sounder between
`uo[7]` and `uo[6]`.
