// MW52 Part 3: Micrometer Calibration Rod & Wrench Insert
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 76.0; ly = 36.0; h = 20.0;
module mw52_calibration_insert() {
    difference() {
        cube([lx, ly, h]);
        translate([8.0, 7.0, 8.0]) cube([60.0, 8.0, 14.0]);
        translate([10.0, 21.0, 9.0]) cube([56.0, 8.0, 13.0]);
    }
}
mw52_calibration_insert();
