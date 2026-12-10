// MW113 Part 2: Gridfinity 3x2 GPIO Jumper, Heatsink & MicroSD Caddy
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 118; D = 76; H = 22;
difference() {
  cube([W, D, H]);
  for (i = [0:3]) translate([10, 10 + i*15, 10]) cube([58, 10, 14]); // 4x Dupont channels
  translate([76, 10, 8.5]) cube([32, 34, 15]);                        // Active cooler bay
  for (k = [0:2]) translate([76 + k*11, 50, 11]) cube([8, 16, 13]);   // 3x MicroSD slots
}
