// MW126 Part 3: Right Mirror Vented Under-Desk Mac Mini M4 Pro Chassis Rail Bracket
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 144.0; W = 68.0; H = 66.0;
mirror([0, 1, 0]) translate([0, -W, 0])
difference() {
  union() {
    translate([0, 0, 54.0]) cube([L, 26.0, 12.0]);
    translate([0, 22.0, 0.0]) cube([L, 8.0, H]);
    translate([0, 22.0, 0.0]) cube([L, 46.0, 14.0]);
  }
  for (sx = [22.0, 72.0, 122.0]) {
    translate([sx, 11.0, 53.0]) cylinder(h=14.0, r=2.6);
  }
}
