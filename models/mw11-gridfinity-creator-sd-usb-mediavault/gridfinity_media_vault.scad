// ============================================================================
// MW11: Gridfinity 3x2 Creator SD / MicroSD / USB-C / CFexpress Media Vault
// Brand: Laabe Studio (QuanTong Master Inc) | https://laabe-studio.pages.dev/
// Standard: 42.0 mm Gridfinity Baseplate Compatible | 100% Support-Free
// ============================================================================

/* [Gridfinity Standard Parameters] */
grid_x     = 3;       // 3 units = 126mm nominal (125.5mm actual)
grid_y     = 2;       // 2 units = 84mm nominal (83.5mm actual)
pitch      = 42.0;    // Standard Gridfinity 42mm pitch
xy_tol     = 0.25;    // Per-side baseplate clearance

/* [Slot Tolerances (Calibrate via tolerance_test_strip_5min.scad)] */
sd_w       = 25.0;    // Standard SD = 24.0mm (+1.0mm smooth drop)
sd_t       = 2.8;     // Standard SD = 2.1mm
microsd_w  = 12.0;    // Standard MicroSD = 11.0mm
microsd_t  = 1.8;     // Standard MicroSD = 1.0mm
usbc_w     = 13.5;    // Standard USB-C / Flash stick body
usbc_t     = 7.4;
cf_w       = 40.0;    // CFexpress Type-B = 38.5mm
cf_t       = 5.4;

module gridfinity_foot_unit() {
    // True 45-degree stepped Gridfinity foot (height 4.75mm)
    hull() {
        translate([4.0, 4.0, 0])       cube([34.0, 34.0, 0.01]);
        translate([3.2, 3.2, 0.8])     cube([35.6, 35.6, 1.8]);
    }
    hull() {
        translate([3.2, 3.2, 2.6])     cube([35.6, 35.6, 0.01]);
        translate([xy_tol, xy_tol, 4.75]) cube([pitch - 2*xy_tol, pitch - 2*xy_tol, 0.01]);
    }
}

module gridfinity_media_vault() {
    body_w = grid_x * pitch - 2 * xy_tol;
    body_d = grid_y * pitch - 2 * xy_tol;

    union() {
        // 1. 3x2 Standard 42mm Gridfinity Feet
        for (ix = [0 : grid_x - 1], iy = [0 : grid_y - 1]) {
            translate([ix * pitch, iy * pitch, 0])
                gridfinity_foot_unit();
        }

        // 2. Stadium-Tiered Media Vault Body
        difference() {
            union() {
                // Solid base deck (4.75 -> 9.0)
                translate([xy_tol, xy_tol, 4.75]) cube([body_w, body_d, 4.25]);
                // Tier 1: Front MicroSD Zone (z up to 21mm)
                translate([xy_tol, xy_tol, 9.0])  cube([body_w, 19.0 - xy_tol, 12.0]);
                // Tier 2: USB-C Zone (z up to 26mm)
                translate([xy_tol, 19.0, 9.0])    cube([body_w, 14.0, 17.0]);
                // Tier 3: Dual SD Zone (z up to 30mm)
                translate([xy_tol, 33.0, 9.0])    cube([body_w, 19.0, 21.0]);
                // Tier 4: Rear CFexpress & Adapter Tray (z up to 34mm)
                translate([xy_tol, 52.0, 9.0])    cube([body_w, body_d + xy_tol - 52.0, 25.0]);
            }

            // 12x MicroSD Slots (2 rows x 6)
            for (my = [7.0, 14.0], mx = [5.5, 24.5, 44.5, 69.5, 89.5, 108.5]) {
                translate([mx, my, 14.0]) cube([microsd_w, microsd_t, 12.0]);
            }

            // 4x USB-C / Flash Drive Bays
            for (ux = [8.0, 38.0, 74.5, 104.5]) {
                translate([ux, 22.0, 9.0]) cube([usbc_w, usbc_t, 20.0]);
            }

            // 8x Full-Size SD Card Slots (2 rows x 4)
            for (sy = [36.0, 45.2], sx = [5.5, 35.5, 65.5, 95.5]) {
                translate([sx, sy, 14.0]) cube([sd_w, sd_t, 20.0]);
            }

            // 2x CFexpress Type-B Slots
            for (cx = [12.0, 74.0]) {
                translate([cx, 56.0, 14.0]) cube([cf_w, cf_t, 24.0]);
            }

            // Rear Dongle / Card-Reader Tray
            translate([8.0, 67.0, 14.0]) cube([110.0, 10.0, 24.0]);
        }
    }
}

gridfinity_media_vault();
