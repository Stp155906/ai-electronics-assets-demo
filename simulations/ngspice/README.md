# Ngspice Simulation

Run from the project root:

```bash
ngspice -b hardware/ai-electronics-assets-demo/simulations/ngspice/555-led-blinker.cir
```

The model uses a pulse source to represent the expected NE555 output from the selected astable timing network. This keeps the demo lightweight while still documenting expected output voltage and LED current behavior.
