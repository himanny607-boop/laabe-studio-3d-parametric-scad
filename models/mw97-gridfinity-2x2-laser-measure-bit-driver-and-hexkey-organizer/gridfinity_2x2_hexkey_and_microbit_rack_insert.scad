// MW97 Part 2: Gridfinity 2x2 Metric Hex Key & 12-Bit Precision Rack Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 36;
W = 76; D = 76; H = 24;
difference() {
  cube([W, D, H]);
  for (i = [0:5])
    translate([7, 10 + i*10, 7]) cube([29, 5, 19]);
  for (ix = [0:2], iy = [0:3])
    translate([46.6 + ix*9.33, 15.5 + iy*15, 8]) cylinder(h=18, r=3.1);
}
