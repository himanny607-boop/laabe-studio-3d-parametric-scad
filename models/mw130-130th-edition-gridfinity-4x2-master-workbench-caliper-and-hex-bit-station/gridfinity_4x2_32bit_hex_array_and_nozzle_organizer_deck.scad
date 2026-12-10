// MW130 Part 2: 32-Bit Hex Matrix & 6-Nozzle Storage Deck
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 161.5; W = 77.5; H = 21.0;
difference() {
  cube([L, W, H]);
  for (r = [0 : 3]) for (c = [0 : 7]) {
    translate([13.5 + c * 13.2, 14.0 + r * 16.2, 6.5]) cylinder(h=16.0, r=3.6);
  }
  for (r = [0 : 2]) for (c = [0 : 1]) {
    translate([126.0 + c * 18.5, 18.5 + r * 20.0, 6.5]) cylinder(h=16.0, r=5.4);
  }
}
