// MW68 Part 1: Gridfinity 3x2 Soldering Tip, Flux & Brass Sponge Base
// Laabe Studio (QuanTong Master Inc)
tray_w = 126.0; tray_d = 84.0; tray_h = 32.0;

module soldering_base() {
    difference() {
        cube([tray_w, tray_d, tray_h]);
        for (k = [0:4])
            translate([8, 8 + k*14, 14]) cube([60, 9, 20]); // 5x T12/TS100 tip channels
        translate([74, 8, 10]) cube([44, 28, 24]); // Rosin flux syringe bay
        translate([96, 60, 8]) cylinder(h=26, r=18, $fn=64); // Brass sponge well
    }
}
soldering_base();
