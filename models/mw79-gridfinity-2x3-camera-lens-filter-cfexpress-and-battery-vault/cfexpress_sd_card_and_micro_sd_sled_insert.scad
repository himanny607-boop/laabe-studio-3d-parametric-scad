// MW79 Part 2: CFexpress Type B, UHS-II SD & microSD Sled Insert
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
sled_w = 74.0; sled_d = 56.0; sled_h = 22.0;

module media_card_sled() {
    difference() {
        cube([sled_w, sled_d, sled_h]);
        for (k = [0:1]) {
            translate([6.5, 8.0 + k*21.0, 7.0]) cube([31.5, 14.0, sled_h]);
        }
        for (k = [0:3]) {
            translate([43.0 + k*6.5, 7.0, 7.5]) cube([3.8, 24.0, sled_h]);
            translate([43.0 + k*6.5, 36.0, 11.0]) cube([3.8, 13.0, sled_h]);
        }
    }
}
media_card_sled();
