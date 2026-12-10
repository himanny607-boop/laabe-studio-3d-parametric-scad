// MW92 Part 3: Gridfinity 3x2 Travel Dock Stackable Protective Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 126; D = 84; H = 12;
difference() {
  cube([W, D, H]);
  translate([12, 12, 7.4]) cube([102, 60, 6]);
}
for (rx = [12:28:100])
  translate([rx, 18, 7.2]) cube([14, 48, 2.0]);
