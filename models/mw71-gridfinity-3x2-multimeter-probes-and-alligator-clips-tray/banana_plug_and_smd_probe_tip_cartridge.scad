// MW71 Part 2: 4mm Banana Plug & Fine SMD Probe Tip Cartridge
// Laabe Studio (QuanTong Master Inc)
cart_w = 76.0; cart_d = 54.0; cart_h = 20.0;

module banana_tip_cartridge() {
    difference() {
        cube([cart_w, cart_d, cart_h]);
        for (c = [0:3]) for (r = [0:1]) {
            translate([12 + c*17, 14 + r*24, 7]) cylinder(h=15, r=6.0, $fn=32);
        }
    }
}
banana_tip_cartridge();
