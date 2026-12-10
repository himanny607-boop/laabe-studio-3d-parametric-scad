// MW65 Part 2: Precision Feeler Blade & Radius Gauge Rack Insert (2x1 Gridfinity)
// Laabe Studio (QuanTong Master Inc)
tray_w = 84.0; tray_d = 42.0; tray_h = 26.0;
slot_w = 14.0; slot_d = 28.0; slot_h = 14.0;

module feeler_blade_rack() {
    difference() {
        cube([tray_w, tray_d, tray_h]);
        for (i = [0:3]) {
            translate([8 + i * 18, 7, tray_h - slot_h])
                cube([slot_w, slot_d, slot_h + 2]);
        }
    }
}
feeler_blade_rack();
