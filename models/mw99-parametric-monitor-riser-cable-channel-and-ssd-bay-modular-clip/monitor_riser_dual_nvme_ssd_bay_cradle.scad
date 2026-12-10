// MW99 Part 1: Dual External NVMe / SATA SSD Bay Cradle
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 148; D = 86; H = 38;
difference() {
  cube([W, D, H]);
  translate([10, 10, 12]) cube([60, 66, 28]);
  translate([78, 10, 12]) cube([60, 66, 28]);
}
