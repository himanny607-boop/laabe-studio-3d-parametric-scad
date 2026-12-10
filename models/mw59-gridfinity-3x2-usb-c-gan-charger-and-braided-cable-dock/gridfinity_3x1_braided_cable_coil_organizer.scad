// MW59 Part 2: Gridfinity 3x1 Braided USB-C Cable Coil Organizer
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 126.0; ly = 42.0; h = 30.0;
module mw59_cable_coil_rack() {
    difference() {
        cube([lx, ly, h]);
        for (x0 = [6.0, 46.0, 86.0]) {
            translate([x0, 6.0, 8.0]) cube([34.0, 30.0, 24.0]);
            translate([x0 + 9.0, -1.0, 18.0]) cube([16.0, 11.0, 14.0]);
        }
    }
}
mw59_cable_coil_rack();
