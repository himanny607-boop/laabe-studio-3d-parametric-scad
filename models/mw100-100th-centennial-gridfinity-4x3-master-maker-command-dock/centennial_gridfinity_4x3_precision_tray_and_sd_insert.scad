// MW100 Part 2: 100th Centennial Precision Bit, SD Card & Sorting Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 158; D = 116; H = 28;
difference() {
  cube([W, D, H]);
  for (i = [0:8]) translate([18 + i*14, 96, 11]) cylinder(h=19, r=4.0);
  for (i = [0:5]) translate([14 + i*24, 62, 14]) cube([16, 16, 16]);
  translate([12, 12, 12]) cube([134, 38, 18]);
}
