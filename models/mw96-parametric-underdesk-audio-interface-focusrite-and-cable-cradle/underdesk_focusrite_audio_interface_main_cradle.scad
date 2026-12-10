// MW96 Part 1: Parametric Under-Desk Focusrite Audio Interface Main Cradle
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 160; D = 112; H = 56;
inner_w = 116; wing_w = 14;
difference() {
  union() {
    translate([wing_w, 0, 0]) cube([W - 2*wing_w, D, H]);
    cube([W, D, 10]);
  }
  translate([22, 7, 11.5]) cube([inner_w, 97, H]);
  translate([44, 104, 20]) cube([72, 10, H]);
  for (wx = [7, W-7], wy = [24, 88])
    translate([wx, wy, 4]) cylinder(h=8, r=3.6);
}
