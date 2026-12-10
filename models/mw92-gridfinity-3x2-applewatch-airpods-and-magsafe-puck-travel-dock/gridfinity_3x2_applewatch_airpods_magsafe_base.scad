// MW92 Part 1: Gridfinity 3x2 Apple Watch, AirPods & MagSafe Puck Travel Dock Base
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 28;
magsafe_r = 28.2; watch_r = 14.6;
difference() {
  cube([W, D, H]);
  translate([34, 42, 12]) cylinder(h=18, r=magsafe_r);
  translate([29.5, 42, 14]) cube([9, 40, 16]);
  translate([93, 58, 13]) cylinder(h=17, r=watch_r);
  translate([89, 58, 15]) cube([8, 26, 15]);
  translate([70, 10, 11]) cube([48, 26, 19]);
}
