// MW91 Part 2: Mini Coin-Cell Voltage Tester & AirTag Pry-Tool Insert Caddy
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 36;
W = 76; D = 54; H = 16;
difference() {
  cube([W, D, H]);
  translate([8, 9, 6.5]) cube([40, 36, 12]);
  translate([54, 9, 7.5]) cube([14, 36, 10]);
}
