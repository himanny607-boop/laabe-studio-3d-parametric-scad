// MW124 Part 3: Gridfinity 2x2 Acoustic-Wave Dust Cover with Cable Pass-Through Notch
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 83.5; W = 83.5; H = 10.5;
difference() {
  cube([L, W, H]);
  translate([4.5, 4.5, -0.2]) cube([L-9, W-9, 2.6]); // Stackable lip step
  translate([35.0, -1, 5.5]) cube([13.5, 13.0, 6.0]); // Braided IEM cable notch
}
