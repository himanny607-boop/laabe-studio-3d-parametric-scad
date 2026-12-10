// MW80 Part 2: Modular NVMe, SD & Cable-Comb Bridge Riser Tray
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
tray_w = 156.0; tray_d = 54.0; tray_h = 24.0;

module bridge_riser_tray() {
    difference() {
        cube([tray_w, tray_d, tray_h]);
        for (k = [0:4]) {
            translate([10.0 + k*28.0, 8.0, 8.0]) cube([20.0, 38.0, tray_h]);
        }
        for (k = [0:5]) {
            translate([12.0 + k*24.0, 44.0, 10.0]) cube([10.0, 12.0, tray_h]);
        }
    }
}
bridge_riser_tray();
