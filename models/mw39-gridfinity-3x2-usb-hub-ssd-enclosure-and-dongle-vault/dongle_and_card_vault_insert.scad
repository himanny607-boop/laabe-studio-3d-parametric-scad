// MW39 Part 2: Drop-In Dongle, SD & microSD Vault Insert
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
ins_w = 116.0; ins_d = 74.0; ins_h = 26.0;

module mw39_dongle_card_insert() {
    difference() {
        cube([ins_w, ins_d, ins_h]);
        // 4x USB-A / USB-C dongle pockets
        for (i = [0:3]) translate([5.0 + i*27.0, 39.0, 6.0]) cube([23.0, 30.0, 22.0]);
        // 4x SD card slots + 4x microSD slots
        for (i = [0:3]) translate([5.0 + i*12.5, 6.0, 9.0]) cube([9.0, 27.5, 19.0]);
        for (i = [0:3]) translate([59.0 + i*13.5, 6.0, 11.0]) cube([10.0, 27.5, 17.0]);
    }
}
mw39_dongle_card_insert();
