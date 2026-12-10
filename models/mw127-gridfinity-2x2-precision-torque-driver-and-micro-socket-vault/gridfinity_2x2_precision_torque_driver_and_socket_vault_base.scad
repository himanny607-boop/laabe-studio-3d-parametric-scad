// MW127 Part 1: Gridfinity 2x2 Precision Torque Driver & 6-Socket Vault Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 83.5; W = 83.5; H = 36.0;
difference() {
  cube([L, W, H]);
  translate([6.5, 50.0, 15.0]) cube([70.5, 27.0, 23.0]); // Precision torque driver handle cradle
  translate([6.5, 36.0, 19.0]) cube([70.5, 10.0, 19.0]); // 1/4-inch bit extension groove
  for (i = [0 : 5]) {
    translate([13.5 + i * 11.9, 19.0, 12.0]) cylinder(h=26.0, r=5.2 + i * 0.4); // 4mm-10mm micro sockets
  }
}
