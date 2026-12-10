// MW130 Part 1: 130th Edition Gridfinity 4x2 Master Caliper & Driver Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 167.5; W = 83.5; H = 42.0;
difference() {
  cube([L, W, H]);
  translate([8.0, 52.0, 16.0]) cube([L - 16.0, 22.0, 28.0]); // 150mm digital caliper beam
  translate([12.0, 34.0, 14.0]) cube([42.0, 41.0, 30.0]); // Caliper jaw pocket
  translate([10.0, 10.0, 20.0]) cube([98.0, 18.0, 24.0]); // Precision driver cradle
  translate([138.0, 22.0, 20.0]) cylinder(h=24.0, r=16.5); // Magnetic screw bowl
}
