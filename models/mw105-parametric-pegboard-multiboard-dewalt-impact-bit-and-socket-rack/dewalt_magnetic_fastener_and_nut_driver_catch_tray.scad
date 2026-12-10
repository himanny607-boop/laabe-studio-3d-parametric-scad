// MW105 Part 3: Magnetic Fastener & Nut-Driver Catch Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 160; D = 52; H = 26;
difference() {
  cube([W, D, H]);
  translate([8, 8, 8.5]) cube([100, D - 16, 20]);
  translate([114, 8, 10]) cube([W - 122, D - 16, 18]);
  for (cx = [36, 80]) translate([cx, D/2, 6]) cylinder(h=4, r=6.2);
}
