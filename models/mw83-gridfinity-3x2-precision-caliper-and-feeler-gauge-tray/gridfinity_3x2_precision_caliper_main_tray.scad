// MW83 Part 1: Gridfinity 3x2 Precision Caliper Main Tray
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
bin_w = 126.0; bin_d = 84.0; bin_h = 32.0;

module caliper_gridfinity_tray() {
    difference() {
        cube([bin_w, bin_d, bin_h]);
        translate([8.0, 48.0, 16.0]) cube([110.0, 20.0, bin_h]);
        translate([10.0, 14.0, 14.5]) cube([36.0, 60.0, bin_h]);
        translate([42.0, 38.0, 17.5]) cube([40.0, 34.0, bin_h]);
        translate([68.0, 22.0, 19.0]) cylinder(h=bin_h, r=8.5, $fn=36);
        translate([90.0, 22.0, 19.0]) cylinder(h=bin_h, r=8.5, $fn=36);
        translate([102.0, 12.0, 18.0]) cube([16.0, 24.0, bin_h]);
    }
}
caliper_gridfinity_tray();
