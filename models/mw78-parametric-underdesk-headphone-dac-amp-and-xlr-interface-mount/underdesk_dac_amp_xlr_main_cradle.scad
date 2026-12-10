// MW78 Part 1: Parametric Under-Desk Headphone DAC/Amp & XLR Main Cradle
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
cradle_w = 188.0; cradle_d = 136.0; cradle_h = 52.0;

module underdesk_dac_cradle() {
    difference() {
        cube([cradle_w, cradle_d, cradle_h]);
        translate([0, 0, 14.0]) cube([18.0, cradle_d, cradle_h]);
        translate([170.0, 0, 14.0]) cube([18.0, cradle_d, cradle_h]);
        translate([25.0, 0, 15.0]) cube([138.0, 128.0, cradle_h]);
        translate([58.0, 126.0, 20.0]) cube([72.0, 12.0, cradle_h]);
    }
}
underdesk_dac_cradle();
