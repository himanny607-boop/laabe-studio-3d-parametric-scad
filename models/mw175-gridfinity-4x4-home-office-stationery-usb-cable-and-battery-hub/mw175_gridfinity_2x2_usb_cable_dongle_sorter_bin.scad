// ============================================================================
// MW175 — Gridfinity 2x2 USB Cable Hub
// Publisher: Laabe Studio / QuanTong Master Inc (Wave-72)
// License: 100% Non-Exclusive Commercial Digital Blueprint
// Print Mode: 100% Support-Free (Flat Grounded Base, min_z = 0.0 mm)
// Recommended Slicer: 0.4mm Nozzle, 0.20mm Layer, 4 Walls, 20% Gyroid Infill
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_length_x = 83.50;
part_width_y  = 83.50;
part_height_z = 34.00;
wall_min      = 3.20;
chamfer_r     = 2.60;
tolerance_mm  = 0.25;
grid_pitch_mm  = 42.0;
cable_slots    = 4;
cable_channel_w = 12.4;

module rounded_block(sx, sy, sz, r) {
    hull() {
        for (px = [r, sx - r])
            for (py = [r, sy - r])
                translate([px, py, 0])
                    cylinder(h = sz, r1 = r, r2 = max(0.8, r - 0.8));
    }
}

module part_assembly() {
    difference() {
        rounded_block(part_length_x, part_width_y, part_height_z, chamfer_r);
        // 4 parallel USB-C / Lightning coiled-cable channels
        for (i = [0 : cable_slots - 1])
            translate([8.3 + i * 18.2, 8, 12]) cube([cable_channel_w, 44, 25]);
        // Rear USB-C hub & adapter shelf
        translate([7.8, 58, 14]) cube([68, 19, 24]);
    }
}

// Grounded strictly at Z = 0.0 for zero-support FDM printing
part_assembly();
