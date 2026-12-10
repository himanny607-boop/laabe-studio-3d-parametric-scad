// MW117 Part 3: Under-Desk Sliding Rail & Braided Cable Comb Bracket
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 152; D = 42; H = 24;
difference() {
  cube([W, D, H]);
  for (sx = [18, 56, 96, 134]) translate([sx, 21, 11]) cylinder(h=15, r=5.2);   // Countersunk M4 mounts
  for (cx = [28, 52, 76, 100, 124]) translate([cx - 3.6, -1, 10]) cube([7.2, 13, 16]); // Cable comb
  translate([8, 30, 14]) cube([136, 8, 12]);                                    // Sliding rail track
}
