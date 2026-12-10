// MW117 Part 2: Under-Desk Compact USB Audio Mixer & XLR Side Bay
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 140; D = 94; H = 48;
difference() {
  cube([W, D, H]);
  translate([12, 10, 16]) cube([116, 72, 34]); // Audio interface cavity
  translate([26, 78, 22]) cube([88, 18, 28]);  // Dual XLR / TRS rear pass-through
}
for (rx = [32, 56, 84, 108]) translate([rx - 2.5, 16, 16]) cube([5, 60, 3.5]); // Cooling ribs
