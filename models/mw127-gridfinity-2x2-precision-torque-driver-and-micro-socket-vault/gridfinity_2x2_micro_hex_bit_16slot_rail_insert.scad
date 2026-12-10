// MW127 Part 2: Removable 16-Slot 4mm/6.35mm Hex Bit Rail & Magnetic Screw Dish
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 77.5; W = 77.5; H = 19.0;
difference() {
  cube([L, W, H]);
  for (r = [0 : 3], c = [0 : 3]) {
    translate([12.5 + c * 17.5, 12.5 + r * 14.5, 6.5]) cylinder(h=14.0, r=4.3); // Hex bit socket
  }
  translate([6.0, 63.5, 8.0]) cube([65.5, 10.0, 13.0]); // Magnetic screw tray
}
