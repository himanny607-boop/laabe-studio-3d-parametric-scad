// MW66 Part 2: USB Audio Interface (Scarlett 2i2) Under-Deck Cradle
// Laabe Studio (QuanTong Master Inc)
cradle_w = 150.0; cradle_d = 106.0; cradle_h = 46.0;

module audio_interface_cradle() {
    difference() {
        cube([cradle_w, cradle_d, cradle_h]);
        translate([10, 6, cradle_h - 30]) cube([130, 90, 32]); // Interface bay
        translate([18, -1, cradle_h - 18]) cube([114, 15, 20]); // Knob access
    }
}
audio_interface_cradle();
