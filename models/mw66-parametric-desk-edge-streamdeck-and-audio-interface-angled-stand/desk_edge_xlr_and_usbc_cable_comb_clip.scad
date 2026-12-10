// MW66 Part 3: Desk-Edge XLR & USB-C Cable Comb Clip
// Laabe Studio (QuanTong Master Inc)
comb_w = 96.0; comb_d = 38.0; comb_h = 28.0;

module cable_comb() {
    difference() {
        cube([comb_w, comb_d, comb_h]);
        for (x = [8, 24]) translate([x, 6, comb_h - 15]) cube([10, 26, 17]); // XLR
        for (x = [42, 56, 70, 83]) translate([x, 6, comb_h - 13]) cube([7, 26, 15]); // USB-C
    }
}
cable_comb();
