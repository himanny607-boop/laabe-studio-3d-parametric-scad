// MW122 Part 2: Gridfinity 3x2 Thermal Paste Spreader & Precision Bit Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
L = 125.5; W = 83.5; H = 12.0;
difference() {
  cube([L, W, H]);
  translate([10, 14, 6.5]) cube([105.5, 18, 7]); // Spatula & alcohol wipe recess
  translate([10, 46, 6.5]) cube([105.5, 23, 7]); // Precision PH0/PH1 driver bay
}
