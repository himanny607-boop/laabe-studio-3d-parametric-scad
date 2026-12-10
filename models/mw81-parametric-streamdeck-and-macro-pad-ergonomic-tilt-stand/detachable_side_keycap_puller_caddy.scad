// MW81 Part 3: Snap-Side Macro Keycap & Switch Puller Mini Caddy
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
caddy_w = 42.0; caddy_d = 96.0; caddy_h = 28.0;

module side_macro_caddy() {
    difference() {
        cube([caddy_w, caddy_d, caddy_h]);
        for (r = [0:2]) {
            translate([6.0, 8.0 + r*28.0, 10.0]) cube([30.0, 22.0, caddy_h]);
        }
    }
}
side_macro_caddy();
