// MW117 Part 1: Parametric Under-Desk Stream Deck 25-Deg Tilt Cradle
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 148; D = 102; H = 54;
difference() {
  hull() {
    cube([W, 1, 24]);
    translate([0, D - 1, 0]) cube([W, 1, H]);
  }
  translate([14, 14, 16]) rotate([16, 0, 0]) cube([120, 72, 34]); // Stream Deck pocket
  translate([62, 82, 22]) cube([24, 22, 34]);                     // Rear USB-C relief
}
