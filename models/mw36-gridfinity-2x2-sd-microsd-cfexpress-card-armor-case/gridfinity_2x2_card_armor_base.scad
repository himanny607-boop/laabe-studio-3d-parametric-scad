// MW36: Gridfinity 2x2 SD / MicroSD / CFexpress Card Armor Case
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
box_w = 83.5; box_d = 83.5; box_h = 34.0;
module mw36_card_armor_base() {
    difference() {
        cube([box_w, box_d, box_h]);
        // 4x CFexpress Type B slots
        for (i=[0:1], j=[0:1])
            translate([8.0 + i*36.0, 50.0 + j*12.5, 9.0]) cube([31.0, 4.8, 26.0]);
        // 6x Full-size SD card slots
        for (i=[0:1], j=[0:2])
            translate([10.0 + i*35.0, 26.0 + j*7.2, 12.0]) cube([25.4, 3.0, 23.0]);
        // 8x MicroSD card slots
        for (i=[0:3], j=[0:1])
            translate([10.0 + i*16.5, 10.0 + j*6.5, 18.0]) cube([12.0, 2.4, 17.0]);
    }
}
mw36_card_armor_base();
