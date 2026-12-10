// MW53 Part 1: Gridfinity 3x2 Raspberry Pi 5 & NVMe Lab Cluster Base Cradle
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 126.0; ly = 84.0; h = 34.0;
module mw53_rpi5_nvme_base() {
    difference() {
        cube([lx, ly, h]);
        translate([12.0, 14.0, 12.0]) cube([88.0, 56.0, 24.0]);
        translate([18.0, 30.0, 7.5]) cube([78.0, 24.0, 10.0]);
        translate([20.0, -1.0, 19.0]) cube([68.0, 16.0, 18.0]);
        translate([100.0, 18.0, 15.0]) cube([28.0, 48.0, 22.0]);
        for (sx = [18.0, 46.0, 74.0]) translate([sx, 70.0, 20.0]) cube([16.0, 16.0, 16.0]);
    }
    for (p = [[18.5,19.5],[76.5,19.5],[18.5,64.5],[76.5,64.5]])
        translate([p[0], p[1], 12.0]) cylinder(r=4.2, h=4.5, $fn=32);
}
mw53_rpi5_nvme_base();
