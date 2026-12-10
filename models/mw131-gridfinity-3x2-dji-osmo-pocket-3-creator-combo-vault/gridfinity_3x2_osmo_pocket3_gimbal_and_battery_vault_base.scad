// MW131 Part 1: Gridfinity 3x2 DJI Osmo Pocket 3 Gimbal & Battery Handle Vault Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 125.5; W = 83.5; H = 42.0;
difference() {
  cube([L, W, H]);
  translate([10.5, 48.0, 18.0]) cube([104.0, 26.0, 26.0]); // Osmo Pocket 3 gimbal channel
  translate([10.5, 14.0, 20.0]) cube([82.0, 24.0, 24.0]);  // Battery handle & tripod bay
  translate([108.0, 26.0, 26.0]) cylinder(h=18.0, r=11.5); // Wide-angle lens recess
}
