// MW67 Part 2: Vented 40-Pin GPIO Breakout & 0.96in OLED Snap Lid
// Laabe Studio (QuanTong Master Inc)
lid_w = 78.0; lid_d = 78.0; lid_h = 18.0;

module gpio_oled_lid() {
    difference() {
        cube([lid_w, lid_d, lid_h]);
        translate([13, 11, lid_h - 9]) cube([52, 10, 11]); // 40-pin GPIO slot
        translate([12, 32, lid_h - 8]) cube([30, 30, 10]); // 0.96in OLED window
        for (y = [34, 45, 56]) translate([48, y, lid_h - 7]) cube([20, 6, 9]); // Vents
    }
}
gpio_oled_lid();
