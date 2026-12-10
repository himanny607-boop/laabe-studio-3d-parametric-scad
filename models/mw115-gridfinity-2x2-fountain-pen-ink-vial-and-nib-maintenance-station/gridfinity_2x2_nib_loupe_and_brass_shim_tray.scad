// MW115 Part 2: Gridfinity 2x2 Nib Loupe & Brass Shim Maintenance Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 76; D = 76; H = 20;
difference() {
  cube([W, D, H]);
  translate([22, 52, 7.5]) cylinder(h=14, r=13);   // 10x jeweler loupe bay
  translate([56, 54, 8.5]) cylinder(h=13, r=11);   // Silicone grease jar well
  translate([10, 10, 9]) cube([56, 14, 12]);       // Micromesh pad trough
  translate([10, 28, 10]) cube([56, 7, 11]);       // Brass flossing shim slot
}
