// MW102 Part 1: Mac Mini M4 Under-Desk Ventilated Chassis Tray (127x127x50mm fit)
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 152; D = 142; H = 58;
difference() {
  cube([W, D, H]);
  translate([12, 7, 10]) cube([128, 128, 50]);        // Mac Mini M4 clearance bay
  translate([24, 130, 14]) cube([104, 14, 46]);       // Rear I/O & exhaust channel
  translate([32, -1, 22]) cube([88, 11, 38]);         // Front USB-C / audio access
  for (i = [0:4])
    translate([24 + i*23, 18, 5.8]) cube([11, 106, 6]); // Floor airflow channels
  translate([126, 122, -0.5]) cylinder(h=4, r=11);    // Power button finger relief
}
