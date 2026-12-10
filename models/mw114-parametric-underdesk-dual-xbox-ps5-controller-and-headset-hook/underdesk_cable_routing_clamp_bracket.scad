// MW114 Part 3: 3-Channel Under-Desk Cable Routing Clamp Bracket
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 96; D = 48; H = 24;
difference() {
  cube([W, D, H]);
  for (cx = [28, 48, 68]) translate([cx - 5.5, 6, 11.5]) cube([11, 36, 14]);
  for (mx = [11, 85]) translate([mx, 24, 17]) cylinder(h=9, r=5.2); // Countersunk screw pads
}
