// MW53 Part 3: Gridfinity 1x2 MicroSD & Ethernet Keystone Caddy
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 42.0; ly = 84.0; h = 26.0;
module mw53_microsd_keystone_caddy() {
    difference() {
        cube([lx, ly, h]);
        for (sy = [10.0, 19.0, 28.0, 37.0]) translate([8.0, sy, 11.0]) cube([26.0, 4.2, 18.0]);
        translate([8.0, 48.0, 8.0]) cube([26.0, 20.0, 20.0]);
        translate([8.0, 72.0, 15.0]) cube([26.0, 7.0, 13.0]);
    }
}
mw53_microsd_keystone_caddy();
