![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/fpga/badge.svg)

# Micro ADPCM: a streaming audio decoder in a Tiny Tapeout micro tile

The host streams 4-bit ADPCM codes, one a sample; the chip decodes them to 12 bits with a
bit-serial datapath (one full adder) and plays them as 1.33 MHz sigma-delta dithered PWM. 50
flip-flops in the experimental IHP SG13CMOS5L **micro tile** (86.40 x 68.04 um; `tiles: "micro"`).

This is the IHP port (ttihp27a) of the [sky130 Micro ADPCM](https://github.com/kdp1965/ttsky26e-um-pettit-adpcm)
(ttsky26e) and its [gf180mcu port](https://github.com/kdp1965/ttgf26e-um-pettit-adpcm) (ttgf26e), with one
change: the codec is 12 bits wide instead of 16, because this micro tile (4877 um2 of core, a
49 um2 flop) has room for 50 flops, not 58 ([HARDEN.md](HARDEN.md) has the measurements). The
pins, the host protocol and the `.ua` file format are the same, but the streams are not
interchangeable: `tools/` here encodes for this chip. The web player (source in the sky130
repository) still encodes the 16-bit codec and needs a 12-bit mode before it can play on this chip.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/block_diagram_dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/block_diagram.png">
  <img alt="Block diagram" src="docs/block_diagram.png" width="640">
</picture>

- [The datasheet](docs/info.md): the codec, the datapath, the host's protocol
- [src/tt_um_pettit_adpcm.v](src/tt_um_pettit_adpcm.v): the design, one file
- [tools/](tools/): `audio2ua.py` converts mp3 / m4a / wma / wav / MIDI to a stream; `uadpcm.py` is the codec (encoder, reference decoder; no dependencies); `mid2wav.py` renders MIDI
- [host/play_ua.py](host/play_ua.py): MicroPython PIO + DMA player for the demo board's RP2
- [host/stream_ua.py](host/stream_ua.py): plays a file of any length by streaming it from a computer over the board's USB port
- The web player (source in the [sky130 repository](https://github.com/kdp1965/ttsky26e-um-pettit-adpcm/tree/main/web)), published at **https://kdp1965.github.io/uadpcm-player/**: drop a music file in the browser, it is converted and streamed to the board over Web Serial, or saved to and played from a QSPI Pmod's flash and PSRAM
- [fpga/](fpga/): the design on the Tiny Tapeout FPGA breakout (iCE40UP5K), where it has been run
- [harden/](harden/): the local LibreLane harden (`make harden TAG=r1`); [HARDEN.md](HARDEN.md) is its log
- [local_build/](local_build/): the GDS, LEF and netlists of the clean local run r3, which the `gds` workflow publishes and prechecks (`custom_gds`): the shuttle runner's own re-harden legalizes in only half of its draws at this density ([HARDEN.md](HARDEN.md))

## Make and hear a stream

```sh
python3 -m venv .venv && .venv/bin/pip install -r tools/requirements.txt    # numpy, scipy, mido
.venv/bin/python tools/audio2ua.py song.mp3 song.ua --trim --autoboost      # mp3, m4a, wma, flac, wav, mid ...
python3 tools/uadpcm.py decode song.ua check.wav                            # exactly what the chip will play
```

`audio2ua.py` decodes the file (macOS `afconvert`, or `ffmpeg`), mixes it to mono, trims
silence, raises the level under a look-ahead limiter, fades the ends, resamples to 31250 Hz and
encodes; [tools/README.md](tools/README.md) has every step and option, and the `.ua` file
format (a 12-byte header, then the 4-bit codes two to a byte). The streams are for this chip's
12-bit codec; the sky130 and gf180 chips need the 16-bit streams of their own repositories.

## Simulation

```sh
cd test
make                              # RTL: 3000 samples streamed in, every clock against test/model.py
make GATES=yes                    # the same on gate_level_netlist.v (needs PDK_ROOT; PDK=ihp-sg13cmos5l)
PERIOD=1024 SAMPLES=400 make      # at the real 31250 Hz strobe rate
```

## On the FPGA breakout

The design runs on the Tiny Tapeout FPGA breakout (RP2350 + iCE40UP5K): audio Pmod on the
output (`uo`) port, the bitstream from the `fpga` GitHub action (the `fpga_bitstream` artifact)
or from a local build, and the command-line players with streams made by `tools/audio2ua.py`.
The web player at **https://kdp1965.github.io/uadpcm-player/** drives the 16-bit sky130 and
gf180 designs; it needs a 12-bit mode for this one.

```sh
cd fpga && make && make upload PORT=/dev/cu.usbmodemXXXX     # OSS CAD Suite and mpremote on the PATH
python3 host/stream_ua.py song.ua /dev/cu.usbmodemXXXX       # stream a file from the computer
```

The 16-bit design was checked on 2026-11-25 with a logic analyser on `uo_out`: 116,518
consecutive samples of a streamed song, the duty after every code equal to the reference
decoder's, a code every 32.00 us with no gap between blocks; the same for about 87,000 samples
played from the Pmod's flash and from its PSRAM, and across a pause. The 12-bit design has so far
been checked in simulation (the cocotb bench, every clock against the model); the web player's
bitstream upload and songs are the 16-bit design's.

## Hardening locally

```sh
cd harden
make harden TAG=r1         # runs/r1/final/{gds,lef,nl,pnl,...}; python3 metrics.py runs/r1
make synth TAG=s1          # synthesis only (seconds): the area
```
