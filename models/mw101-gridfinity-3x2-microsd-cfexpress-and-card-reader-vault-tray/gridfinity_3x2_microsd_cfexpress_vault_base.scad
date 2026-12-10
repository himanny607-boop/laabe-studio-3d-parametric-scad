// MW101 Part 1: Gridfinity 3x2 MicroSD, CFexpress & Card Reader Vault Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 38;
difference() {
  cube([W, D, H]);
  translate([8, 10, 14]) cube([54, 64, 26]);          // USB-C card reader bay
  translate([35, 10, 12]) cylinder(h=28, r=9.5);      // Finger extraction scoop
  for (i = [0:3])
    translate([70 + i*12.5, 48, 16]) cube([7.5, 27, 24]); // 4x CFexpress slots
  for (r = [0:1]) for (c = [0:5])
    translate([69 + c*8.4, 12 + r*16, 22]) cube([4.8, 11.5, 18]); // 12x MicroSD
}
