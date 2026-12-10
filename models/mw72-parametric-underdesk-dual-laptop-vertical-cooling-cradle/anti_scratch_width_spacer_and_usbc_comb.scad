// MW72 Part 3: Anti-Scratch Width Spacer Wedge & 4-Channel USB-C Cable Comb
// Laabe Studio (QuanTong Master Inc)
spacer_w = 140.0; spacer_d = 36.0; spacer_h = 24.0;

module spacer_and_cable_comb() {
    difference() {
        cube([spacer_w, spacer_d, spacer_h]);
        for (cx = [24, 55, 86, 117]) {
            translate([cx - 5, 4, 14]) cube([10, 28, 12]);
        }
    }
}
spacer_and_cable_comb();
