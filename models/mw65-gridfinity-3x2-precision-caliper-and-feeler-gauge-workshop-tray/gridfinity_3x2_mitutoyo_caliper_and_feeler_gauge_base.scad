// MW65 Part 1: Gridfinity 3x2 Mitutoyo/Digital Caliper & Feeler Gauge Base
// Laabe Studio (QuanTong Master Inc) -- Parametric OpenSCAD Source
grid_pitch = 42.0;
units_x = 3; units_y = 2;
tray_w = units_x * grid_pitch; // 126.0 mm
tray_d = units_y * grid_pitch; // 84.0 mm
tray_h = 32.0;
wall = 5.0;

module caliper_tray_base() {
    difference() {
        cube([tray_w, tray_d, tray_h]);
        translate([10, 12, tray_h - 18]) cube([106, 28, 20]); // Main beam channel
        translate([10, 10, tray_h - 19]) cube([34, 46, 21]);  // Jaw pocket
        translate([52, 48, tray_h - 16]) cube([64, 26, 18]);  // Feeler gauge bay
        translate([82, 26, tray_h - 23]) cylinder(h=25, r=11, $fn=48); // Finger lift
    }
}
caliper_tray_base();
