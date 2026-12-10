// MW111 Part 2: Right Mirrored Under-Desk Dual-Laptop & iPad Pro Cooling Bracket
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 180; D = 110; H = 62;
difference() {
  cube([W, D, H]);
  translate([14, 20, 20]) cube([152, 16, 44]);  // iPad Pro Bay
  translate([14, 44, 16]) cube([152, 22, 48]);  // Laptop Bay 2
  translate([14, 74, 16]) cube([152, 24, 48]);  // Laptop Bay 1
  for (cx = [7, 173]) for (cy = [24, 86]) translate([cx, cy, 44]) cylinder(h=20, r=4.5);
}
