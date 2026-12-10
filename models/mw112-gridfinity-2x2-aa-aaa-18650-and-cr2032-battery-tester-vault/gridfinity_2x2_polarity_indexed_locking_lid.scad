// MW112 Part 3: 2x2 Polarity-Indexed Locking Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 84; D = 84; H = 14;
difference() {
  cube([W, D, H]);
  translate([10, 10, 7.5]) cube([64, 42, 8]);  // Battery sorting & test dish
  translate([10, 58, 8.5]) cube([64, 16, 7]);  // Dead-cell quarantine tray
}
