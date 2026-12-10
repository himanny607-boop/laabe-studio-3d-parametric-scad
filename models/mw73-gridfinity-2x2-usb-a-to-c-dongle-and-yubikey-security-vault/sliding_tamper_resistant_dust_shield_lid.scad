// MW73 Part 2: Sliding Tamper-Resistant Dust Shield Lid
// Laabe Studio (QuanTong Master Inc)
lid_w = 84.0; lid_d = 84.0; lid_h = 14.0;

module vault_dust_lid() {
    difference() {
        cube([lid_w, lid_d, lid_h]);
        translate([14, 14, 9.5]) cube([56, 30, 6]); // Label recess
        for (y = [54:4:72]) {
            translate([14, y, 11.6]) cube([56, 2, 3]); // Grip ribs
        }
    }
}
vault_dust_lid();
