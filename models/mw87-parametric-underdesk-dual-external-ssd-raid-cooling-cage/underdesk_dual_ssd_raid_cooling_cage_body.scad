// MW87 Part 1: Parametric Under-Desk Dual External SSD RAID Cooling Cage Body
// Laabe Studio (QuanTong Master Inc) | Non-Exclusive Parametric Source
cage_w = 148.0; cage_d = 116.0; cage_h = 42.0;

module dual_ssd_cooling_cage() {
    difference() {
        cube([cage_w, cage_d, cage_h]);
        // Dual NVMe enclosure bays
        translate([7.0, 8.0, 11.0]) cube([134.0, 46.0, cage_h]);
        translate([7.0, 62.0, 11.0]) cube([134.0, 46.0, cage_h]);
        // Front USB4/Thunderbolt 4 access & rear exhaust vents
        for (py = [18.0, 72.0]) {
            translate([-1, py, 17.0]) cube([10.0, 26.0, cage_h]);
            translate([cage_w - 9.0, py - 2.0, 20.0]) cube([11.0, 30.0, cage_h]);
        }
    }
    for (rx = [10.0:24.0:130.0]) {
        translate([rx, 12.0, 11.0]) cube([11.0, 38.0, 4.5]);
        translate([rx, 66.0, 11.0]) cube([11.0, 38.0, 4.5]);
    }
}
dual_ssd_cooling_cage();
