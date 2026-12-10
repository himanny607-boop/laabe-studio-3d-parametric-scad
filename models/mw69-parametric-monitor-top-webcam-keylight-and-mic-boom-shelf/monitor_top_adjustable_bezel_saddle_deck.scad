// MW69 Part 1: Universal Monitor-Top Adjustable Bezel Saddle Deck
// Laabe Studio (QuanTong Master Inc)
deck_w = 220.0; deck_d = 96.0; deck_h = 34.0;

module monitor_saddle_deck() {
    difference() {
        cube([deck_w, deck_d, deck_h]);
        translate([82, 18, 14]) cube([56, 56, 22]); // Center webcam mount pocket
        translate([12, 18, 18]) cube([62, 60, 18]); // Left accessory bay
        translate([146, 18, 18]) cube([62, 60, 18]); // Right accessory bay
    }
}
monitor_saddle_deck();
