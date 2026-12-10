// MW123 Part 3: Rear 230W Brick Stop & 5-Channel Thunderbolt 4 Cable Comb
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
L = 164; W = 44; H = 32;
difference() {
  cube([L, W, H]);
  for (k = [0:4]) translate([12 + k*32, -1, 12]) cube([12, 27, 22]); // 5x TB4 / DP / 2.5GbE cable slots
  translate([14, 30, 20]) cube([136, 12, 14]); // 230W DC brick stop groove
}
