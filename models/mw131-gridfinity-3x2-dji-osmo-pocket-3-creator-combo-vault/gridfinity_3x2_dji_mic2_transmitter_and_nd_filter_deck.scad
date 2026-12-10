// MW131 Part 2: Gridfinity 3x2 DJI Mic 2 Transmitter & ND Filter Organizer Deck
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 119.5; W = 77.5; H = 20.0;
difference() {
  cube([L, W, H]);
  translate([10.0, 12.0, 6.5]) cube([48.0, 32.0, 15.0]); // DJI Mic 2 transmitter pocket
  for (x = [67.5, 85.5, 103.5]) translate([x, 14.0, 9.5]) cube([13.0, 28.0, 12.0]); // 3x ND filter slots
  translate([10.0, 52.0, 8.0]) cube([99.5, 16.0, 14.0]); // USB-C cable & microSD tray
}
