// MW62 Part 2: Gridfinity 2x1 Flux Syringe & Dual Solder Wick Caddy
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 84.0; ly = 42.0; h = 32.0; tol = 0.2;
module mw62_flux_wick_caddy() {
    difference() {
        cube([lx, ly, h]);
        translate([22.0, 21.0, 8.0]) cylinder(h=26.0, r=11.5, $fn=48);
        translate([42.0, 8.0, 10.0]) cube([14.5, 26.0, 24.0]);
        translate([59.5, 8.0, 10.0]) cube([14.5, 26.0, 24.0]);
    }
}
mw62_flux_wick_caddy();
