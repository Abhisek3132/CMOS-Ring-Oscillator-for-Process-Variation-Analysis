* 5-stage CMOS Ring Oscillator

.model NMOS NMOS LEVEL=1 VTO=0.7 KP=120u
.model PMOS PMOS LEVEL=1 VTO=-0.7 KP=50u

VDD vdd 0 DC 2.5
VIN start 0 PULSE(0 2 1n 100p 100p 5n 20n)

* Inverter 1
M1 n1 start vdd vdd PMOS L=0.25u W=1.5u
M2 n1 start 0 0 NMOS L=0.25u W=0.7u

* Inverter 2
M3 n2 n1 vdd vdd PMOS L=0.25u W=1.5u
M4 n2 n1 0 0 NMOS L=0.25u W=0.7u

* Inverter 3
M5 n3 n2 vdd vdd PMOS L=0.25u W=1.5u
M6 n3 n2 0 0 NMOS L=0.25u W=0.7u

* Inverter 4
M7 n4 n3 vdd vdd PMOS L=0.25u W=1.5u
M8 n4 n3 0 0 NMOS L=0.25u W=0.7u

* Inverter 5
M9 out n4 vdd vdd PMOS L=0.25u W=1.5u
M10 out n4 0 0 NMOS L=0.25u W=0.7u

.tran 100p 200n
.probe V(out)

.end