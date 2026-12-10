// MW67 Part 1: Gridfinity 2x2 Raspberry Pi Zero 2 W & Breadboard Workbench Base
// Laabe Studio (QuanTong Master Inc)
tray_w = 84.0; tray_d = 84.0; tray_h = 30.0;

module rpi_zero_base() {
    difference() {
        cube([tray_w, tray_d, tray_h]);
        translate([9, 10, tray_h - 18]) cube([66, 32, 20]); // RPi Zero 2 W PCB bay
        translate([18, -1, tray_h - 13]) cube([48, 13, 15]); // HDMI + USB port access
        translate([10, 48, tray_h - 16]) cube([64, 28, 18]); // Sensor / breadboard bay
    }
}
rpi_zero_base();
