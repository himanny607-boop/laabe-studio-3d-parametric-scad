// MW66 Part 1: Parametric 30-Degree Stream Deck MK.2 Angled Desk Wedge
// Laabe Studio (QuanTong Master Inc)
deck_w = 134.0; deck_d = 98.0;
front_h = 16.0; rear_h = 54.0;

module streamdeck_wedge() {
    difference() {
        hull() {
            cube([deck_w, 1, front_h]);
            translate([0, deck_d - 1, 0]) cube([deck_w, 1, rear_h]);
        }
        translate([9, 10, front_h + 12]) rotate([21.2, 0, 0]) cube([116, 76, 12]);
        translate([56, deck_d - 14, 24]) cube([22, 16, 20]); // USB-C channel
    }
}
streamdeck_wedge();
