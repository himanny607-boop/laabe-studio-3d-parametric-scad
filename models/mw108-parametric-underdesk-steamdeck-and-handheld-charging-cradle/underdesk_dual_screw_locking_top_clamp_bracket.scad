// MW108 Part 3: Dual-Screw Under-Desk Locking Top Clamp Bracket
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 140; D = 42; H = 16;
difference() {
  cube([W, D, H]);
  translate([24, 21, 7]) cylinder(h=11, r=7.5);               // Left #8 countersunk screw seat
  translate([116, 21, 7]) cylinder(h=11, r=7.5);              // Right #8 countersunk screw seat
  translate([42, 9, 10]) cube([56, 24, 8]);                   // Weight-saving structural rib pocket
}
