// MW120 Part 3 (120th Milestone): IEM Monitor & Adapter Command Bridge
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 168; D = 84; H = 22;
difference() {
  cube([W, D, H]);
  translate([36, 42, 9])  cylinder(h=15, r=22); // Left IEM shell & coiled cable nest
  translate([88, 42, 9])  cylinder(h=15, r=22); // Right IEM shell & tip case nest
  translate([122, 12, 8]) cube([36, 60, 16]);   // 3.5mm/6.35mm dongle & adapter tray
}