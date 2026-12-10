// MW74 Part 2: Removable 12-Slot T12 / TS101 / Pinecil Tip Insert Rack
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
rack_w = 96.0; rack_d = 52.0; rack_h = 22.0;

module tip_insert_rack() {
    difference() {
        cube([rack_w, rack_d, rack_h]);
        for (row = [0:1], col = [0:5]) {
            translate([13 + col*14, 15 + row*22, rack_h - 15.5])
                cylinder(r=4.8, h=16.5, $fn=32);
        }
    }
}
tip_insert_rack();
