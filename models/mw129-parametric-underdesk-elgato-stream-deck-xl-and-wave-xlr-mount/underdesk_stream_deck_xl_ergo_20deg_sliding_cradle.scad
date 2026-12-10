// MW129 Part 1: Under-Desk Elgato Stream Deck XL Ventilated Cradle
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 188.0; W = 118.0; H = 46.0;
difference() {
  cube([L, W, H]);
  translate([11.0, 12.0, 20.0]) cube([L - 22.0, W - 26.0, 28.0]);
  translate([L/2 - 14.0, W - 18.0, 24.0]) cube([28.0, 20.0, 24.0]);
  for (k = [0 : 4]) translate([26.0 + k * 31.0, 26.0, 16.0]) cube([12.0, W - 54.0, 6.0]);
}
