// MW91 Part 1: Gridfinity 2x2 AirTag & 12x CR2032 Coin Cell Base Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 84; D = 84; H = 32;
difference() {
  cube([W, D, H]);
  for (cx = [23, 61])
    translate([cx, 61, 14]) cylinder(h=20, r=16.4);
  for (r = [0:1], c = [0:5])
    translate([11.2 + c*11.4, 9.0 + r*16.5, 13]) cube([4.6, 13.0, 21]);
}
