// MW115 Part 1: Gridfinity 2x2 Fountain Pen & Ink Sample Vial Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 48;
difference() {
  cube([W, D, H]);
  for (cx = [20, 42, 64]) translate([cx, 62, 18]) cylinder(h=32, r=9.2); // 3x 5mL ink vials
  for (cx = [22, 44]) translate([cx, 26, 16]) cylinder(h=34, r=8.2);     // 2x Fountain pens
  translate([65, 26, 20]) cylinder(h=30, r=6.5);                         // Ink syringe well
}
