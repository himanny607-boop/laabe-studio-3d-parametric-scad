// MW99 Part 2: 6-Slot Rear Cable Management Channel Comb
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 148; D = 42; H = 32;
difference() {
  cube([W, D, H]);
  for (i = [0:5]) translate([10 + i*22, 6, 11]) cube([14, 30, 23]);
}
