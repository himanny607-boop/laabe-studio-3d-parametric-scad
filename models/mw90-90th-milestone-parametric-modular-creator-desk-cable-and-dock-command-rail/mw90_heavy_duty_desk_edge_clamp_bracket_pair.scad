// MW90 Part 2 (90th Milestone Flagship): Heavy-Duty Reinforced Desk-Edge Clamp Bracket
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 36;
W = 76; D = 64; H = 56;
difference() {
  cube([W, D, H]);
  translate([12, 18, 42]) cube([52, 28, 16]);
  translate([38, 32, 26]) cylinder(h=32, r=9.5);
  translate([18, 16, -0.1]) cube([40, 32, 3.1]);
}
