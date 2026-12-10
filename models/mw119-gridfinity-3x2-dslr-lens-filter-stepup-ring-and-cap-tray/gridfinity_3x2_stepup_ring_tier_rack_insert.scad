// MW119 Part 2: Tiered 49-82mm Step-Up Ring Rack Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 118; D = 76; H = 26;
difference() {
  cube([W, D, H]);
  for (ix = [10, 32, 54, 76])
    translate([ix, 8, 10]) cube([16, 60, 18]); // 49/58/67/77mm step-up ring slots
  translate([98, 8, 12]) cube([12, 60, 16]);  // Filter wrench slot
}