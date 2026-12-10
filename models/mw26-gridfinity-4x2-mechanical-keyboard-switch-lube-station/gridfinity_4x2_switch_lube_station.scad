// MW26: Gridfinity 4x2 Mechanical Keyboard Switch Lube Station
// Brand: Laabe Studio (QuanTong Master Inc)
// Units: millimeters (mm)

grid_x = 4;
grid_y = 2;
grid_pitch = 42.0;
base_w = grid_x * grid_pitch - 0.5;   // 167.5 mm
base_d = grid_y * grid_pitch - 0.5;   // 83.5 mm
base_h = 26.0;

tray_w = 104.0;
tray_d = 71.5;
tray_h = 14.0;
mx_socket = 14.2;     // Tuned for Cherry MX / Gateron / Kailh housings
socket_depth = 10.4;

module gridfinity_base() {
    difference() {
        cube([base_w, base_d, base_h]);
        translate([5.5, 5.5, 12.6]) cube([105.0, 72.5, base_h]);
        translate([116.5, 47.0, 9.6]) cube([27.0, 28.0, base_h]);
        translate([116.5, 9.0, 10.6]) cube([27.0, 29.0, base_h]);
        translate([148.5, 9.0, 13.0]) cube([13.0, 66.0, base_h]);
    }
}

module switch_lube_tray_20slot() {
    difference() {
        cube([tray_w, tray_d, tray_h]);
        for (c = [0:4])
            for (r = [0:3])
                translate([6.4 + c * 19.25, 4.6 + r * 16.05, tray_h - socket_depth])
                    cube([mx_socket, mx_socket, socket_depth + 1]);
    }
}

gridfinity_base();
translate([6.0, 6.0, 13.0]) switch_lube_tray_20slot();
