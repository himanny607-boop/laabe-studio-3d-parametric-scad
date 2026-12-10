// MW45 Part 3: Rear Stop Block & 3-Channel USB-C Cable Comb Bridge
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 120.0; ly = 38.0; h = 32.0;
module mw45_rear_comb() {
    difference() {
        cube([lx, ly, h]);
        translate([0, 0, 12]) cube([lx, 14, h]);
        for (cx=[32, 60, 88]) translate([cx-4.5, 16, 14]) cube([9, 24, h]);
    }
}
mw45_rear_comb();
