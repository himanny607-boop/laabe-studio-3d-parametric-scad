// MW14 5-Minute Tolerance Calibration Strip (6x2mm Magnets + Hex Slot)
$fn = 48;
difference() {
    cube([68, 20, 7]);
    translate([12, 10, 2.0]) cylinder(h = 6, d = 6.0);
    translate([26, 10, 2.0]) cylinder(h = 6, d = 6.2);
    translate([40, 10, 2.0]) cylinder(h = 6, d = 6.4);
    translate([51, 4, 2.2]) cube([11, 12, 6]);
}
