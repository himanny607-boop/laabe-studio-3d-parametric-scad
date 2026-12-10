// MW51 Part 3: Rear USB-C 4-Slot Cable Comb & SD Caddy
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 120.0; ly = 36.0; h = 22.0;
module mw51_cable_comb() {
    difference() {
        cube([lx, ly, h]);
        for (c = [0:3]) {
            translate([14.2 + c*22.0, 6.0, 8.0]) cube([7.6, 32.0, 16.0]);
        }
        translate([98.0, 6.0, 7.0]) cube([5.0, 24.0, 17.0]);
        translate([108.0, 9.0, 9.0]) cube([4.0, 18.0, 15.0]);
    }
}
mw51_cable_comb();
