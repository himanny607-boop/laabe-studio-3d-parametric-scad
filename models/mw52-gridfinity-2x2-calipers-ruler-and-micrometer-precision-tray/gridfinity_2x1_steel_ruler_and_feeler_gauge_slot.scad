// MW52 Part 2: Gridfinity 2x1 Steel Ruler & Feeler Gauge Slot
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 30.0;
module mw52_ruler_slot() {
    difference() {
        cube([lx, ly, h]);
        for (sy = [9.0, 19.0, 29.0]) {
            translate([8.0, sy, 7.0]) cube([68.0, 4.2, 25.0]);
        }
    }
}
mw52_ruler_slot();
