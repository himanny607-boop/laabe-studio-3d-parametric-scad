// MW82 Part 3: Stackable Watch-Case Service Cradle & Dust Cover Tray
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
lid_w = 84.0; lid_d = 84.0; lid_h = 18.0;

module watch_case_cradle_lid() {
    difference() {
        cube([lid_w, lid_d, lid_h]);
        translate([42.0, 42.0, 7.0]) cylinder(h=lid_h, r=26.0, $fn=64);
        translate([66.0, 36.0, 10.0]) cube([12.0, 12.0, lid_h]);
    }
}
watch_case_cradle_lid();
