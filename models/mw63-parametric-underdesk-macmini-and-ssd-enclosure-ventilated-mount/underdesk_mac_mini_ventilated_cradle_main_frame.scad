// MW63 Part 1: Under-Desk Mac Mini Ventilated Cradle Main Frame
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 152.0; ly = 148.0; h = 56.0; flange = 14.0; tol = 0.25;
module mw63_mac_mini_cradle() {
    difference() {
        union() {
            cube([lx, ly, 12.0]);
            translate([flange, 0, 0]) cube([lx - 2*flange, ly, h]);
        }
        translate([22.0, 0.0, 15.0]) cube([108.0, 140.0, 43.0]);
        for (k = [0:4]) {
            translate([34.4 + k * 20.8, 10.0, 8.5]) cube([10.4, 124.0, 10.0]);
        }
        for (sy = [24.0, 74.0, 124.0]) {
            translate([7.0, sy, 6.0]) cylinder(h=8.0, r=4.2, $fn=32);
            translate([145.0, sy, 6.0]) cylinder(h=8.0, r=4.2, $fn=32);
        }
    }
}
mw63_mac_mini_cradle();
