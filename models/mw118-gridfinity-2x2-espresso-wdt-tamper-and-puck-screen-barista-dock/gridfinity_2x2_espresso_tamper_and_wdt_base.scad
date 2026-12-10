// MW118 Part 1: Gridfinity 2x2 Espresso Tamper & Magnetic WDT Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 48;
difference() {
  cube([W, D, H]);
  translate([36, 42, 26]) cylinder(h=24, r=29.8); // 58.5mm calibrated tamper cradle
  translate([36, 42, 18]) cylinder(h=10, r=21.0); // Stepped inner tamper base recess
  translate([71, 24, 14]) cylinder(h=36, r=9.2);  // Magnetic 9-needle WDT holster
  translate([71, 60, 18]) cylinder(h=32, r=8.0);  // Group-head brush well
}
