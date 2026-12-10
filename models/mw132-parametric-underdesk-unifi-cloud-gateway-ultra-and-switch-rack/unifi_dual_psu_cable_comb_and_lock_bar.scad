// MW132 Part 3: UniFi Dual PSU Cable Comb & Front Retention Lock Bar
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 156.0; W = 36.0; H = 22.0;
difference() {
  cube([L, W, H]);
  for (x = [17.8, 39.8, 61.8, 83.8, 105.8, 127.8]) translate([x, 6.0, 10.5]) cube([8.4, 24.0, 13.0]);
}
