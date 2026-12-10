// MW80 Part 1: 80th Milestone Gridfinity 4x3 Modular Studio Flagship Command Dock Base
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
dock_w = 168.0; dock_d = 126.0; dock_h = 40.0;
grid_pitch = 42.0;

module flagship_command_dock_base() {
    difference() {
        cube([dock_w, dock_d, dock_h]);
        translate([8.0, 56.0, 14.0]) cube([98.0, 62.0, dock_h]);
        translate([114.0, 90.0, 12.0]) cube([44.0, 26.0, dock_h]);
        translate([114.0, 58.0, 16.0]) cube([44.0, 24.0, dock_h]);
        translate([8.0, 10.0, 13.0]) cube([74.0, 36.0, dock_h]);
        translate([90.0, 10.0, 18.0]) cube([68.0, 36.0, dock_h]);
    }
}
flagship_command_dock_base();
