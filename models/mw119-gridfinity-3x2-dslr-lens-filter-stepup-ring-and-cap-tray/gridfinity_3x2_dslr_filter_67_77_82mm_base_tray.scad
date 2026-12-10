// MW119 Part 1: Gridfinity 3x2 DSLR 67/77/82mm Filter Base Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 44;
difference() {
  cube([W, D, H]);
  translate([10, 10, 20]) cube([28, 64, 26]); // 67mm ND/CPL circular filter bay
  translate([45, 8, 16])  cube([33, 68, 30]); // 77mm circular filter bay
  translate([85, 6, 14])  cube([33, 72, 32]); // 82mm flagship filter bay
}