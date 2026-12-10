// MW116 Part 2: Gridfinity 3x2 Logic Analyzer & Dupont Harness Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 118; D = 76; H = 22;
difference() {
  cube([W, D, H]);
  translate([10, 10, 8.5]) cube([56, 56, 15]);   // Logic analyzer recessed dock
  translate([-1, 32, 12]) cube([13, 12, 12]);    // USB-C strain relief slot
  translate([74, 10, 8]) cube([34, 25, 16]);     // Dupont harness bay A
  translate([74, 41, 8]) cube([34, 25, 16]);     // Dupont harness bay B
}
