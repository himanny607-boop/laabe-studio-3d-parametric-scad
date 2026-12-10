// MW77 Part 2: Dupont Jumper Wire Comb & Probe Divider
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
comb_w = 114.0; comb_d = 54.0; comb_h = 22.0;

module jumper_comb_divider() {
    difference() {
        cube([comb_w, comb_d, comb_h]);
        for (k = [0:7]) {
            translate([7.0 + k*12.6, 5.0, 7.5]) cube([7.2, 29.0, comb_h]);
        }
        translate([6.0, 38.0, 10.0]) cube([102.0, 10.0, comb_h]);
    }
}
jumper_comb_divider();
