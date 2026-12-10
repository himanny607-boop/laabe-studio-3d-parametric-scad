// MW88 Part 1: Gridfinity 2x2 Fountain Pen Ink Vial (6-Slot) Base Tray
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
bin_w = 84.0; bin_d = 84.0; bin_h = 34.0;

module ink_vial_6slot_base() {
    difference() {
        cube([bin_w, bin_d, bin_h]);
        for (vx = [20.0, 42.0, 64.0])
            for (vy = [44.0, 66.0])
                translate([vx, vy, 10.0]) cylinder(h=bin_h, r=8.6, $fn=36);
        // Recessed fountain pen & ink syringe cradle
        translate([8.0, 9.0, 14.0]) cube([68.0, 19.0, bin_h]);
    }
}
ink_vial_6slot_base();
