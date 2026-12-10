// MW118 Part 2: Gridfinity 2x2 Puck Screen Drying & Basket Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 76; D = 76; H = 22;
difference() {
  cube([W, D, H]);
  for (sy = [14, 24, 34]) translate([10, sy - 2.3, 7.5]) cube([56, 4.6, 16]); // 3x 58.5mm puck screens
  translate([38, 56, 9]) cylinder(h=15, r=16.0);                               // Precision filter basket bay
}
