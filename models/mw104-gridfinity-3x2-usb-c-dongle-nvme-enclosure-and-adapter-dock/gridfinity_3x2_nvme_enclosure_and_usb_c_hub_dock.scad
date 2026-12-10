// MW104 Part 1: Gridfinity 3x2 NVMe Enclosure & USB-C Hub Main Dock
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 42;
difference() {
  cube([W, D, H]);
  translate([8, 46, 16]) cube([110, 30, 28]);   // M.2 NVMe USB-C enclosure bay
  translate([8, 10, 20]) cube([50, 28, 24]);    // USB-C multiport hub slot
  translate([64, 10, 22]) cube([26, 28, 22]);   // HDMI / Ethernet dongle pocket
  translate([95, 10, 24]) cube([23, 28, 20]);   // Compact USB-C adapter well
}
