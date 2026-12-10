// MW18 Parametric Desk Headphone + Controller Clamp Stand (Zero-Support)
// Author: Laabe Studio (QuanTong Master Inc)
// Print flat on side (Y-axis vertical) for 100% support-free strength.

desk_max_thickness = 42.0; // [15:1:55] Max desk thickness in mm
stand_width        = 56.0; // [42:2:72] Width of cradle arms in mm
wall_thickness     = 11.0; // [8:1:15]  Structural spine thickness in mm
headphone_reach    = 74.0; // [55:2:95] Headphone saddle arm length in mm
controller_reach   = 62.0; // [48:2:80] Lower controller cradle reach in mm
clamp_depth        = 48.0; // [35:2:65] Clamp bite depth under desk in mm

module desk_headphone_controller_profile() {
    polygon(points=[
        [0, 56], [clamp_depth, 56], [clamp_depth + 8, 48], [clamp_depth + 8, 22],
        [clamp_depth + 20, 6], [clamp_depth + 56, 4], [clamp_depth + 76, 18],
        [clamp_depth + 80, 34], [clamp_depth + 71, 38], [clamp_depth + 64, 24],
        [clamp_depth + 50, 15], [clamp_depth + 28, 17], [clamp_depth + 20, 28],
        [clamp_depth + 20, 96], [clamp_depth + 32, 108], [clamp_depth + 70, 108],
        [clamp_depth + 84, 114], [clamp_depth + 92, 128], [clamp_depth + 84, 134],
        [clamp_depth + 74, 122], [clamp_depth + 46, 121], [clamp_depth + 18, 122],
        [0, 122], [0, 111], [clamp_depth - 2, 111], [clamp_depth + 3, 106],
        [clamp_depth + 3, 72], [clamp_depth - 2, 67], [0, 67]
    ]);
}

linear_extrude(height = stand_width, convexity = 4)
    desk_headphone_controller_profile();
