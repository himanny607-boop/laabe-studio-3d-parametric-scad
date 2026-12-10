// MW100 Part 3: 100th Centennial Gridfinity 4x3 Monolith Stackable Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 168; D = 126; H = 14;
difference() {
  cube([W, D, H]);
  translate([10, 10, 9]) cube([148, 106, 7]);
}
translate([48, 48, 9]) cube([72, 30, 2.4]);
