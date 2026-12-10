// MW116 Part 1: Gridfinity 3x2 Oscilloscope Probe & BNC Cable Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 44;
difference() {
  cube([W, D, H]);
  for (cy = [16, 32, 48, 64]) translate([10, cy - 4.8, 24]) cube([66, 9.6, 22]); // 4x 10x Probe channels
  translate([84, 10, 16]) cube([34, 42, 30]);                                     // Coiled BNC coax bay
  translate([94, 68, 18]) cylinder(h=28, r=7.5);                                  // Ground spring well
  translate([111, 68, 18]) cylinder(h=28, r=6.0);                                 // Trim screwdriver well
}
