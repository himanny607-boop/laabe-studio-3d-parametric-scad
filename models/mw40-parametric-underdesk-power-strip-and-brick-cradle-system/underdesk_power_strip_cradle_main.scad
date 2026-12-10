// MW40 Part 1: Parametric Under-Desk Power Strip Cradle (40-Set Milestone Flagship)
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
total_w = 220.0; total_d = 84.0; total_h = 46.0;
flange_w = 22.0; inner_w = 164.0; inner_d = 66.0;

module mw40_power_strip_cradle() {
    difference() {
        union() {
            translate([flange_w, 0, 0]) cube([total_w - 2*flange_w, total_d, total_h]);
            translate([0, 0, 28.0]) cube([flange_w, total_d, 10.0]);
            translate([total_w - flange_w, 0, 28.0]) cube([flange_w, total_d, 10.0]);
        }
        // Main surge-strip cradle bay
        translate([28.0, 9.0, 8.0]) cube([inner_w, inner_d, 40.0]);
        // Dual end cord relief notches
        translate([20.0, 30.0, 24.0]) cube([12.0, 24.0, 24.0]);
        translate([188.0, 30.0, 24.0]) cube([12.0, 24.0, 24.0]);
    }
}
mw40_power_strip_cradle();
