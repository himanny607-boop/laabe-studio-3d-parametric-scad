// MW62 Part 1: Gridfinity 3x2 Pinecil/TS100 Soldering Iron & 6-Tip Rack Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 126.0; ly = 84.0; h = 34.0; wall = 5.0; tol = 0.2;
module mw62_iron_and_tip_base() {
    difference() {
        cube([lx, ly, h]);
        translate([8.0, 10.0, 14.0]) cube([110.0, 24.0, 22.0]);
        for (k = [0:5]) {
            translate([10.5 + k * 18.8, 42.0, 10.0]) cube([11.0, 32.0, 26.0]);
        }
    }
    translate([30.0, 12.0, 14.0]) cube([8.0, 20.0, 8.0]);
    translate([86.0, 12.0, 14.0]) cube([8.0, 20.0, 8.0]);
}
mw62_iron_and_tip_base();
