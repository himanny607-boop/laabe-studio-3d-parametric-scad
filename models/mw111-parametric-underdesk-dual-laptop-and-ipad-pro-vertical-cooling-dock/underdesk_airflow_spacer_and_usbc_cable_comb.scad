// MW111 Part 3: Under-Desk 6-Slot Thunderbolt / USB-C Cable Retention Comb
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 160; D = 54; H = 28;
difference() {
  cube([W, D, H]);
  for (k = [0:5]) translate([14 + k*23, 8, 10]) cube([12, 38, 20]); // 6x USB-C / TB4 cable slots
}
