// MW105 Part 2: 25mm Multiboard & 1-inch Pegboard Quick-Lock Mounting Cleat
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 144; D = 36; H = 22;
difference() {
  cube([W, D, H]);
  translate([8, 13, 13.5]) cube([W - 16, 10, 10]);
  for (cx = [22, 47, 72, 97, 122]) translate([cx, 18, 6]) cylinder(h=18, r=4.2);
}
