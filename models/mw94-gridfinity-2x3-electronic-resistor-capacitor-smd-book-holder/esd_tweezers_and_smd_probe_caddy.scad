// MW94 Part 2: ESD Precision Tweezers & SMD Vacuum Pick Front Caddy
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
W = 78; D = 44; H = 26;
difference() {
  cube([W, D, H]);
  for (i = [0:3])
    translate([8.7 + i*11.5, 7, 6.5]) cube([7.6, 30, 22]);
  translate([54, 7, 9]) cube([18, 30, 20]);
}
