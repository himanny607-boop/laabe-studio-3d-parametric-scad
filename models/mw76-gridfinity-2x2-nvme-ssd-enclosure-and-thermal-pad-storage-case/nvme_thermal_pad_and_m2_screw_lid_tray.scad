// MW76 Part 3: NVMe Thermal Pad & M.2 Standoff Screw Lid Tray
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
lid_w = 84.0; lid_d = 84.0; lid_h = 14.0;

module nvme_lid_tray() {
    difference() {
        cube([lid_w, lid_d, lid_h]);
        translate([7, 7, lid_h - 8.5]) cube([47, 70, 9.5]);
        for (k = [0:2]) {
            translate([59, 7 + k*24, lid_h - 9.0]) cube([18, 20, 10.0]);
        }
    }
}
nvme_lid_tray();
