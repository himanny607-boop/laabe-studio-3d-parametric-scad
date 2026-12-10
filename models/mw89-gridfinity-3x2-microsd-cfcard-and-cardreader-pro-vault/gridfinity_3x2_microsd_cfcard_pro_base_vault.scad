// MW89 Part 1: Gridfinity 3x2 MicroSD (12x) + CFexpress/CF (4x) & Card Reader Pro Vault
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 36;
units_x = 3; units_y = 2; pitch = 42;
W = units_x * pitch; D = units_y * pitch; H = 34;
module base_vault() {
  difference() {
    cube([W, D, H]);
    for (r = [0:1], c = [0:5])
      translate([10.8 + c*10.6, 47.4 + r*15.0, 16]) cube([4.4, 11.2, 20]);
    for (c = [0:3])
      translate([12.4 + c*16.5, 11, 12]) cube([7.2, 26, 24]);
    translate([80, 10, 13.5]) cube([38, 64, 22]);
  }
}
base_vault();
