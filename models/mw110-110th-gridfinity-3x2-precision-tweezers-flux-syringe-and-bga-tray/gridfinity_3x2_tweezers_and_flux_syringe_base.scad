// MW110 Part 1: 110th Milestone Gridfinity 3x2 Precision Tweezers & 10cc Flux Syringe Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 44;
difference() {
  cube([W, D, H]);
  for (ty = [10, 27, 44]) translate([8, ty, 20]) cube([74, 12, 26]);   // 3x ESD tweezers bays
  translate([8, 61, 16]) cube([110, 15, 30]);                           // 10cc flux syringe cradle
  for (cy = [18, 34, 50]) translate([104, cy, 14]) cylinder(h=32, r=8.5); // Needle tip wells
}
