// ============================================================================
// MW15: Gridfinity 4x2 Raspberry Pi / Mini-PC / NVMe Homelab Cooling Tray
// Publisher: Laabe Studio (QuanTong Master Inc) | https://laabe-studio.pages.dev/
// True 42mm Gridfinity Pitch | Zero-Support Parametric OpenSCAD
// ============================================================================

/* [Gridfinity Grid] */
grid_x = 4;              // [2:1:6] Gridfinity X units (42mm each)
grid_y = 2;              // [2:1:4] Gridfinity Y units (42mm each)
pitch = 42.0;            // Standard Gridfinity 42mm pitch
clearance = 0.5;         // Outer wall clearance
tray_height = 26.0;      // [20:1:40] Total tray height (mm)

/* [Raspberry Pi & NVMe Hardware] */
rpi_bay_w = 92.0;        // [86:1:110] Board bay width (fits Pi 4B / Pi 5 + case)
rpi_bay_d = 67.5;        // [58:1:74] Board bay depth (mm)
nvme_bay_w = 23.0;       // [22:0.5:30] M.2 NVMe 2280 / slim enclosure width (mm)
nvme_bay_d = 51.0;       // [44:1:60] NVMe bay depth (mm)
magnet_d = 6.2;          // [5.8:0.05:6.6] Base 6x2mm magnet pocket diameter (mm)
microsd_slot_w = 15.0;   // MicroSD / TF OS card slot width (mm)

$fn = 48;

total_w = grid_x * pitch - clearance;
total_d = grid_y * pitch - clearance;

module gridfinity_base_unit() {
    hull() {
        translate([3.2, 3.2, 0]) cube([pitch - 6.4, pitch - 6.4, 0.8]);
        translate([0.25, 0.25, 4.75]) cube([pitch - 0.5, pitch - 0.5, 0.5]);
    }
}

module gridfinity_4x2_minilab_tray() {
    difference() {
        union() {
            // 4x2 True Gridfinity Foot Array
            for (ix = [0 : grid_x - 1], iy = [0 : grid_y - 1])
                translate([ix * pitch, iy * pitch, 0]) gridfinity_base_unit();
            // Upper Tray Body
            translate([0, 0, 4.75])
                cube([total_w, total_d, tray_height - 4.75]);
        }

        // Zone A: Raspberry Pi / MiniLab Cooling Bay
        translate([8, 8, 11.0])
            cube([rpi_bay_w, rpi_bay_d, tray_height]);

        // Longitudinal Airflow Cooling Channels
        for (cy = [17, 27, 37, 47, 57, 67])
            translate([13, cy - 2.4, 8.2])
                cube([82, 4.8, 4.0]);

        // Open I/O Cable Relief Notches (USB-C / HDMI / Ethernet)
        translate([-0.5, 22, 15.0]) cube([10, 40, tray_height]);
        translate([22, -0.5, 15.0]) cube([60, 10, tray_height]);

        // Zone B: Dual NVMe 2280 Bays
        for (bx = [108, 136])
            translate([bx, 10, 10.0])
                cube([nvme_bay_w, nvme_bay_d, tray_height]);

        // 2x MicroSD OS Card Slots
        for (sx = [112, 139])
            translate([sx, 66.5, 11.5])
                cube([microsd_slot_w, 3.7, tray_height]);

        // Outer Corner 6x2mm Magnet Pockets
        for (ix = [0, grid_x - 1], iy = [0, grid_y - 1])
            for (mx = [8, 34], my = [8, 34])
                translate([ix * pitch + mx, iy * pitch + my, -0.05])
                    cylinder(h = 2.25, d = magnet_d);
    }

    // 4x Raised M2.5 Raspberry Pi Mounting Standoffs (58 x 49 mm spacing)
    for (sx = [21, 79], sy = [17.25, 66.25]) {
        difference() {
            translate([sx, sy, 10.5]) cylinder(h = 6.0, d = 7.2);
            translate([sx, sy, 12.0]) cylinder(h = 5.0, d = 2.7);
        }
    }
}

gridfinity_4x2_minilab_tray();
