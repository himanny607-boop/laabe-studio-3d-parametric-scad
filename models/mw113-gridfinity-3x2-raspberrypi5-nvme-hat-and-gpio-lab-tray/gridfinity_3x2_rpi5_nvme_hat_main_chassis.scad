// MW113 Part 1: Gridfinity 3x2 Raspberry Pi 5 & NVMe HAT Main Chassis
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 38;
difference() {
  cube([W, D, H]);
  translate([10, 13.5, 16]) cube([86, 57, 24]);        // Pi 5 + NVMe HAT bay
  translate([102, 14, 20]) cube([16, 56, 20]);         // M.2 2242 thermal pocket
  translate([22, -1, 26]) cube([56, 15, 14]);          // USB-C / Dual micro-HDMI relief
}
for (p = [[14,17.5],[72,17.5],[14,66.5],[72,66.5]])
  translate([p[0], p[1], 16]) cylinder(h=7.5, r=3.2);  // M2.5 Pi5 mounting standoffs
