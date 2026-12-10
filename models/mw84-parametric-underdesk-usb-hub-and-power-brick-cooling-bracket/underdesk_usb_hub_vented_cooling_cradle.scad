// MW84 Part 1: Under-Desk USB Hub Vented Cooling Cradle
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
tot_w = 148.0; tot_d = 92.0; tot_h = 44.0;

module usb_hub_cooling_cradle() {
    difference() {
        union() {
            cube([tot_w, tot_d, 12.0]);
            translate([18.0, 0.0, 0.0]) cube([112.0, tot_d, tot_h]);
        }
        translate([22.0, 10.0, 16.0]) cube([104.0, 72.0, tot_h]);
        translate([30.0, -1.0, 24.0]) cube([88.0, tot_d + 2.0, tot_h]);
        for (sx = [9.0, 139.0], sy = [22.0, 70.0]) {
            translate([sx, sy, -1.0]) cylinder(h=16.0, r=2.3, $fn=28);
        }
    }
    for (rx = [32.0:14.0:116.0]) {
        translate([rx, 14.0, 16.0]) cube([4.0, 64.0, 3.8]);
    }
}
usb_hub_cooling_cradle();
