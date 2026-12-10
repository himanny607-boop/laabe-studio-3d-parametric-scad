// MW114 Part 2: Curved Headband-Safe Under-Desk Headset Arm
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 64; D = 110; H = 54;
difference() {
  cube([W, D, H]);
  translate([-1, 28, 38]) rotate([0, 90, 0]) cylinder(h=W+2, r=24); // Convex headband relief
  translate([6, 0, 44]) cube([52, 26, 12]);                         // Under-desk screw flange
}
