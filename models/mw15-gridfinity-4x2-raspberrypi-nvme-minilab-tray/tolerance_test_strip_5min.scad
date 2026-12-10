// MW15 5-Minute Tolerance Strip (NVMe Bay + MicroSD Slot + 6x2mm Magnet)
$fn = 48;
difference() {
    cube([42, 24, 8]);
    translate([4, 4, 2.6]) cube([23.0, 10.0, 6]);
    translate([6, 17.5, 2.8]) cube([15.0, 3.3, 6]);
    translate([34, 12, 2.2]) cylinder(h = 6, d = 6.2);
}
