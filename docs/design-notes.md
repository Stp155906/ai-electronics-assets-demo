# Design Notes

## Purpose

This board demonstrates a basic electronics asset pipeline using KiCad, LibrePCB, Ngspice, and Qucs-S. It is intentionally simple so the focus stays on asset quality, documentation, and reproducibility.

## Design Choice

A 555 astable LED blinker was selected because it has:

- a recognizable schematic,
- clear timing math,
- a compact PCB layout,
- simple transient simulation behavior,
- easy reviewer validation.

## Expected Behavior

With R1 = 10 kOhm, R2 = 68 kOhm, and C1 = 10 uF:

```text
t_high = 0.693 * (10k + 68k) * 10uF = 0.541 s
t_low  = 0.693 * 68k * 10uF        = 0.471 s
period = 1.012 s
f      = 0.988 Hz
duty   = 53.5%
```

The LED should blink about once per second.

## PCB Notes

- Use a short decoupling path from C2 to U1 VCC/GND.
- Keep the timing capacitor close to pins 2, 6, and ground.
- Route the LED path away from the timing node when possible.
- Use wide 5 V and GND traces for readability in a training asset.

## AI Asset Labeling Ideas

The files in this folder can be treated as a tiny labeled dataset example:

- schematic source,
- PCB source,
- netlist,
- BOM,
- simulation input,
- simulation output,
- rendered previews,
- validation checklist,
- machine-readable metadata.
