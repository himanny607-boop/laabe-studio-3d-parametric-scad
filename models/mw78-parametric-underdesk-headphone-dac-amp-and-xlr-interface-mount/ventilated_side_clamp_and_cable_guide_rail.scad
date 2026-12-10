// MW78 Part 2: Ventilated Side Clamp & Rear XLR/TRS Cable Guide Rail
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
rail_w = 136.0; rail_d = 42.0; rail_h = 28.0;

module xlr_cable_guide_rail() {
    difference() {
        cube([rail_w, rail_d, rail_h]);
        for (k = [0:2]) {
            translate([14.0 + k*38.0, 8.0, 9.5]) cube([26.0, 26.0, rail_h]);
        }
    }
}
xlr_cable_guide_rail();
