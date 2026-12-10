// MW75 Part 2: Under-Riser Spine Cable Channel Trough & 6-Port Comb
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
ch_w = 196.0; ch_d = 48.0; ch_h = 26.0;

module spine_cable_trough() {
    difference() {
        cube([ch_w, ch_d, ch_h]);
        translate([8, 9, ch_h - 18]) cube([180, 30, 19]);
        for (k = [0:5]) {
            translate([18 + k*28, -1, ch_h - 14]) cube([10, 12, 15]);
        }
    }
}
spine_cable_trough();
