// MW64 Part 3: 4-Cell Micro Spring-Bar Pin (18/20/22mm) & Clasp Lid
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 84.0; h = 14.0; tol = 0.2;
module mw64_springbar_pin_lid() {
    difference() {
        cube([lx, ly, h]);
        for (rx = [8.0, 45.0]) {
            for (ry = [8.0, 45.0]) {
                translate([rx, ry, 5.5]) cube([31.0, 31.0, 10.0]);
            }
        }
    }
}
mw64_springbar_pin_lid();
