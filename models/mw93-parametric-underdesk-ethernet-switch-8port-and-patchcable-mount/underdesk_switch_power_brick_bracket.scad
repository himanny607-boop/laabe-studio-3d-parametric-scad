// MW93 Part 3: Under-Desk Switch Power Brick Retention Bracket
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 88; D = 54; H = 28;
difference() {
  union() {
    translate([14, 0, 0]) cube([60, D, H]);
    cube([W, D, 7.5]);
  }
  translate([19, 6, 9]) cube([50, 42, H]);
  translate([19, 22, 5.5]) cube([50, 10, 6]);
  for (sx = [7, 81])
    translate([sx, 27, 3.0]) cylinder(h=8, r=3.2);
}
