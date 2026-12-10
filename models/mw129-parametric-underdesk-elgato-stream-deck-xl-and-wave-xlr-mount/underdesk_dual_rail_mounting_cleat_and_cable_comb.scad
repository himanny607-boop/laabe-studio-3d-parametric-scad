// MW129 Part 3: Under-Desk Dual-Rail Cleat & 5-Slot Cable Comb
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 184.0; W = 36.0; H = 18.0;
difference() {
  cube([L, W, H]);
  for (xm = [18.0, 62.0, 122.0, 166.0]) translate([xm, W/2, 7.5]) cylinder(h=12.0, r=4.2);
  for (k = [0 : 4]) translate([30.4 + k * 29.0, -1.0, 7.0]) cube([7.2, 13.0, 13.0]);
  translate([8.0, W - 9.5, 12.0]) cube([L - 16.0, 6.5, 8.0]);
}
