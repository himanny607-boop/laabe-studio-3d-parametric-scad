// MW125 Part 1: Gridfinity 3x2 Apple Watch Ultra & MagSafe Fast-Charger Puck Dock Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 125.5; W = 83.5; H = 30.0;
difference() {
  cube([L, W, H]);
  translate([35.5, 41.75, 16.5]) cylinder(h=16, r=28.2); // 56mm MagSafe / Watch Ultra puck well
  translate([31.0, -1.0, 17.0]) cube([9.0, 16.0, 15.0]); // Braided USB-C cable exit channel
  translate([70.0, 7.0, 13.0]) cube([50.0, 31.5, 19.0]); // Lower Watch Ultra band cradle A
  translate([70.0, 45.0, 13.0]) cube([50.0, 31.5, 19.0]); // Lower Watch Ultra band cradle B
}
