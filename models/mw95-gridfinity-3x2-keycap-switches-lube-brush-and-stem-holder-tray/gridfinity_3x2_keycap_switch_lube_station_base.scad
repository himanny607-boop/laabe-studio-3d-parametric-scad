// MW95 Part 1: Gridfinity 3x2 Keycap, Switches & Lube Station Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 26;
socket_w = 14.0; jar_r = 15.5;
difference() {
  cube([W, D, H]);
  for (ix = [0:3], iy = [0:2])
    translate([9.5 + ix*16, 14.5 + iy*20, 10]) cube([socket_w, 15, 18]);
  translate([98, 56, 8]) cylinder(h=20, r=jar_r);
  translate([80, 10, 11]) cube([36, 8, 17]);
  translate([80, 21, 13]) cube([36, 11, 15]);
}
