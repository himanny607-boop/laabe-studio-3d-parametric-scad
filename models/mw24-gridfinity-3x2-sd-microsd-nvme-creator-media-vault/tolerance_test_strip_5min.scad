// MW24 5-Minute Tolerance Test Strip (SD, MicroSD, USB-C, NVMe, 6mm Magnet)
difference() {
    cube([96.0, 28.0, 11.0]);
    translate([6.0, 4.0, 3.5])  cube([3.2, 20.0, 8.0]);   // SD
    translate([15.0, 7.0, 4.5]) cube([2.2, 14.0, 7.0]);   // MicroSD
    translate([24.0, 9.0, 3.5]) cube([14.0, 10.0, 8.0]);  // USB-C
    translate([45.0, 6.0, 4.0]) cube([24.0, 16.0, 7.5]);  // NVMe Width
    translate([82.0, 14.0, 8.4]) cylinder(d = 6.2, h = 3.0, $fn = 36);
}
