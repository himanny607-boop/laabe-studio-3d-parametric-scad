// MW88 Part 2: Nib Tuning 10x Loupe & Brass Shim Insert Deck
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
deck_w = 76.0; deck_d = 56.0; deck_h = 16.0;

module nib_tuning_insert_deck() {
    difference() {
        cube([deck_w, deck_d, deck_h]);
        translate([21.0, 28.0, 6.0]) cylinder(h=deck_h, r=13.5, $fn=40);
        translate([40.0, 28.0, 7.0]) cube([30.0, 22.0, deck_h]);
        translate([40.0, 6.0, 7.5]) cube([30.0, 17.0, deck_h]);
    }
}
nib_tuning_insert_deck();
