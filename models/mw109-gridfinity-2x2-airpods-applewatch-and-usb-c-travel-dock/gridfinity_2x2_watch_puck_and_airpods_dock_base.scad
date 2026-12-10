// MW109 Part 1: Gridfinity 2x2 Apple Watch Puck & AirPods Dock Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 42;
difference() {
  cube([W, D, H]);
  translate([26, 56, 26]) cylinder(h=18, r=15.5);             // Apple Watch magnetic puck seat
  translate([48, 14, 18]) cube([28, 58, 26]);                 // AirPods Pro charging case bay
  translate([10, 10, 24]) cube([32, 22, 20]);                 // USB-C adapter & cable exit bay
}
