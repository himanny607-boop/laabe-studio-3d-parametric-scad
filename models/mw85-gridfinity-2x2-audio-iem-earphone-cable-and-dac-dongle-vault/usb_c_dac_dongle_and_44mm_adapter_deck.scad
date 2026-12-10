// MW85 Part 2: USB-C DAC Dongle & 4.4mm Balanced Adapter Deck
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
dw = 74.0; dd = 52.0; dh = 18.0;

module dac_dongle_deck() {
    difference() {
        cube([dw, dd, dh]);
        translate([7.0, 29.0, 6.5]) cube([60.0, 16.0, dh]);
        translate([7.0, 8.0, 7.5]) cube([29.0, 15.0, dh]);
        translate([47.0, 15.5, 8.0]) cylinder(h=dh, r=6.2, $fn=28);
        translate([61.5, 15.5, 8.0]) cylinder(h=dh, r=6.2, $fn=28);
    }
}
dac_dongle_deck();
