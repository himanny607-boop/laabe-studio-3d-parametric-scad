// MW130 Part 3: 130th Edition Ribbed Stacking Dust Cover
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 167.5; W = 83.5; H = 13.0;
difference() {
  cube([L, W, H]);
  translate([10.0, 10.0, 8.4]) cube([L - 20.0, W - 20.0, 6.0]);
}
for (x0 = [24.0, 62.0, 100.0, 138.0]) translate([x0, 16.0, 8.4]) cube([6.5, W - 32.0, 2.4]);
translate([68.0, 28.0, 8.4]) cube([31.5, 27.5, 2.6]);
