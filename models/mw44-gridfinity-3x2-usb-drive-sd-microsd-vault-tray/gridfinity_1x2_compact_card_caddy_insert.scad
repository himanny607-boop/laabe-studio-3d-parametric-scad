// MW44 Part 3: Gridfinity 1x2 Compact SD/MicroSD Card Caddy Insert
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 42.0; ly = 84.0; h = 20.0;
module mw44_compact_caddy() {
    difference() {
        cube([lx, ly, h]);
        for (r=[0:3]) translate([8, 8+r*9.5, 7.5]) cube([26, 3.5, 14]);
        for (r=[0:2]) {
            translate([6.5, 48+r*7.2, 11]) cube([12.5, 2.6, 10]);
            translate([23.0, 48+r*7.2, 11]) cube([12.5, 2.6, 10]);
        }
    }
}
mw44_compact_caddy();
