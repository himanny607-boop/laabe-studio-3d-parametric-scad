// MW38: Parametric Modular Desk Drawer Organizer Tray
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
tray_w = 180.0; tray_d = 120.0; tray_h = 40.0; wall = 4.0;

module mw38_drawer_tray() {
    difference() {
        cube([tray_w, tray_d, tray_h]);
        // Rear full-width tool compartment
        translate([6.0, 68.0, 6.0]) cube([168.0, 46.0, 35.0]);
        // 3x modular middle compartments
        translate([6.0, 26.0, 7.0]) cube([52.0, 36.0, 34.0]);
        translate([62.0, 26.0, 7.0]) cube([56.0, 36.0, 34.0]);
        translate([122.0, 26.0, 7.0]) cube([52.0, 36.0, 34.0]);
        // Front quick-grab USB / adapter tray
        translate([6.0, 6.0, 11.0]) cube([168.0, 15.0, 30.0]);
    }
}
mw38_drawer_tray();
