// MW121 Part 2: Right Dual-Tier Keychron Under-Desk Slide Rail (Mirrored Pair)
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 210; W = 46; H = 74;
difference() {
  cube([L, W, H]);
  translate([12, 12, 46]) cube([186, 22, 30]); // Mirrored Keychron rail channel
  for (px = [28, 105, 182])
    translate([px, 23, 38]) cylinder(h=38, r=4.2); // Countersunk #8 wood screw bores
}