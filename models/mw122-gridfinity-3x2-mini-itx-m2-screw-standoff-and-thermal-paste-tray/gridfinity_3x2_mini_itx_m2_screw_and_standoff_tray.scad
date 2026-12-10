// MW122 Part 1: Gridfinity 3x2 Mini-ITX M.2 Screw, Standoff & Thermal Paste Tray
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 48;
L = 125.5; W = 83.5; H = 28.0;
difference() {
  cube([L, W, H]);
  for (i = [0:3]) translate([5 + i*29.5, 44, 9]) cube([26, 34.5, 20]); // M2/M2.5/M3/6-32 screw bays
  translate([5, 6, 10.5]) cube([77, 15, 19]); // Thermal paste syringe bay A
  translate([5, 24.5, 10.5]) cube([77, 15, 19]); // Thermal paste syringe bay B
  for (cx = [96, 111.5], cy = [12, 23, 34])
    translate([cx, cy, 12]) cylinder(h=18, r=4.8); // M.2 brass standoff wells
}
