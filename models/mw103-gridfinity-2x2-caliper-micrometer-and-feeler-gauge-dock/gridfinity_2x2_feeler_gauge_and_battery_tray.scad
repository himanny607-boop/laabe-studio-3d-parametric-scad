// MW103 Part 2: Nested Feeler Gauge Calibration Block & LR44/CR2032 Battery Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 76; D = 76; H = 24;
difference() {
  cube([W, D, H]);
  translate([8, 38, 9]) cube([60, 30, 17]);           // Calibration block bay
  translate([22, 20, 10]) cylinder(h=16, r=10.5);     // CR2032 / LR44 spare well 1
  translate([54, 20, 10]) cylinder(h=16, r=10.5);     // CR2032 / LR44 spare well 2
}
