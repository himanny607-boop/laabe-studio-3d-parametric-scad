// MW108 Part 1: Parametric Under-Desk Ventilated Steam Deck & Handheld Cradle
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 140; D = 96; H = 46;
difference() {
  cube([W, D, H]);
  translate([10, 14, 18]) cube([120, 68, 30]);                // Ergonomic handheld cradle channel
  for (k = [0:4]) translate([22 + k*20, 22, 11]) cube([12, 52, 8]); // Rear airflow cooling flutes
}
