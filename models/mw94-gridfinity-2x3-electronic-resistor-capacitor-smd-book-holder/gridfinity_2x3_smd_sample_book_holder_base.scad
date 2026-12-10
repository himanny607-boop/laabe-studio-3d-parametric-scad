// MW94 Part 1: Gridfinity 2x3 SMD Resistor & Capacitor Sample Book Holder Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 84; D = 126; H = 34;
difference() {
  cube([W, D, H]);
  for (cx = [17, 42, 67])
    translate([cx - 10.2, 8, 8]) cube([20.4, 110, 28]);
}
