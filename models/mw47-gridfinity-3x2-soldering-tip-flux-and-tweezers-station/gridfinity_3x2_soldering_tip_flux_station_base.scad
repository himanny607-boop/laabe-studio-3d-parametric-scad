// MW47 Part 1: Gridfinity 3x2 Soldering Tip, Flux & Tweezers Station Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 126.0; ly = 84.0; h = 28.0;
module mw47_station_base() {
    difference() {
        cube([lx, ly, h]);
        for (r = [0:1], c = [0:5]) {
            translate([15.0 + c*11.2, 18.0 + r*18.0, 6.0]) cylinder(r=3.6, h=24, $fn=32);
        }
        for (cx = [92.0, 112.0]) {
            translate([cx, 26.0, 5.5]) cylinder(r=7.8, h=24, $fn=48);
        }
        translate([10.0, 50.0, 10.0]) cube([50.0, 24.0, 20.0]);
        translate([66.0, 50.0, 12.0]) cube([50.0, 24.0, 18.0]);
    }
}
mw47_station_base();
