// MW106 Part 3: Gridfinity 2x2 Horology Anti-Dust Stacking Cap
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 14;
difference() {
  cube([W, D, H]);
  translate([9, 9, 8.5]) cube([W - 18, D - 18, 7]);
  translate([W/2, D/2, 12]) cylinder(h=4, r=12);
}
