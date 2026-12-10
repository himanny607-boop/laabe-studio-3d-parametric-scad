// MW76 Part 1: Gridfinity 2x2 NVMe SSD Enclosure & Thermal Pad Main Case
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
case_w = 84.0; case_d = 84.0; case_h = 32.0;

module nvme_main_case() {
    difference() {
        cube([case_w, case_d, case_h]);
        translate([6, 7, case_h - 24]) cube([36, 70, 25]);
        for (k = [0:3]) {
            translate([47 + k*8, 8, case_h - 23]) cube([5.2, 44, 24]);
        }
        translate([47, 57, case_h - 19]) cube([31, 20, 20]);
    }
}
nvme_main_case();
