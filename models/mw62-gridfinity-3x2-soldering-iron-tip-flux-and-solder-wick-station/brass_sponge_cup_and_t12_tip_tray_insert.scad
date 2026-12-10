// MW62 Part 3: Brass Sponge Cup & T12 Micro-Tip Tray Insert
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 76.0; ly = 34.0; h = 20.0; tol = 0.2;
module mw62_brass_sponge_insert() {
    difference() {
        cube([lx, ly, h]);
        translate([8.0, 7.0, 6.0]) cube([30.0, 20.0, 16.0]);
        for (ry = [8.2, 14.7, 21.2]) {
            translate([44.0, ry, 9.0]) cube([24.0, 4.6, 13.0]);
        }
    }
}
mw62_brass_sponge_insert();
