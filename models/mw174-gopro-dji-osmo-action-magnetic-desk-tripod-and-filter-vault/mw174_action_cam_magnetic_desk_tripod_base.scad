// ============================================================================
// MW174 — Magnetic Desk Tripod Base
// Publisher: Laabe Studio / QuanTong Master Inc (Wave-72)
// License: 100% Non-Exclusive Commercial Digital Blueprint
// Print Mode: 100% Support-Free (Flat Grounded Base, min_z = 0.0 mm)
// Recommended Slicer: 0.4mm Nozzle, 0.20mm Layer, 4 Walls, 20% Gyroid Infill
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_length_x = 114.00;
part_width_y  = 72.00;
part_height_z = 34.00;
wall_min      = 3.20;
chamfer_r     = 2.60;
tolerance_mm  = 0.25;
magnet_dia   = 10.4;
magnet_depth = 3.4;
finger_slot  = 9.2;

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
        // 4 corner 10x3mm neodymium magnet / anti-slip wells
        for (mx = [16, part_length_x - 16])
            for (my = [16, part_width_y - 16])
                translate([mx, my, part_height_z - magnet_depth]) cylinder(h = magnet_depth + 2, d = magnet_dia);
        // Central action-cam mount finger channel
        translate([part_length_x/2 - 9, part_width_y/2 - 4.5, part_height_z - 12]) cube([18, finger_slot, 14]);
    }
}

// Grounded strictly at Z = 0.0 for zero-support FDM printing
part_assembly();
