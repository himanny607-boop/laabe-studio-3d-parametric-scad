// MW54 Part 1: Under-Desk Dual Power Brick Ventilated Cage
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 168.0; ly = 96.0; h = 52.0;
module mw54_dual_powerbrick_cage() {
    difference() {
        cube([lx, ly, h]);
        translate([-1.0, -1.0, 14.0]) cube([19.0, 98.0, 40.0]);
        translate([150.0, -1.0, 14.0]) cube([19.0, 98.0, 40.0]);
        translate([24.0, 10.0, 10.0]) cube([57.0, 76.0, 44.0]);
        translate([87.0, 10.0, 10.0]) cube([57.0, 76.0, 44.0]);
        for (cx = [38.0, 100.0]) {
            translate([cx, -1.0, 22.0]) cube([30.0, 12.0, 32.0]);
            translate([cx, 85.0, 22.0]) cube([30.0, 12.0, 32.0]);
        }
        for (mx = [9.0, 159.0]) for (my = [22.0, 74.0])
            translate([mx, my, 5.0]) cylinder(r=3.6, h=12.0, $fn=28);
    }
}
mw54_dual_powerbrick_cage();
