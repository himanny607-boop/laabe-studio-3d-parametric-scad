// MW110 Part 2: BGA Stencil Rack & Solder-Ball Jar Insert
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 118; D = 76; H = 22;
difference() {
  cube([W, D, H]);
  for (sx = [10, 24, 38, 52]) translate([sx, 10, 8]) cube([8, 56, 16]); // 4x BGA stencil slots
  for (cx = [82, 104]) for (cy = [22, 54]) translate([cx, cy, 7]) cylinder(h=17, r=10.5); // 4x solder-ball jars
}
