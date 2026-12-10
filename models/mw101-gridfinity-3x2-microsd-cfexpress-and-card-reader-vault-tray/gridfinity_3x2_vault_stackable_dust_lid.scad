// MW101 Part 3: Gridfinity 3x2 Stackable Dust-Seal Vault Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 12;
difference() {
  cube([W, D, H]);
  translate([5, 5, -0.5]) cube([W - 10, D - 10, 4.7]); // Inner dust lip
  translate([10, 10, 8.8]) cube([W - 20, D - 20, 4]);  // Top stack recess
}
