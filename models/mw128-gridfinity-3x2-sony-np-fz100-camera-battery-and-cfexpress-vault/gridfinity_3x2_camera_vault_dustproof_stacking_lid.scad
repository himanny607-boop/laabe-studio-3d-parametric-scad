// MW128 Part 3: Gridfinity 3x2 Dustproof Stackable Camera Vault Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 125.5; W = 83.5; H = 12.0;
difference() {
  cube([L, W, H]);
  translate([9.5, 9.5, 7.8]) cube([L - 19.0, W - 19.0, 6.0]);
}
translate([28.0, 34.0, 7.8]) cube([L - 56.0, W - 68.0, 2.2]);
