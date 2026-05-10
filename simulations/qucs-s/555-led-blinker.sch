<Qucs Schematic 24.3.0>
<Properties>
  <View=0,0,900,640,1,0,0>
  <Grid=10,10,1>
  <DataSet=555-led-blinker.dat>
  <DataDisplay=555-led-blinker.dpl>
</Properties>
<Symbol>
</Symbol>
<Components>
  <Vdc V1 1 80 120 18 -26 0 1 "5 V" 1>
  <R R1 1 180 120 -26 15 0 0 "10 kOhm" 1>
  <R R2 1 300 180 -26 15 0 0 "68 kOhm" 1>
  <C C1 1 420 240 17 -26 0 1 "10 uF" 1>
  <R R3 1 560 180 -26 15 0 0 "330 Ohm" 1>
  <Diode D1 1 680 180 -26 13 0 0 "Green LED" 1>
  <.TR TR1 1 80 420 0 70 0 0 "lin" 1 "0" 1 "5 s" 1 "1 ms" 1>
</Components>
<Wires>
  <110 120 150 120 "" 0 0 0 "">
  <210 120 260 120 "timing" 230 90 20 "">
  <300 120 300 150 "" 0 0 0 "">
  <300 210 300 260 "" 0 0 0 "">
  <420 210 420 260 "" 0 0 0 "">
  <300 260 420 260 "" 0 0 0 "">
  <520 180 530 180 "out" 520 150 20 "">
  <590 180 650 180 "" 0 0 0 "">
</Wires>
<Diagrams>
</Diagrams>
<Paintings>
  <Text 60 40 12 #000000 0 "Qucs-S companion schematic for the 555 LED blinker timing network.">
  <Text 60 60 12 #000000 0 "Expected frequency: about 0.988 Hz with R1=10k, R2=68k, C1=10uF.">
</Paintings>
