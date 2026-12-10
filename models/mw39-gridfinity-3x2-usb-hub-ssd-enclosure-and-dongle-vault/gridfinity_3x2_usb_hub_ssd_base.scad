// MW39 Part 1: Gridfinity 3x2 USB Hub & Dual NVMe SSD Base
// Brand: Laabe Studio (QuanTong Master Inc) | Units: mm
pitch = 42.0; cells_x = 3; cells_y = 2; clearance = 0.5;
base_w = cells_x * pitch - clearance; // 125.5 mm
base_d = cells_y * pitch - clearance; // 83.5 mm
base_h = 42.0; wall = 5.5;

module mw39_gridfinity_hub_ssd_base() {
    difference() {
        cube([base_w, base_d, base_h]);
        // Rear USB-C / Thunderbolt Hub bay
        translate([wall, 46.0, 10.0]) cube([base_w - 2*wall, 32.0, 34.0]);
        // Rear cable exit notch
        translate([52.0, 75.5, 24.0]) cube([21.5, 10.0, 20.0]);
        // Dual NVMe SSD cooling dock pockets
        translate([wall, 6.0, 12.0]) cube([54.5, 35.0, 32.0]);
        translate([65.5, 6.0, 12.0]) cube([54.5, 35.0, 32.0]);
    }
}
mw39_gridfinity_hub_ssd_base();
