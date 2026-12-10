// MW116 Part 3: Gridfinity 3x2 Micrograbber Hook & Alligator Clip Lid
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 16;
difference() {
  cube([W, D, H]);
  for (cx = [18, 36, 54, 72, 90, 108]) translate([cx - 5.2, 10, 6.5]) cube([10.4, 36, 11]); // 6x SMD hooks
  translate([12, 54, 6]) cube([102, 20, 12]);                                                // Alligator clips
}
