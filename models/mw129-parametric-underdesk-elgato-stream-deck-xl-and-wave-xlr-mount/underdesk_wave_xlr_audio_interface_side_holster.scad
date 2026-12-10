// MW129 Part 2: Under-Desk Elgato Wave XLR Side Holster
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 124.0; W = 96.0; H = 54.0;
difference() {
  cube([L, W, H]);
  translate([12.0, 12.0, 14.0]) cube([L - 24.0, W - 24.0, 42.0]);
  translate([34.0, -1.0, 28.0]) cube([L - 68.0, 18.0, 28.0]);
  translate([22.0, W - 16.0, 26.0]) cube([L - 44.0, 18.0, 30.0]);
}
