// MW29: Parametric Headphone Stand with Hidden Valet Tray & Cable Hook
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
base_w = 156.0; base_d = 126.0; base_h = 24.0;
socket_w = 28.0; socket_d = 18.0;

module headphone_tray_base() {
    difference() {
        union() {
            cube([base_w, base_d, base_h]);
            translate([54.0, 84.0, 0]) cube([48.0, 34.0, 34.0]);
        }
        // Sunken hidden valet tray
        translate([16.0, 14.0, 8.5]) cube([124.0, 60.0, 20.0]);
        // Mast mounting socket
        translate([64.0, 92.0, 12.0]) cube([socket_w, socket_d, 25.0]);
    }
}
headphone_tray_base();
