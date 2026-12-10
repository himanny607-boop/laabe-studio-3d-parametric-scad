// MW67 Part 3: Dupont Jumper Wire & I2C Sensor Divider Tray
// Laabe Studio (QuanTong Master Inc)
w = 76.0; d = 40.0; h = 22.0;

module jumper_sensor_tray() {
    difference() {
        cube([w, d, h]);
        translate([7, 7, h - 13]) cube([62, 11, 15]); // Dupont jumpers
        for (x = [7, 29, 51]) translate([x, 22, h - 13]) cube([18, 12, 15]); // I2C sensors
    }
}
jumper_sensor_tray();
