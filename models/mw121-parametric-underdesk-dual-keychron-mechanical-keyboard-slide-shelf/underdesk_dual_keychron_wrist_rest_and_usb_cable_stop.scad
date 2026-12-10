// MW121 Part 3: Wrist-Rest Cradle & Aviator USB-C Cable Stop
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 168; W = 42; H = 26;
difference() {
  cube([L, W, H]);
  translate([12, 8, 12])  cube([106, 26, 16]); // Rear keyboard bumper & wrist-rest rest
  translate([128, 12, 10]) cube([30, 18, 18]); // Coiled aviator USB-C connector saddle
}