// ============================================================================
// MW10: Under-Desk Mac Mini + NVMe SSD Dock & Rear Cable Cage (Support-Free)
// Brand: Laabe Studio (QuanTong Master Inc) | https://laabe-studio.pages.dev/
// License: Personal & MakerWorld Standard Digital File License
// Print Orientation: Print UPSIDE-DOWN (top desk flanges flat on build plate)
// ============================================================================

/* [Device Preset] */
// Select Mac Mini generation: 0 = Mac Mini M4 (2024+, 127x127x50mm), 1 = Classic M1/M2/M3 (197x197x36mm)
mac_preset = 0; // [0:Mac Mini M4 (127x127x50), 1:Mac Mini M1-M3 (197x197x36)]

/* [Fit & Clearance] */
// Per-side tolerance calibrated with tolerance_test_strip_5min.scad
clearance_xy = 0.40; // [0.15:0.05:0.60]
clearance_z  = 0.80; // [0.40:0.10:1.50]

/* [NVMe / External SSD Lower Bay] */
enable_ssd_cradle = true;
ssd_inner_width   = 96.0;  // Fits Samsung T7/T9, SanDisk Extreme, Sabrent NVMe
ssd_inner_height  = 12.0;  // Vertical clearance (mm)

/* [Structure & Cable Cage] */
wall_thickness    = 4.1;
flange_width      = 21.0;
flange_thickness  = 4.0;
cable_cage_depth  = 24.0;
screw_slot_width  = 5.2;   // Fits #8 wood screws or M4 bolts

// Computed dimensions
mac_w = (mac_preset == 0) ? 127.0 + 2*clearance_xy : 197.0 + 2*clearance_xy;
mac_d = (mac_preset == 0) ? 127.0 + 1.0            : 197.0 + 1.0;
mac_h = (mac_preset == 0) ? 50.0  + clearance_z    : 36.0  + clearance_z;

outer_w   = mac_w + 2*wall_thickness;
total_w   = outer_w + 2*flange_width;
total_d   = mac_d + cable_cage_depth + wall_thickness;
deck_z    = enable_ssd_cradle ? (ssd_inner_height + 3.6) : 0.0;
deck_thk  = 3.6;
top_z     = deck_z + deck_thk + mac_h;

module mac_mini_underdesk_dock() {
    difference() {
        union() {
            // 1. Top Under-Desk Mounting Flanges
            translate([-total_w/2, 0, top_z])
                cube([flange_width + wall_thickness, total_d - wall_thickness, flange_thickness]);
            translate([mac_w/2, 0, top_z])
                cube([flange_width + wall_thickness, total_d - wall_thickness, flange_thickness]);

            // 2. Main Side Walls (left & right)
            translate([-outer_w/2, 0, deck_z])
                cube([wall_thickness, total_d, mac_h + deck_thk]);
            translate([mac_w/2, 0, deck_z])
                cube([wall_thickness, total_d, mac_h + deck_thk]);

            // 3. Support Mid-Deck
            translate([-outer_w/2, 0, deck_z])
                cube([outer_w, total_d, deck_thk]);

            // 4. Rear Corner Retention Stops (leaves port panel 100% unobstructed)
            for (sx = [-1, 1]) {
                translate([sx > 0 ? mac_w/2 - 16 : -mac_w/2, mac_d - 4, deck_z + deck_thk])
                    cube([16, 4, mac_h - 12]);
            }

            // 5. Rear Cable Management Cage (back comb wall)
            translate([-outer_w/2, total_d - wall_thickness, deck_z])
                cube([outer_w, wall_thickness, mac_h + deck_thk]);

            // 6. Lower Integrated NVMe SSD Cradle
            if (enable_ssd_cradle) {
                ssd_outer_w = ssd_inner_width + 2*4.0;
                translate([-ssd_outer_w/2, 4, 0])
                    cube([ssd_outer_w, mac_d - 4, deck_z]);
            }
        }

        // --- Cutouts ---
        // A. Elongated Mounting Screw Slots (4x)
        for (sx = [-1, 1], sy = [24, mac_d - 14]) {
            translate([sx * (outer_w/2 + flange_width/2) - screw_slot_width/2, sy, top_z - 1])
                cube([screw_slot_width, 10, flange_thickness + 2]);
        }

        // B. Side Airflow Windows (45-deg friendly rectangles)
        for (sx = [-1, 1], sy = [24, 74]) {
            translate([sx > 0 ? mac_w/2 - 1 : -outer_w/2 - 1, sy, deck_z + deck_thk + 5])
                cube([wall_thickness + 2, 30, mac_h - 17]);
        }

        // C. Mid-Deck Thermal Vent Slots + Rear-Left M4 Power Button Finger Access
        for (vx = [-44, -28, -12, 4, 20, 36]) {
            translate([vx, 24, deck_z - 1])
                cube([10, 70, deck_thk + 2]);
        }
        // Mac Mini M4 rear-left power button finger window
        translate([-48, mac_d - 24, deck_z - 1])
            cube([28, 20, deck_thk + 2]);

        // D. Cable Cage Routing Comb Slots
        for (cx = [-48, -32, -16, 4, 20, 36]) {
            translate([cx, total_d - wall_thickness - 1, deck_z + 8])
                cube([12, wall_thickness + 2, mac_h - 16]);
        }
        // Cable cage floor drop slot
        translate([-48, mac_d + 4, deck_z - 1])
            cube([96, cable_cage_depth - 8, deck_thk + 2]);

        // E. Hollow Out SSD Cradle Bay + Floor Vents
        if (enable_ssd_cradle) {
            translate([-ssd_inner_width/2, 0, 3.6])
                cube([ssd_inner_width, mac_d - 4, ssd_inner_height + 0.1]);
            // Open rear USB-C pass-through
            translate([-32, mac_d - 6, 3.6])
                cube([64, 10, ssd_inner_height + 0.1]);
            // Floor cooling vents
            for (vx = [-32, -16, 4, 20]) {
                translate([vx, 24, -1])
                    cube([12, 80, 6]);
            }
        }
    }
}

// Default preview orientation (flip 180 deg on X in slicer for zero-support printing)
mac_mini_underdesk_dock();
