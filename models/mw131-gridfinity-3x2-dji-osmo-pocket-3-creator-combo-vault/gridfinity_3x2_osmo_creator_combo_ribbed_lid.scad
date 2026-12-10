// MW131 Part 3: Gridfinity 3x2 Osmo Pocket 3 Creator Combo Ribbed Stacking Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 125.5; W = 83.5; H = 13.0;
difference() {
  cube([L, W, H]);
  translate([7.0, 7.0, 9.8]) cube([L - 14.0, W - 14.0, 4.0]);
  translate([6.0, 6.0, -0.5]) cube([L - 12.0, W - 12.0, 5.7]);
}
