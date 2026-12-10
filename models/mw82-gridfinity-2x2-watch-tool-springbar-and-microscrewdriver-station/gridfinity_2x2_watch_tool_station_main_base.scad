// MW82 Part 1: Gridfinity 2x2 Watch Tool, Spring-Bar & Micro-Screwdriver Station Base
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
bin_w = 84.0; bin_d = 84.0; bin_h = 36.0;

module watch_tool_gridfinity_base() {
    difference() {
        cube([bin_w, bin_d, bin_h]);
        for (k = [0:5]) {
            translate([12.0 + k*12.0, 70.0, 8.0]) cylinder(h=bin_h, r=4.6, $fn=32);
        }
        translate([8.0, 46.0, 14.0]) cube([68.0, 10.0, bin_h]);
        translate([8.0, 32.0, 14.0]) cube([68.0, 10.0, bin_h]);
        for (k = [0:2]) {
            translate([7.0 + k*24.5, 7.0, 15.0]) cube([21.0, 19.0, bin_h]);
        }
    }
}
watch_tool_gridfinity_base();
