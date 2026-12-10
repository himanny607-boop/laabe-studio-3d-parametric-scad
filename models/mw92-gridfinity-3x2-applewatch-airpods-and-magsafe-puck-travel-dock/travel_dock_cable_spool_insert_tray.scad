// MW92 Part 2: Dual USB-C Cable Spool & Plug Retention Insert Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 118; D = 76; H = 16;
difference() {
  cube([W, D, H]);
  for (cx = [34, 84]) {
    difference() {
      translate([cx, 38, 5.5]) cylinder(h=12, r=26);
      translate([cx, 38, 5.0]) cylinder(h=13, r=10.5);
    }
  }
  translate([54, 14, 7.5]) cube([10, 48, 10]);
}
