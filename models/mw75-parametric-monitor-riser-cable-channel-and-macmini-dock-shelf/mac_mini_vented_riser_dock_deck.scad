// MW75 Part 1: Mac Mini Vented Monitor Riser Dock Deck
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
deck_w = 210.0; deck_d = 140.0; deck_h = 34.0;

module mac_mini_riser_deck() {
    difference() {
        cube([deck_w, deck_d, deck_h]);
        translate([16, 14, deck_h - 6]) cube([178, 112, 7]);
        for (k = [0:6]) {
            translate([26 + k*24, 22, deck_h - 20]) cube([12, 96, 21]);
        }
        translate([76, 124, deck_h - 18]) cube([58, 15, 19]);
    }
}
mac_mini_riser_deck();
