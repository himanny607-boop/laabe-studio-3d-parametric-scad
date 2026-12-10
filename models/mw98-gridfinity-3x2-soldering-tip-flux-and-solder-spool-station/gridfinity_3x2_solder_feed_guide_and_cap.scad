// MW98 Part 3: Gridfinity 3x2 Stackable Dust Cap & Solder Feed Guide
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 126; D = 84; H = 12;
difference() {
  cube([W, D, H]);
  translate([8, 8, 7.5]) cube([110, 68, 6]);
}
translate([22, 10, 7.5]) cube([28, 12, 3.2]);
