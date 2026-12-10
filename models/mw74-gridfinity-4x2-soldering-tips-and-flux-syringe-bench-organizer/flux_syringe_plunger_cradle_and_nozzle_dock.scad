// MW74 Part 3: Flux Syringe Plunger Cradle & Dispensing Nozzle Dock
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
dock_w = 116.0; dock_d = 36.0; dock_h = 18.0;

module flux_cradle_dock() {
    difference() {
        cube([dock_w, dock_d, dock_h]);
        translate([8, 18, dock_h - 1.5]) rotate([0, 90, 0]) cylinder(r=11.0, h=74, $fn=36);
        for (i = [0:3]) {
            translate([92 + (i % 2)*14, 11 + floor(i / 2)*14, dock_h - 12.5])
                cylinder(r=4.2, h=13.5, $fn=28);
        }
    }
}
flux_cradle_dock();
