// MW75 Part 3: Riser Load-Bearing Leg & Integrated USB Hub Cradle
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
leg_w = 132.0; leg_d = 44.0; leg_h = 54.0;

module riser_leg_hub_cradle() {
    difference() {
        cube([leg_w, leg_d, leg_h]);
        translate([10, 8, leg_h - 10]) cube([112, 28, 11]);
        translate([24, 12, leg_h - 34]) cube([84, 20, 35]);
    }
}
riser_leg_hub_cradle();
