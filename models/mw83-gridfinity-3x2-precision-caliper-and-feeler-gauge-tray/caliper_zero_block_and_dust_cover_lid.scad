// MW83 Part 3: Caliper Reference Step Block & Stackable Dust Cover Lid
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
lid_w = 126.0; lid_d = 84.0; lid_h = 14.0;

module caliper_dust_lid() {
    difference() {
        cube([lid_w, lid_d, lid_h]);
        translate([6.5, 6.5, 9.8]) cube([113.0, 71.0, 6.0]);
    }
    translate([18.0, 24.0, 9.8]) cube([25.0, 36.0, 2.2]);
    translate([56.0, 24.0, 9.8]) cube([50.0, 36.0, 2.2]);
}
caliper_dust_lid();
