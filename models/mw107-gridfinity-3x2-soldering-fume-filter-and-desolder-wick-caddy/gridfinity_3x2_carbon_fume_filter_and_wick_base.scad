// MW107 Part 1: Gridfinity 3x2 Carbon Fume Filter & Dual Desolder Wick Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 48;
difference() {
  cube([W, D, H]);
  translate([10, 12, 18]) cube([52, 60, 32]);                 // Activated carbon filter chamber
  translate([88, 27, 22]) cylinder(h=28, r=17.0);             // Desolder wick spool #1
  translate([88, 59, 22]) cylinder(h=28, r=17.0);             // Desolder wick spool #2
  translate([109, 12, 26]) cube([10, 60, 24]);                // Flux syringe & tweezers slot
}
