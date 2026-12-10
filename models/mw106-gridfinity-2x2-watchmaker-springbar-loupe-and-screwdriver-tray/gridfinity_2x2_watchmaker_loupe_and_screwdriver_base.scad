// MW106 Part 1: Gridfinity 2x2 Watchmaker Loupe, 6-Driver & Spring-Bar Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 44;
difference() {
  cube([W, D, H]);
  translate([26, 56, 16]) cylinder(h=30, r=17.5);         // 10x jeweler loupe well
  for (k = [0:5]) translate([55 + (k%2)*16, 44 + floor(k/2)*14, 15]) cylinder(h=31, r=4.8);
  translate([8, 8, 24]) cube([68, 14, 22]);               // Spring-bar fork & tweezers slot
  translate([8, 26, 28]) cube([36, 9, 18]);               // Caseback opener slot
}
