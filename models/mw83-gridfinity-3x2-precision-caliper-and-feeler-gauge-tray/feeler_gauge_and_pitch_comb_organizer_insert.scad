// MW83 Part 2: Feeler Gauge & Thread Pitch Comb Organizer Insert
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
ins_w = 116.0; ins_d = 38.0; ins_h = 20.0;

module feeler_gauge_insert() {
    difference() {
        cube([ins_w, ins_d, ins_h]);
        translate([7.0, 7.0, 7.5]) cube([55.0, 24.0, ins_h]);
        translate([68.0, 7.0, 8.5]) cube([41.0, 24.0, ins_h]);
    }
}
feeler_gauge_insert();
