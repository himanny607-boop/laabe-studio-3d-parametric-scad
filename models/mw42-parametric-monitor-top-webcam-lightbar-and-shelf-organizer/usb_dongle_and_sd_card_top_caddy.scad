// MW42 Part 3: Snap-In USB Dongle & SD Card Monitor-Top Caddy
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
w = 116.0; d = 64.0; h = 22.0;
module mw42_usb_sd_caddy() {
    difference() {
        cube([w, d, h]);
        for (i=[0:3]) translate([10+i*25, 34, 8.5]) cube([16, 20, 15]);
        for (i=[0:3]) translate([10+i*25, 19, 10]) cube([19, 8, 14]);
        translate([10, 6, 14]) cube([96, 8, 10]);
    }
}
mw42_usb_sd_caddy();
