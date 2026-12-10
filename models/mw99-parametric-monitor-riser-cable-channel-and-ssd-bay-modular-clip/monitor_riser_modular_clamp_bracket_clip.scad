// MW99 Part 3: Parametric Monitor Riser Modular Retention Clip
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 64; D = 46; H = 36;
difference() {
  cube([W, D, H]);
  translate([12, 8, 14]) cube([40, 30, 24]);
  translate([32, 23, 8]) cylinder(h=10, r=6);
}
