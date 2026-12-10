// MW70 Part 2 (70th Milestone Flagship): Modular SD / CFexpress / USB Vault Cartridge
// Laabe Studio (QuanTong Master Inc)
cart_w = 80.0; cart_d = 78.0; cart_h = 24.0;

module media_vault_cartridge() {
    difference() {
        cube([cart_w, cart_d, cart_h]);
        for (k = [0:3])
            translate([10, 9 + k*8.5, 7]) cube([34, 4.5, 19]); // 4x SD/CFexpress slots
        for (k = [0:2])
            translate([52, 10 + k*11, 9]) cube([18, 6, 17]);   // 3x microSD slots
        translate([10, 48, 8]) cube([28, 20, 18]);             // USB drive bay 1
        translate([44, 48, 8]) cube([26, 20, 18]);             // USB drive bay 2
    }
}
media_vault_cartridge();
