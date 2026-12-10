// MW103 Part 1: Gridfinity 2x2 Caliper, Micrometer & Feeler Gauge Main Dock
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 44;
difference() {
  cube([W, D, H]);
  translate([10, 60, 14]) cube([64, 14, 32]);         // Digital caliper beam slot
  translate([10, 10, 18]) cube([34, 42, 28]);         // Micrometer C-frame cradle
  translate([27, 31, 14]) cylinder(h=32, r=12);       // Micrometer barrel relief
  translate([52, 12, 16]) cube([22, 40, 30]);         // Feeler gauge case dock
}
