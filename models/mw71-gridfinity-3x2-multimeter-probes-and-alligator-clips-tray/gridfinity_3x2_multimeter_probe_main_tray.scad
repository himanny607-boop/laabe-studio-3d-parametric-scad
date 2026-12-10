// MW71 Part 1: Gridfinity 3x2 Multimeter Probes & Alligator Clips Main Tray
// Laabe Studio (QuanTong Master Inc)
tray_w = 126.0; tray_d = 84.0; tray_h = 28.0;

module multimeter_probe_tray() {
    difference() {
        cube([tray_w, tray_d, tray_h]);
        translate([7, 7, 10.5]) cube([112, 19, 19]);   // Probe channel A (Red)
        translate([7, 31, 10.5]) cube([112, 19, 19]);  // Probe channel B (Black)
        translate([7, 56, 12.0]) cube([34, 21, 18]);   // Alligator clip bay 1
        translate([46, 56, 12.0]) cube([34, 21, 18]);  // Alligator clip bay 2
        translate([85, 56, 12.0]) cube([34, 21, 18]);  // Alligator clip bay 3
    }
}
multimeter_probe_tray();
