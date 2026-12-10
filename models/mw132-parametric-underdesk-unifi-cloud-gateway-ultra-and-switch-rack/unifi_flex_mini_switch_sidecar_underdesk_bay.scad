// MW132 Part 2: UniFi Switch Flex Mini Under-Desk Sidecar Bay
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 122.0; W = 108.0; H = 34.0;
difference() {
  cube([L, W, H]);
  translate([7.0, 5.0, 12.0]) cube([108.0, 97.0, 24.0]); // Flex Mini switch cavity
  translate([14.0, 92.0, 10.0]) cube([94.0, 18.0, 26.0]); // Rear RJ45 pass-through
}
