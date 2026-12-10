// MW63 Part 2: NVMe Thunderbolt SSD Ventilated Side Dock Channel
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
lx = 124.0; ly = 62.0; h = 30.0; tol = 0.2;
module mw63_nvme_ssd_dock() {
    difference() {
        union() {
            cube([lx, ly, 10.0]);
            translate([10.0, 0, 0]) cube([104.0, ly, h]);
        }
        translate([16.0, 6.0, 12.0]) cube([92.0, 50.0, 20.0]);
        for (k = [0:4]) {
            translate([25.2 + k * 18.4, 6.0, 7.5]) cube([9.2, 50.0, 8.0]);
        }
    }
}
mw63_nvme_ssd_dock();
