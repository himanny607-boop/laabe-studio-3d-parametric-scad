// MW81 Part 2: Under-Stand Cable Strain-Relief & Ballast Base Tray
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
base_w = 118.0; base_d = 72.0; base_h = 22.0;

module cable_ballast_tray() {
    difference() {
        cube([base_w, base_d, base_h]);
        translate([8.0, 8.0, 7.0]) cube([102.0, 36.0, base_h]);
        translate([26.0, 44.0, 8.0]) cube([14.0, 30.0, base_h]);
        translate([78.0, 44.0, 8.0]) cube([14.0, 30.0, base_h]);
    }
}
cable_ballast_tray();
