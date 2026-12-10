// MW113 Part 3: Gridfinity 3x2 Vented NVMe Airflow Shroud
// License: Non-Exclusive (Laabe Studio / QuanTong Master Inc)
$fn = 64;
W = 126; D = 84; H = 14;
difference() {
  cube([W, D, H]);
  translate([10, 10, 9]) cube([106, 64, 6]);
  translate([52, 42, 6.5]) cylinder(h=8, r=20);        // 40mm fan plenum recess
}
for (k = [0:5]) translate([18 + k*15.5, 16, 9]) cube([6.5, 52, 3.2]); // Cooling louver ribs
