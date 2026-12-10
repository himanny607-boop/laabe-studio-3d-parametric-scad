// MW103 Part 3: Gridfinity 2x2 Metrology Protective Stackable Cap
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 14;
difference() {
  cube([W, D, H]);
  translate([5, 5, -0.5]) cube([W - 10, D - 10, 5.5]); // Inner alignment skirt
  translate([10, 10, 10.2]) cube([W - 20, D - 20, 5]); // Top stackable nest
}
