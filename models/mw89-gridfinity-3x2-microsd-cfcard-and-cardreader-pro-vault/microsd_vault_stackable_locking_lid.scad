// MW89 Part 3: Stackable Gridfinity 3x2 Dust-Seal Locking Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 36;
W = 126; D = 84; H = 12;
difference() {
  cube([W, D, H]);
  translate([4.5, 4.5, -0.1]) cube([W - 9, D - 9, 3.3]);
  translate([7, 7, 8.6]) cube([W - 14, D - 14, 4]);
}
