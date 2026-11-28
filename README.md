# Chopper-stabilized biopotential amplifier (SKY130)

A low-power chopper-stabilized, capacitively-coupled amplifier for ECG / EEG / EMG signals, designed and simulated in the open-source SkyWater SKY130 process.

Everything here is **simulation only** (ngspice, SKY130A models). There is no layout and no silicon yet. Work in progress.

## Why chopper?

Heartbeat and brain signals are tiny (microvolts to millivolts), and an ordinary amplifier adds low-frequency noise that buries them. A chopper amplifier flips the signal up to a higher frequency, amplifies it there, and flips it back, so that noise stays out of the signal band.

## Status

| Block | Status |
|---|---|
| Fully differential amplifier core with common-mode control | Done (simulated) |
| Feedback (gain 100, low-frequency corner about 0.09 Hz) | Done (simulated) |
| Self-starting bias with startup circuit | Done (simulated, 0 to 85 C, 1.15 to 1.35 V) |
| Input chopper switches | Done (simulated through the amplifier) |
| Clock: nanowatt relaxation oscillator | Done (simulated), see [clock/](clock/) |
| Output chopper and low-pass filter | Pending |
| Connect the clock to the amplifier | Pending |
| Noise, process corners, mismatch | Pending |
| Layout, DRC / LVS, post-layout simulation | Pending |

## Simulated numbers so far

Typical corner, 27 C, 1.25 V supply:

- gain about 39.7 dB, bandwidth about 26 kHz
- low-frequency corner about 0.09 Hz
- supply current about 2 uA
- chopping at 2 kHz through the real input switches costs about 3 % of the gain

## Folders

- [clock/](clock/): the 2 kHz, about 6 nW relaxation oscillator that will drive the chopper switches (schematic, netlists, plots, README).

The amplifier netlists will be added as the remaining blocks are finished.

## Tools

xschem, ngspice, SKY130A PDK (open source, via the IIC-OSIC-TOOLS Docker image).

## Author

Tharun S, 2nd-year EEE, VIT Chennai.
