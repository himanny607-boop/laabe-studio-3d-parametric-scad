// MW73 Part 1: Gridfinity 2x2 YubiKey & USB-A/C Dongle Security Vault Chassis
// Laabe Studio (QuanTong Master Inc)
vault_w = 84.0; vault_d = 84.0; vault_h = 30.0;

module yubikey_vault_chassis() {
    difference() {
        cube([vault_w, vault_d, vault_h]);
        for (i = [0:3]) {
            translate([8 + i*18, 8, 9]) cube([13, 28, 23]);   // YubiKey 5C / 5 NFC slots
        }
        for (c = [0:2]) for (r = [0:1]) {
            translate([9 + c*23, 44 + r*17.5, 11.5]) cube([17.5, 13, 20]); // USB-A/C dongles
        }
    }
}
yubikey_vault_chassis();
