// MW52 Part 1: Gridfinity 2x2 Caliper & Micrometer Precision Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 84.0; h = 28.0;
module mw52_caliper_base() {
    difference() {
        cube([lx, ly, h]);
        translate([8.0, 48.0, 9.0]) cube([68.0, 28.0, 21.0]);
        translate([8.0, 12.0, 9.0]) cube([26.0, 38.0, 21.0]);
        translate([42.0, 10.0, 10.0]) cube([34.0, 30.0, 20.0]);
        translate([21.0, 26.0, 5.5]) cylinder(r=6.2, h=24, $fn=36);
    }
}
mw52_caliper_base();
