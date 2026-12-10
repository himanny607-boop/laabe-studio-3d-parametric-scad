// MW112 Part 1: Gridfinity 2x2 18650 / AA / AAA Multi-Cell Vault Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 52;
difference() {
  cube([W, D, H]);
  for (cx = [22, 62]) translate([cx, 62, 10]) cylinder(h=44, r=10.5);       // 2x 18650 vaults
  for (cx = [18, 42, 66]) translate([cx, 36, 14]) cylinder(h=40, r=8.0);    // 3x AA vaults
  for (cx = [15, 33, 51, 69]) translate([cx, 15, 18]) cylinder(h=36, r=6.0);// 4x AAA vaults
}
