// MW50 Part 1 (50th Edition Milestone): Gridfinity 4x3 Master Tool Dock Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 168.0; ly = 126.0; h = 32.0;
module mw50_master_base() {
    difference() {
        cube([lx, ly, h]);
        for (r = [0:1], c = [0:4]) {
            translate([22.0 + c*15.0, 26.0 + r*18.0, 10.0]) cylinder(r=4.3, h=24, $fn=32);
        }
        for (cx = [116.0, 144.0]) {
            translate([cx, 35.0, 7.0]) cylinder(r=10.2, h=26, $fn=48);
        }
        translate([10.0, 62.0, 9.0]) cube([48.0, 54.0, 25.0]);
        translate([64.0, 62.0, 11.0]) cube([48.0, 54.0, 23.0]);
        translate([118.0, 62.0, 9.0]) cube([40.0, 54.0, 25.0]);
    }
}
mw50_master_base();
