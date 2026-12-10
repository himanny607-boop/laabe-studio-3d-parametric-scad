// MW86 Part 1: Gridfinity 3x2 Raspberry Pi 5 + NVMe HAT Lab Dock Base
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
bin_w = 126.0; bin_d = 84.0; bin_h = 36.0; wall = 5.5;

module rpi5_nvme_lab_dock_base() {
    difference() {
        cube([bin_w, bin_d, bin_h]);
        translate([wall, wall, 14.0]) cube([bin_w - 2*wall, bin_d - 2*wall, bin_h]);
        // Dual Micro-HDMI + USB-C PD south port channels
        for (px = [18.0, 40.0, 59.0])
            translate([px, -1, 18.0]) cube([14.0, 9.0, 20.0]);
        // East RJ45 + USB-A port cutout
        translate([bin_w - 8.0, 22.0, 20.0]) cube([10.0, 40.0, 18.0]);
    }
    // M2.5 Raspberry Pi 5 standoff bosses
    for (p = [[21.5,17.5],[79.5,17.5],[21.5,66.5],[79.5,66.5]])
        translate([p[0], p[1], 14.0]) cylinder(h=8.0, r=4.6, $fn=32);
    // Right microSD / M.2 screw divider wall
    translate([101.0, wall, 14.0]) cube([3.5, bin_d - 2*wall, 16.0]);
}
rpi5_nvme_lab_dock_base();
