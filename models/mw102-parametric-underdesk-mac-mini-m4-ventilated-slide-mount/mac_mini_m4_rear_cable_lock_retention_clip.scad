// MW102 Part 3: Rear Retention Clip & 4-Channel Thunderbolt/AC Cable Comb
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 134; D = 38; H = 26;
difference() {
  cube([W, D, H]);
  translate([10, 10, 15]) cube([114, 18, 13]);        // Rear lock channel
  for (i = [0:3])
    translate([22 + i*26, -1, 12]) cube([12, 19, 16]); // 4x cable routing combs
}
