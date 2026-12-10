// MW102 Part 2: Under-Desk Slide Rail & 4x M4 Countersunk Screw Bridge
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 148; D = 46; H = 24;
difference() {
  cube([W, D, H]);
  translate([8, 14, 14]) cube([132, 18, 12]);         // Slide rail relief track
  for (sx = [20, 56, 92, 128])
    translate([sx, 23, 8]) cylinder(h=18, r=5.2);     // M4 countersunk mounting bosses
}
