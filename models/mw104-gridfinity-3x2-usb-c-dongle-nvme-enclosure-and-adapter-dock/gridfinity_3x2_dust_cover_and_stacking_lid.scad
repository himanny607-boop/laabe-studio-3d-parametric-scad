// MW104 Part 3: Gridfinity 3x2 Dust Cover & Stacking Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 14;
difference() {
  cube([W, D, H]);
  translate([9, 9, 8.5]) cube([W - 18, D - 18, 7]);
  translate([W*0.35, 0, 11.5]) cube([W*0.30, 7, 4]);
}
