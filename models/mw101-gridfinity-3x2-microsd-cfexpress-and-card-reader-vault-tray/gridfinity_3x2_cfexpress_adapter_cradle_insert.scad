// MW101 Part 2: Removable CFexpress Adapter & USB-C Short Cable Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 118; D = 76; H = 22;
difference() {
  cube([W, D, H]);
  translate([8, 10, 7.5]) cube([66, 56, 16]);          // Short USB-C cable well
  for (k = [0:2])
    translate([82, 12 + k*19, 9]) cube([28, 13.5, 15]); // SD/CFexpress adapters
}
