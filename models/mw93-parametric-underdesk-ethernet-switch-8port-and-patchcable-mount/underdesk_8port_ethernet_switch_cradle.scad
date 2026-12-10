// MW93 Part 1: Parametric Under-Desk 8-Port Ethernet Switch Cradle
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 196; D = 118; H = 38; bay_w = 150;
difference() {
  union() {
    translate([18, 0, 0]) cube([160, D, H]);
    cube([W, D, 8.5]);
  }
  translate([23, 6, 10.5]) cube([bay_w, D - 12, H]);
  for (sx = [9, 187], sy = [24, 94])
    translate([sx, sy, 3.2]) cylinder(h=8, r=3.6);
}
