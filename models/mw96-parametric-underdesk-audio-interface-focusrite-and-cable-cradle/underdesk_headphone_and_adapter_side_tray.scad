// MW96 Part 3: Under-Desk Headphone Adapter & Cable Side Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 96; D = 78; H = 22;
difference() {
  cube([W, D, H]);
  for (ax = [22, 48, 74])
    translate([ax, 56, 6]) cylinder(h=18, r=8.5);
  translate([10, 10, 6.5]) cube([76, 28, 17]);
}
