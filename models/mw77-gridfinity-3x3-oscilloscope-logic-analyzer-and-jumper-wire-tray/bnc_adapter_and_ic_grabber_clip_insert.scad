// MW77 Part 3: BNC Adapter & SMD IC Grabber Clip Insert
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
ins_w = 114.0; ins_d = 56.0; ins_h = 18.0;

module bnc_grabber_insert() {
    difference() {
        cube([ins_w, ins_d, ins_h]);
        for (c = [0:1], r = [0:1]) {
            translate([7.0 + c*24.0, 7.0 + r*22.0, 6.0]) cube([19.5, 17.5, ins_h]);
        }
        for (s = [0:2]) {
            translate([58.0 + s*17.0, 7.0, 6.5]) cube([13.0, 42.0, ins_h]);
        }
    }
}
bnc_grabber_insert();
