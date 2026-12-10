// MW56 Part 2: Gridfinity 2x1 ND Filter (4x) & MicroSD (4x) Caddy
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 26.0;
module mw56_nd_filter_caddy() {
    difference() {
        cube([lx, ly, h]);
        for (k = [0:3]) {
            translate([7.0 + k * 17.5, 16.0, 8.0]) cube([13.5, 19.0, 20.0]);
            translate([9.0 + k * 17.5, 6.0, 15.0]) cube([12.0, 5.5, 13.0]);
        }
    }
}
mw56_nd_filter_caddy();
