# LibrePCB Recreation Notes

This folder documents how the KiCad design maps into a LibrePCB workflow.

## Component Mapping

| KiCad Designator | Function | LibrePCB Search Term |
| --- | --- | --- |
| J1 | USB 5 V input | USB-C receptacle power only |
| U1 | Timer IC | NE555 DIP-8 |
| R1 | Timing resistor | Resistor 0603 |
| R2 | Timing resistor | Resistor 0603 |
| R3 | LED resistor | Resistor 0603 |
| C1 | Timing capacitor | Capacitor 0805 |
| C2 | Decoupling capacitor | Capacitor 0603 |
| D1 | Indicator LED | LED 0603 green |
| SW1 | Power switch | SPST SMD switch |

## Recreation Steps

1. Create a new LibrePCB project named `555-led-blinker`.
2. Add the components listed above.
3. Wire the NE555 in astable mode with R1, R2, and C1.
4. Add a 5 V USB input, decoupling capacitor, switch, LED, and LED resistor.
5. Create a compact two-layer PCB with the LED near the edge.
6. Export schematic PDF, board previews, and fabrication files.

The purpose is to show the same circuit can be represented consistently across EDA tools.
