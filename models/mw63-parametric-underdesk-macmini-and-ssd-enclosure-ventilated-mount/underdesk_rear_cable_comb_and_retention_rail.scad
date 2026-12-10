// MW63 Part 3: Under-Desk Rear 6-Slot Cable Comb & Retention Rail
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 136.0; ly = 38.0; h = 22.0; tol = 0.2;
module mw63_rear_cable_comb() {
    difference() {
        cube([lx, ly, h]);
        for (k = [0:5]) {
            translate([10.8 + k * 20.8, 6.0, 7.0]) cube([10.4, 28.0, 17.0]);
        }
    }
}
mw63_rear_cable_comb();
