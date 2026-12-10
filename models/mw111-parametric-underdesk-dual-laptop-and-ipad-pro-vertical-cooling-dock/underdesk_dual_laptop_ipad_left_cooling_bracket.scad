// MW111 Part 1: Left Under-Desk Dual-Laptop & iPad Pro Vertical Cooling Bracket
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 180; D = 110; H = 62;
difference() {
  cube([W, D, H]);
  translate([14, 12, 16]) cube([152, 24, 48]);  // Laptop Bay 1 (MacBook Pro 16 / Workstation)
  translate([14, 44, 16]) cube([152, 22, 48]);  // Laptop Bay 2 (MacBook Air / Ultrabook)
  translate([14, 74, 20]) cube([152, 16, 44]);  // iPad Pro 13-inch Bay
  for (cx = [7, 173]) for (cy = [24, 86]) translate([cx, cy, 44]) cylinder(h=20, r=4.5); // M5 mount countersinks
}
