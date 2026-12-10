// MW91 Part 3: Stackable Gridfinity 2x2 AirTag & Battery Vault Dust Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 36;
W = 84; D = 84; H = 11;
difference() {
  cube([W, D, H]);
  translate([4.2, 4.2, -0.1]) cube([W - 8.4, D - 8.4, 3.1]);
  translate([6.4, 6.4, 8.0]) cube([W - 12.8, D - 12.8, 4]);
}
