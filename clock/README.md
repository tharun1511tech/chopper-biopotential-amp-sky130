# Low-power relaxation oscillator for a chopper amplifier (SKY130, simulated)

Everything in this repository is **designed and simulated only** (ngspice, SKY130 models).
There is no layout, no DRC/LVS, no fabrication and no silicon measurement.

## What it is

A small clock generator (about 2 kHz, about 50 % duty, rail-to-rail output) meant as the
chopper clock for a chopper-stabilized biopotential amplifier.

A 1 pF capacitor is charged and discharged by a 4.5 nA current between the two thresholds
of a Schmitt trigger. Each time a threshold is reached, the Schmitt trigger flips and the
current changes direction. The output is the inverted Schmitt output.

Transistors: 13 (6T Schmitt trigger, output inverter, and a current-starved bias that limits
the Schmitt trigger's shoot-through current to about 1 nA). Plus one 1 pF capacitor.

## Results (all simulated, ideal bias currents)

Reference condition: tt corner, 27 C, 1.25 V.

| Test | Condition | Result |
|---|---|---|
| Frequency | tt, 27 C, 1.25 V | 2005 Hz |
| Duty cycle | tt, 27 C, 1.25 V | 49.2 % |
| Output swing | tt, 27 C, 1.25 V | 0 to 1.25 V |
| Supply current | tt, 27 C, 1.25 V | 5.08 nA |
| Power | tt, 27 C, 1.25 V | 6.35 nW |
| Supply sweep | 1.0 to 1.4 V, 27 C | 2623 to 1757 Hz (+30.8 % / -12.4 %, total spread 43 %) |
| Power over supply | 1.0 to 1.4 V, 27 C | 4.70 to 8.11 nW |
| Temperature sweep | -20 to 85 C, 1.25 V | 1964 to 2059 Hz (-2.0 % / +2.7 %, total spread 4.8 %) |
| Power over temperature | -20 to 85 C, 1.25 V | 6.07 to 7.67 nW |
| Process corners | tt ss ff sf fs, 27 C, 1.25 V | 1972 to 2064 Hz (-1.7 % / +3.0 %, total spread 4.6 %) |
| Duty over all runs | all of the above | 48.9 to 49.5 % |
| Power over corners | tt ss ff sf fs | 6.16 to 6.73 nW |
| Start-up from zero | all five corners | oscillates, same frequency as the normal run |

Power = simulated average supply current x supply voltage.

### Targets that were missed

- Frequency over supply: the target was within +/-10 % over 1.0 to 1.4 V. The simulated change is
  +30.8 % / -12.4 %. Frequency is roughly inversely proportional to the supply, because the
  thresholds scale with the supply while the charging current stays fixed. The +/-10 % limit
  is met only from about 1.15 V to about 1.37 V (read from the plot).

## Plots

- plot1_waveform.png: capacitor voltage (triangle) and output (square wave)
- plot2_supply.png: frequency vs supply
- plot3_temperature.png: frequency vs temperature
- plot4_corners.png: frequency per corner (the vertical axis starts at 1500 Hz)

## Schematic

Drawn by hand in xschem (osc2.sch). All connections use net labels, no long wires.
Picture: plot5_schematic.png

Check: the netlist generated from the schematic was simulated with tb_osc2.spice
(tt, 27 C, 1.25 V, same ideal sources as above):
frequency 1989 Hz, duty 49.2 %, power 6.38 nW, output swing 0 to 1.25 V.
This is 0.8 % below the 2005 Hz of the hand-written netlist. xschem adds
drain/source area values to each transistor, and I believe this explains the small
difference (not separately tested). The table above uses the hand-written netlist.

Files: osc2.sch (schematic), tb_osc2.spice (test file), osc2_core.txt (netlist lines taken from the schematic).

## Limitations (please read)

- Simulation only. No layout, no parasitic extraction, no DRC/LVS, no silicon.
- The 4.5 nA charge/discharge current and the 1 nA bias are IDEAL current sources. They do not
  change with supply, temperature or corner. So the temperature and corner results are a best
  case: they test only the Schmitt trigger and the inverter.
- The 4.5 nA source is a behavioral source switched by the Schmitt output. A real circuit needs a
  current mirror and two switches, which are not included.
- The power number does NOT include the cost of generating the 4.5 nA and 1 nA currents from a
  real reference. For scale, the PTAT reference core of the amplifier project draws about
  35 nA (about 44 nW at 1.25 V, simple arithmetic). That is larger than this oscillator core,
  so "nanowatt" applies to the oscillator core with ideal bias only.
- The capacitor is an ideal 1 pF capacitor, not a PDK capacitor.
- No mismatch or Monte Carlo analysis. Model leakage is not validated on silicon.
- Only the corners tt, ss, ff, sf and fs were run, at 1.25 V and 27 C.

## Future work

- Replace the ideal currents with a real bias (current mirror from a PTAT reference).
- Add supply compensation so the frequency changes less with the supply.
- Add a second output phase for non-overlapping chopper clocks.
- Use a PDK capacitor, then layout, DRC/LVS and parasitic extraction.
- Monte Carlo mismatch analysis.

## Files

- s3b_osc.spice : reference oscillator (tt, 27 C, 1.25 V), prints period, duty, swing, current
- s4_sweep.spice : supply sweep (1.0 to 1.4 V) and temperature sweep (-20 to 85 C)
- s5_tt.spice, s5_ss.spice, s5_ff.spice, s5_sf.spice, s5_fs.spice : corners and cold start
- s7_wave.spice : writes the waveform data used for plot1
- plots.py : draws the four plots (numbers copied from the simulation outputs)
- s0 to s3 : earlier design steps (inverter check, first oscillator, current starving, tuning)

## How to reproduce

Tools: IIC-OSIC-TOOLS (ngspice-47, SKY130A models).

    sak-pdk sky130A
    ngspice s3b_osc.spice
    ngspice s4_sweep.spice
    ngspice -b s5_tt.spice

## Prior art

Low-power relaxation oscillators for biomedical chips are well known. This is a learning project,
not a new circuit idea.