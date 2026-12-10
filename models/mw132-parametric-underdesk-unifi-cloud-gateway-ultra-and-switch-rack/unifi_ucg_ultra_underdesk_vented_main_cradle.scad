// MW132 Part 1: Parametric Under-Desk UniFi Cloud Gateway Ultra Vented Main Cradle
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 156.0; W = 136.0; H = 42.0;
difference() {
  cube([L, W, H]);
  translate([7.0, 6.0, 14.0]) cube([142.0, 122.0, 30.0]); // UCG-Ultra body cradle
  for (x = [22, 47, 72, 97, 122]) translate([x, 16.0, 9.5]) cube([12.0, 102.0, 6.0]); // Airflow channels
  translate([16.0, -1.0, 12.0]) cube([124.0, 15.0, 32.0]); // Front LCM & WAN/LAN cutout
}
