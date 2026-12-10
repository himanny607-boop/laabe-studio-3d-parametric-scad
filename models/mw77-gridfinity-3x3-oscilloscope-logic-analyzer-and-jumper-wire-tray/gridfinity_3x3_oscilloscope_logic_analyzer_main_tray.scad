// MW77 Part 1: Gridfinity 3x3 Oscilloscope & Logic Analyzer Main Tray
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
tray_w = 126.0; tray_d = 126.0; tray_h = 36.0;

module oscilloscope_main_tray() {
    difference() {
        cube([tray_w, tray_d, tray_h]);
        translate([6.5, 6.5, 13.0]) cube([51.0, 55.0, tray_h]);
        translate([6.5, 68.5, 11.0]) cube([51.0, 50.0, tray_h]);
        translate([64.5, 7.5, 14.0]) cube([24.0, 111.0, tray_h]);
        translate([94.5, 7.5, 14.0]) cube([24.0, 111.0, tray_h]);
    }
}
oscilloscope_main_tray();
