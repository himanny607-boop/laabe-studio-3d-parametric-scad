// MW122 Part 3: Mini-ITX Magnetic M.2 Screw Catch Plate (3x 6x2mm Magnet Pockets)
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
L = 120.0; W = 78.0; H = 8.5;
difference() {
  cube([L, W, H]);
  translate([8, 8, 4.3]) cube([104, 62, 5]); // Anti-roll screw catch dish
  for (cx = [28, 60, 92]) translate([cx, 39, -0.1]) cylinder(h=2.3, r=3.15); // 6x2mm magnet bores
}
