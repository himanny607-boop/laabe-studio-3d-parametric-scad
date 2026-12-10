// MW133 Part 2: Gridfinity 2x2 8-Bay Micro Spring-Bar & Crown Parts Deck
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 77.5; W = 77.5; H = 18.0;
difference() {
  cube([L, W, H]);
  for (ix = [0:3]) for (iy = [0:1])
    translate([6.5 + ix*16.5, 8.0 + iy*32.0, 6.5]) cube([13.5, 27.5, 13.0]);
}
