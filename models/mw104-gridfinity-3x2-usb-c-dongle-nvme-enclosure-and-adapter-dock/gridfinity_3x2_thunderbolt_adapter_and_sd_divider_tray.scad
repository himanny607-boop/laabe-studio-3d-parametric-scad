// MW104 Part 2: Gridfinity 3x2 Thunderbolt Adapter & SD/microSD Divider Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 118; D = 76; H = 22;
difference() {
  cube([W, D, H]);
  translate([7, 8, 8]) cube([61, 60, 16]);
  for (i = [0:3]) translate([74 + i*9.5, 10, 9]) cube([6, 30, 15]);
  for (j = [0:4]) translate([74 + j*7.6, 46, 11]) cube([4.4, 20, 13]);
}
