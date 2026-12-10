// MW90 Part 3 (90th Milestone Flagship): Snap-In 4-Channel Cable Comb & NVMe SSD Bay Module
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 36;
W = 112; D = 68; H = 28;
difference() {
  cube([W, D, H]);
  translate([8, 10, 10.5]) cube([58, 48, 20]);
  for (s = [0:3])
    translate([74, 10.6 + s*13.3, 11]) cube([30, 6.8, 19]);
}
