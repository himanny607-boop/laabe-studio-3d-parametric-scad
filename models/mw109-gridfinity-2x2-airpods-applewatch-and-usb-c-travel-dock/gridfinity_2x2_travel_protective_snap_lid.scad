// MW109 Part 3: Gridfinity 2x2 Travel Protective Snap Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 14;
difference() {
  cube([W, D, H]);
  translate([8, 8, 7.5]) cube([68, 68, 8]);                   // Stacking lip recess
  translate([22, 22, 5]) cube([40, 40, 4]);                   // Inner cable clearance dome
}
