// MW126 Part 1: Left Vented Under-Desk Mac Mini M4 Pro Chassis Rail Bracket
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 144.0; W = 68.0; H = 66.0;
difference() {
  union() {
    translate([0, 0, 54.0]) cube([L, 26.0, 12.0]); // Top desk-mount screw flange
    translate([0, 22.0, 0.0]) cube([L, 8.0, H]); // Structural vertical wall
    translate([0, 22.0, 0.0]) cube([L, 46.0, 14.0]); // Lower vented chassis shelf
  }
  for (sx = [22.0, 72.0, 122.0]) {
    translate([sx, 11.0, 53.0]) cylinder(h=14.0, r=2.6); // #8 wood screw bore
  }
  for (vx = [18.0 : 16.0 : 124.0]) {
    translate([vx, 34.0, 8.5]) cube([7.5, 29.0, 8.0]); // Thermal intake airflow slot
  }
}
