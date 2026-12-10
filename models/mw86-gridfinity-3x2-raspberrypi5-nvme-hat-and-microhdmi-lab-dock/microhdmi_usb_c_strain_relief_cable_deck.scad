// MW86 Part 3: Micro-HDMI & USB-C PD Strain Relief Cable Deck
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
deck_w = 96.0; deck_d = 44.0; deck_h = 16.0;

module microhdmi_strain_relief_deck() {
    difference() {
        cube([deck_w, deck_d, deck_h]);
        for (cx = [18.0, 38.0, 58.0, 78.0])
            translate([cx - 5.2, 5.0, 6.5]) cube([10.4, 34.0, deck_h]);
        translate([10.0, -1.0, 11.0]) cube([76.0, 9.0, deck_h]);
    }
}
microhdmi_strain_relief_deck();
