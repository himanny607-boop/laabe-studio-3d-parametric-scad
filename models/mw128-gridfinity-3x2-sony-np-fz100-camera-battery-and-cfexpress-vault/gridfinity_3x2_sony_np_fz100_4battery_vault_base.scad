// MW128 Part 1: Gridfinity 3x2 Sony NP-FZ100 4-Battery Vault Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 125.5; W = 83.5; H = 48.0;
difference() {
  cube([L, W, H]);
  for (i = [0 : 3]) {
    translate([9.0 + i * 27.6, 14.0, 12.0]) cube([23.6, 54.5, 38.0]); // NP-FZ100 cell bay
  }
  translate([6.0, 35.0, 37.0]) cube([L - 12.0, 12.5, 13.0]); // Finger pull notch
  translate([9.0, 5.5, 43.5]) cube([L - 18.0, 5.0, 6.0]); // Charge state indicator rail
}
