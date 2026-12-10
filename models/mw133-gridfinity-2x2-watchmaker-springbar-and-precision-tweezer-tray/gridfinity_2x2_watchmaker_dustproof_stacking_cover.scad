// MW133 Part 3: Gridfinity 2x2 Watchmaker Dustproof Stacking Cover
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 83.5; W = 83.5; H = 12.5;
difference() {
  cube([L, W, H]);
  translate([6.5, 6.5, 9.5]) cube([L - 13.0, W - 13.0, 4.0]);
  translate([5.5, 5.5, -0.5]) cube([L - 11.0, W - 11.0, 5.3]);
}
