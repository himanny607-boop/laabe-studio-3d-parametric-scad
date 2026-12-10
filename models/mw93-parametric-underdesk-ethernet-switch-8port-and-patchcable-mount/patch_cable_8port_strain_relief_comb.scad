// MW93 Part 2: 8-Port Cat6/Cat6A Patch-Cable Strain-Relief Comb Bar
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 164; D = 38; H = 24;
difference() {
  union() {
    translate([14, 0, 0]) cube([136, D, H]);
    cube([W, D, 7.5]);
  }
  for (i = [0:7])
    translate([22.4 + i*16, 7, 8.5]) cube([7.2, D, H]);
  for (sx = [7, 157])
    translate([sx, 19, 3.0]) cylinder(h=8, r=3.2);
}
