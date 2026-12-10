// MW69 Part 3: Rear Counterweight Clamp & 5-Slot USB-C/XLR Mic Cable Comb
// Laabe Studio (QuanTong Master Inc)
comb_w = 110.0; comb_d = 44.0; comb_h = 26.0;

module cable_comb() {
    difference() {
        cube([comb_w, comb_d, comb_h]);
        for (k = [0:4])
            translate([10 + k*19, 10, 8]) cube([10, 24, 20]); // 5x XLR/USB-C channels
    }
}
cable_comb();
