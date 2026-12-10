// MW80 Part 3: Front Stylus, YubiKey & USB-C Adapter Drawer Insert
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
ins_w = 156.0; ins_d = 42.0; ins_h = 18.0;

module front_drawer_insert() {
    difference() {
        cube([ins_w, ins_d, ins_h]);
        translate([6.0, 6.0, 6.0]) cube([92.0, 30.0, ins_h]);
        translate([104.0, 6.0, 5.0]) cube([22.0, 30.0, ins_h]);
        translate([132.0, 6.0, 5.0]) cube([18.0, 30.0, ins_h]);
    }
}
front_drawer_insert();
