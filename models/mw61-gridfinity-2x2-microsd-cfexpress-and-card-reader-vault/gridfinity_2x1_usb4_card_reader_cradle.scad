// MW61 Part 2: Gridfinity 2x1 USB4/Thunderbolt Card Reader Cradle
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 28.0;
module mw61_reader_cradle() {
    difference() {
        cube([lx, ly, h]);
        translate([7.0, 7.0, 8.0]) cube([61.0, 28.0, 22.0]);
        translate([66.0, 14.0, 13.0]) cube([20.0, 14.0, 17.0]);
    }
}
mw61_reader_cradle();
