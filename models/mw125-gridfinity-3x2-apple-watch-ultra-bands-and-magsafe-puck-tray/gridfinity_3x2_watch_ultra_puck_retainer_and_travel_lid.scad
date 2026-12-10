// MW125 Part 3: Stackable Watch Ultra Vault Travel Lid with USB-C Cable Notch
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 125.5; W = 83.5; H = 10.5;
difference() {
  cube([L, W, H]);
  translate([4.2, 4.2, -0.5]) cube([L - 8.4, W - 8.4, 4.0]); // Inner stacking recess
  translate([30.0, -1.0, 4.5]) cube([11.0, 7.0, 8.0]); // Braided USB-C pass-through notch
}
