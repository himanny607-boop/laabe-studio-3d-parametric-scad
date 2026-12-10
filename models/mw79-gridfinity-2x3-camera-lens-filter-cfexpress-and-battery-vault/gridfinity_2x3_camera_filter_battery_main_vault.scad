// MW79 Part 1: Gridfinity 2x3 Camera Lens Filter & Battery Main Vault
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
vault_w = 84.0; vault_d = 126.0; vault_h = 38.0;

module camera_filter_battery_vault() {
    difference() {
        cube([vault_w, vault_d, vault_h]);
        for (k = [0:3]) {
            translate([6.5, 7.5 + k*14.0, 10.5]) cube([71.0, 9.5, vault_h]);
        }
        translate([7.0, 69.0, 11.0]) cube([31.5, 49.5, vault_h]);
        translate([45.5, 69.0, 11.0]) cube([31.5, 49.5, vault_h]);
    }
}
camera_filter_battery_vault();
