// MW106 Part 2: Gridfinity 2x2 Spring-Bar, Crown & SR626SW Cell Dish
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 76; D = 76; H = 20;
difference() {
  cube([W, D, H]);
  translate([7, 7, 7.5]) cube([28, 28, 14]);
  translate([41, 7, 7.5]) cube([28, 28, 14]);
  translate([7, 41, 7.5]) cube([28, 28, 14]);
  translate([41, 41, 7.5]) cube([28, 28, 14]);
}
