// MW72 Part 1: Under-Desk Dual Laptop Vertical Cooling Cradle Base
// Laabe Studio (QuanTong Master Inc)
cradle_w = 180.0; cradle_d = 110.0; cradle_h = 42.0;
slot_a_w = 24.0; slot_b_w = 24.0;

module dual_laptop_cooling_cradle() {
    difference() {
        cube([cradle_w, cradle_d, cradle_h]);
        translate([8, 14, 11]) cube([164, slot_a_w, 33]);  // Laptop Bay A
        translate([8, 72, 11]) cube([164, slot_b_w, 33]);  // Laptop Bay B
        for (x = [14:12:166]) {
            translate([x, 43, 28]) cube([6, 24, 16]);      // Central thermal cooling channels
        }
    }
}
dual_laptop_cooling_cradle();
