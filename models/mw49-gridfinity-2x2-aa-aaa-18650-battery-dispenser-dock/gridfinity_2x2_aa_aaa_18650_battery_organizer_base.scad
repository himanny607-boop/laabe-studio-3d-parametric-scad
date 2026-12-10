// MW49 Part 1: Gridfinity 2x2 Multi-Cell Battery Dock (4x18650 + 8xAA + 6xAAA)
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 84.0; h = 34.0;
module mw49_battery_dock() {
    difference() {
        cube([lx, ly, h]);
        for (i = [0:3]) translate([12.0 + i*20.0, 15.0, 5.0]) cylinder(r=8.6, h=31.0, $fn=48);
        for (r = [0:1], c = [0:3]) translate([13.5 + c*19.0, 39.0 + r*17.0, 6.0]) cylinder(r=6.8, h=30.0, $fn=36);
        for (c = [0:5]) translate([11.0 + c*12.4, 73.0, 8.0]) cylinder(r=5.0, h=28.0, $fn=32);
    }
}
mw49_battery_dock();
