// MW126 Part 2: Center Dual-Bay Thermal Bridge Divider (Dual Mac Mini M4 Pro)
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
L = 144.0; W = 44.0; H = 66.0;
difference() {
  union() {
    translate([0, 16.0, 0.0]) cube([L, 12.0, H]); // Central mounting spine
    translate([0, 0.0, 0.0]) cube([L, W, 14.5]); // Twin-bay support ledges
  }
  for (sx = [22.0, 72.0, 122.0]) {
    translate([sx, 22.0, 58.0]) cylinder(h=10.0, r=2.6); // Top screw mount
  }
  translate([12.0, 19.0, -0.5]) cube([120.0, 6.0, 4.5]); // Bottom airflow plenum channel
}
