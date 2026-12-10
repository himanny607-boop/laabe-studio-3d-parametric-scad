// MW45 Part 1: Under-Desk Dual-Slot Laptop & Tablet Dock Bracket (Left)
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 148.0; ly = 52.0; h = 44.0;
module mw45_left_bracket() {
    difference() {
        cube([lx, ly, h]);
        translate([0, 0, 14]) cube([28, ly, h]);
        translate([118, 0, 14]) cube([30, ly, h]);
        translate([42, 6, 10]) cube([24, 40, h]);
        translate([84, 6, 12]) cube([15, 40, h]);
    }
}
mw45_left_bracket();
