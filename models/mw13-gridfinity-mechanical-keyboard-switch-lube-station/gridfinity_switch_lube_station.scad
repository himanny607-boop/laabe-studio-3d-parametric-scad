// ============================================================================
// MW13: Gridfinity 4x3 Mechanical Keyboard Switch Lube & Keycap Station
// Brand: Laabe Studio (QuanTong Master Inc) | https://laabe-studio.pages.dev/
// Gridfinity Standard: 42.0 mm pitch | 4x3 units (167.5 x 125.5 x 26.0 mm)
// Supports: ZERO (100% support-free 45-deg Gridfinity base)
// ============================================================================

/* [Gridfinity Dimensions] */
gf_units_x     = 4;
gf_units_y     = 3;
gf_pitch       = 42.0;
gf_clearance   = 0.5;
total_height   = 26.0;
base_bevel_h   = 3.0;

/* [Switch & Tool Clearances (Calibrate via Plate 2 Strip)] */
mx_slot_size   = 14.15;  // Standard Cherry MX / Gateron / Kailh 14.0mm + 0.15mm
mx_slot_depth  = 11.5;
mx_cols        = 5;
mx_rows        = 4;
mx_pitch       = 19.0;

krytox_jar_dia = 32.4;   // Standard Krytox 205g0 / Tribosys 3203 jar
opener_size    = 22.0;   // CNC Aluminum Switch Opener bay
brush_hole_dia = 10.6;   // Lube brush / stem picker / tweezers

$fn = 64;

module gridfinity_cell_foot() {
    hull() {
        translate([3.0, 3.0, 0]) cube([35.5, 35.5, 0.01]);
        translate([0, 0, base_bevel_h]) cube([41.5, 41.5, 0.01]);
    }
}

module gridfinity_switch_lube_station() {
    W = gf_units_x * gf_pitch - gf_clearance;
    D = gf_units_y * gf_pitch - gf_clearance;

    difference() {
        union() {
            // 4x3 true 42mm Gridfinity 45-deg self-supporting base feet
            for (gx = [0 : gf_units_x - 1])
                for (gy = [0 : gf_units_y - 1])
                    translate([gx * gf_pitch, gy * gf_pitch, 0])
                        gridfinity_cell_foot();

            // Solid main workbench deck
            translate([0, 0, base_bevel_h])
                cube([W, D, total_height - base_bevel_h]);
        }

        // 20x MX Switch Bottom-Housing Matrix (5x4)
        for (c = [0 : mx_cols - 1])
            for (r = [0 : mx_rows - 1])
                translate([66.5 + c * mx_pitch, 9.0 + r * mx_pitch, total_height - mx_slot_depth])
                    cube([mx_slot_size, mx_slot_size, mx_slot_depth + 2.0]);

        // Krytox 205g0 Lube Jar Pocket
        translate([24.0, 26.5, total_height - 14.5])
            cylinder(d=krytox_jar_dia, h=16.5);

        // Switch Opener Square Bay
        translate([10.0, 54.0, total_height - 12.0])
            cube([opener_size, opener_size, 14.0]);

        // 2x Lube Brush / Stem Holder Vertical Ports
        translate([51.5, 22.0, total_height - 16.5]) cylinder(d=brush_hole_dia, h=18.5);
        translate([51.5, 60.0, total_height - 16.5]) cylinder(d=brush_hole_dia, h=18.5);

        // 3x Rear Parts Trays (Top Housings / Stems / Springs & Keycaps)
        tray_xs = [[7.0, 49.0], [60.5, 49.0], [114.0, 46.5]];
        for (t = tray_xs)
            translate([t[0], 88.5, total_height - 14.5])
                cube([t[1], 31.0, 16.5]);
    }
}

gridfinity_switch_lube_station();
