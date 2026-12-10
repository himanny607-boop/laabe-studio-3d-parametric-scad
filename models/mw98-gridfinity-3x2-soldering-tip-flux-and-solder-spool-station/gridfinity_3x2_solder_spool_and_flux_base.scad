// MW98 Part 1: Gridfinity 3x2 Solder Spool & Flux Station Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 44;
difference() {
  cube([W, D, H]);
  translate([10, 10, 14]) cube([52, 64, 32]);      // Solder wire spool bay
  translate([92, 56, 18]) cylinder(h=28, r=20);    // Brass wool cleaner well
  translate([72, 10, 22]) cube([44, 20, 24]);      // Flux syringe & braid bay
}
