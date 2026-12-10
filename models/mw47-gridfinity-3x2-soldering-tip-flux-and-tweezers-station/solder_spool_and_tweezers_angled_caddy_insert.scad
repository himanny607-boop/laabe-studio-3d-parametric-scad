// MW47 Part 3: Twin ESD Tweezers & Solder Wire Angled Caddy Insert
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 24.0;
module mw47_tweezers_caddy() {
    difference() {
        cube([lx, ly, h]);
        translate([8.0, 7.0, 10.0]) cube([68.0, 10.5, 16.0]);
        translate([8.0, 24.5, 10.0]) cube([68.0, 10.5, 16.0]);
        translate([36.0, 4.0, 14.0]) cube([12.0, 34.0, 12.0]);
    }
}
mw47_tweezers_caddy();
