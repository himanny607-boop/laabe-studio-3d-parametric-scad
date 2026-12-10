// MW73 Part 3: MicroSD & Hardware Recovery Seed Capsule Insert
// Laabe Studio (QuanTong Master Inc)
ins_w = 72.0; ins_d = 36.0; ins_h = 18.0;

module microsd_recovery_insert() {
    difference() {
        cube([ins_w, ins_d, ins_h]);
        for (i = [0:3]) {
            translate([7 + i*8.5, 7, 6.5]) cube([4.8, 22, 13]); // MicroSD slots
        }
        translate([44, 7, 6.0]) cube([22, 22, 14]);             // Seed capsule well
    }
}
microsd_recovery_insert();
