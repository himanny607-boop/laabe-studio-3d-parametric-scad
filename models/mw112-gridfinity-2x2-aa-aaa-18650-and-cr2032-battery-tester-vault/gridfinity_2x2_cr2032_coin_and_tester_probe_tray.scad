// MW112 Part 2: CR2032 Coin Cell Dispenser & Voltage Tester Probe Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 76; D = 76; H = 20;
difference() {
  cube([W, D, H]);
  for (sx = [10, 22, 34, 46]) translate([sx, 10, 7]) cube([7, 26, 15]); // 4x CR2032 vertical slots
  translate([10, 44, 6.5]) cube([56, 22, 15]);                          // Voltage tester & probe cradle
}
