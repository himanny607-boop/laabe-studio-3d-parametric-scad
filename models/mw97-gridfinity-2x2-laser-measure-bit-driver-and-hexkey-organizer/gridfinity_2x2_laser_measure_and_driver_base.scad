// MW97 Part 1: Gridfinity 2x2 Laser Measure & Bit Driver Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 38;
difference() {
  cube([W, D, H]);
  translate([8, 10, 9]) cube([36, 64, 31]);
  translate([62, 58, 8]) cylinder(h=32, r=12.5);
  translate([50, 10, 14]) cube([26, 28, 26]);
}
