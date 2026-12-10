// MW94 Part 3: 15-Degree Angled EIA-481 SMD Tape Cutting & Reading Jig (8/12/16mm)
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 82; D = 62;
difference() {
  hull() {
    cube([W, 1, 10]);
    translate([0, D - 1, 0]) cube([W, 1, 24]);
  }
  translate([9, 8, 8]) cube([8, 46, 20]);
  translate([24, 8, 8]) cube([12, 46, 20]);
  translate([43, 8, 8]) cube([16, 46, 20]);
  translate([65, 12, 7]) cube([9, 38, 20]);
}
