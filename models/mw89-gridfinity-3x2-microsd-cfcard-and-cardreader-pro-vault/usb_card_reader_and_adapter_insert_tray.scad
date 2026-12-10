// MW89 Part 2: Removable USB-C Card Reader & Full-Size SD Adapter Insert Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 36;
W = 116; D = 74; H = 18;
difference() {
  cube([W, D, H]);
  translate([8, 10, 6.5]) cube([60, 54, 14]);
  for (r = [0:2])
    translate([76, 11.8 + r*19, 6]) cube([32, 12.4, 14]);
}
