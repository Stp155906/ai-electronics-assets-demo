# AI Electronics Assets Demo

Small open-hardware portfolio project showing a complete digital asset workflow for a simple USB-powered 555 timer LED blinker board.

The goal is not to claim deep hardware specialization. It is to show practical familiarity with the kinds of files an AI research or electronics dataset team may ask for: schematic source, PCB source, SPICE netlists, simulation notes, bill of materials, manufacturing-style exports, and structured metadata.

## What This Includes

- KiCad project files for a 2-layer 555 timer LED blinker board.
- Ngspice transient simulation for the LED pulse timing.
- Qucs-S schematic-style simulation notes for the same RC timing network.
- LibrePCB recreation notes that map the same design into a second EDA workflow.
- BOM, design notes, metadata, SVG exports, and simple Gerber-style manufacturing artifacts.

## Circuit Summary

The board uses an NE555 timer in astable mode. A USB 5 V input powers the circuit. R1, R2, and C1 set the blink rate, and the 555 output drives an LED through a current-limiting resistor.

Target behavior:

- Supply: 5 V DC from USB.
- Oscillation: about 1.0 Hz.
- LED current: about 8-10 mA when on.
- Board: simple 2-layer demonstration PCB.

Approximate timing:

```text
t_high = 0.693 * (R1 + R2) * C1
t_low  = 0.693 * R2 * C1
f      = 1.44 / ((R1 + 2 * R2) * C1)
```

Using R1 = 10 kOhm, R2 = 68 kOhm, and C1 = 10 uF gives a frequency close to 1 Hz.

## Repo Map

```text
kicad/                 KiCad source files
librepcb/              LibrePCB recreation notes and component mapping
simulations/
  ngspice/             SPICE netlist and sampled results
  qucs-s/              Qucs-S schematic notes
exports/               Schematic, PCB previews, and Gerber-style files
docs/                  BOM, metadata, validation, and design notes
```

## How To Review

1. Open `kicad/555-led-blinker.kicad_pro` in KiCad.
2. Review `simulations/ngspice/555-led-blinker.cir`.
3. Run the Ngspice simulation with:

```bash
ngspice -b simulations/ngspice/555-led-blinker.cir
```

4. Compare expected timing against `docs/design-notes.md`.
5. Inspect the exported SVGs in `exports/`.

## Notes

This is intentionally a learning-scale design. It is scoped to be understandable, reviewable, and useful as a compact electronics asset example.
