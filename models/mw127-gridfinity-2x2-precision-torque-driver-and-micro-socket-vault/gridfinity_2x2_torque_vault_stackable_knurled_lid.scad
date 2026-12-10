// MW127 Part 3: Stackable Knurled Dust-Proof Torque Vault Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 83.5; W = 83.5; H = 10.5;
difference() {
  cube([L, W, H]);
  translate([4.0, 4.0, -0.5]) cube([L - 8.0, W - 8.0, 3.9]); // Inner Gridfinity stacking lip
}
