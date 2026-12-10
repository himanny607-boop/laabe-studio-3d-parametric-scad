// MW88 Part 3: Fountain Pen Tray Stackable Dust Lid with Pen Display Rest
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
lid_w = 84.0; lid_d = 84.0; lid_h = 14.0;

module stackable_dust_lid() {
    difference() {
        cube([lid_w, lid_d, lid_h]);
        translate([5.0, 5.0, 11.5]) cube([74.0, 74.0, lid_h]);
        translate([10.0, 35.0, 8.5]) cube([64.0, 14.0, lid_h]);
    }
}
stackable_dust_lid();
