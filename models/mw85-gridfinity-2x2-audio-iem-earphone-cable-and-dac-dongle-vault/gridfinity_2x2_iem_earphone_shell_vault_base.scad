// MW85 Part 1: Gridfinity 2x2 Audio IEM Earphone Shell Vault Base
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
bin_w = 84.0; bin_d = 84.0; bin_h = 38.0;

module iem_vault_base() {
    difference() {
        cube([bin_w, bin_d, bin_h]);
        translate([25.0, 58.0, 16.0]) cylinder(h=bin_h, r=15.5, $fn=40);
        translate([59.0, 58.0, 16.0]) cylinder(h=bin_h, r=15.5, $fn=40);
        translate([9.0, 9.0, 14.0]) cube([66.0, 29.0, bin_h]);
        translate([42.0, 68.0, 23.0]) cylinder(h=bin_h, r=6.0, $fn=28);
    }
    translate([42.0, 23.5, 14.0]) cylinder(h=11.0, r=7.5, $fn=32);
}
iem_vault_base();
