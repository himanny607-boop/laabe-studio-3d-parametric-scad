// MW105 Part 1: Parametric Pegboard/Multiboard DeWalt Impact Bit & Socket Main Rack
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 168; D = 64; H = 46;
difference() {
  cube([W, D, H]);
  for (i = [0:7]) translate([16 + i*19.4, 47, 20]) cylinder(h=28, r=7.6);
  for (j = [0:11]) translate([13 + j*12.9, 20, 22]) cylinder(h=26, r=4.2);
  translate([12, 29, 34]) cube([W - 24, 7, 14]);
}
