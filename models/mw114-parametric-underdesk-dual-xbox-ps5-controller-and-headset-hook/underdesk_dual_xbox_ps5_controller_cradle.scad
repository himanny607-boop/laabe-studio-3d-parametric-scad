// MW114 Part 1: Under-Desk Dual Xbox/PS5 Controller Cradle
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 160; D = 92; H = 68;
difference() {
  cube([W, D, H]);
  translate([14, 16, 34]) cube([58, 62, 36]);   // Left controller ergonomic bay
  translate([88, 16, 34]) cube([58, 62, 36]);   // Right controller ergonomic bay
  translate([36, 76, 54]) cube([14, 18, 16]);   // Left USB-C charging notch
  translate([110, 76, 54]) cube([14, 18, 16]);  // Right USB-C charging notch
}
