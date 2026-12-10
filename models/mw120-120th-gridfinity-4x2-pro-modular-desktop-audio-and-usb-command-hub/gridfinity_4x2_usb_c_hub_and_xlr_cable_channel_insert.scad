// MW120 Part 2 (120th Milestone): USB-C Hub & Cable Channel Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 160; D = 76; H = 28;
difference() {
  cube([W, D, H]);
  translate([10, 12, 10])  cube([98, 34, 20]); // 10Gbps USB-C / Thunderbolt hub bay
  translate([10, 54, 12])  cube([140, 14, 18]); // Rear cable routing channel
  translate([118, 12, 11]) cube([32, 34, 19]); // SD / MicroSD card dock
}