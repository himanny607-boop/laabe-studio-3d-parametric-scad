// MW123 Part 2: Right Under-Desk CalDigit TS4 Thunderbolt 4 Dock Bracket (Mirrored)
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 148; W = 48; H = 84;
difference() {
  cube([L, W, H]);
  translate([8, -2, 28]) cube([132, 36, 58]); // CalDigit TS4 aluminum chassis cradle (mirrored)
  for (sx = [24, 74, 124]) translate([sx, 41, 72]) cylinder(h=14, r=4.4); // #8 countersunk screw bores
  for (vx = [24, 52, 80, 108]) translate([vx, 8, -0.5]) cube([16, 32, 4.0]); // Passive airflow vents
}
