// ============================================================================
// MW174 — 4-Slot ND/CPL Filter Vault
// Publisher: Laabe Studio / QuanTong Master Inc (Wave-72)
// License: 100% Non-Exclusive Commercial Digital Blueprint
// Print Mode: 100% Support-Free (Flat Grounded Base, min_z = 0.0 mm)
// Recommended Slicer: 0.4mm Nozzle, 0.20mm Layer, 4 Walls, 20% Gyroid Infill
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_length_x = 108.00;
part_width_y  = 58.00;
part_height_z = 28.00;
wall_min      = 3.20;
chamfer_r     = 2.60;
tolerance_mm  = 0.25;
filter_bay_w = 18.4;
filter_bay_l = 38.0;
filter_count = 4;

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
        // 4 precision ND/CPL filter pockets
        for (i = [0 : filter_count - 1])
            translate([8.3 + i * 24.3, 11, 11]) cube([filter_bay_w, filter_bay_l, 20]);
        // Front thumb-lift relief channel
        translate([10, 5, 20]) cube([part_length_x - 20, 10, 10]);
    }
}

// Grounded strictly at Z = 0.0 for zero-support FDM printing
part_assembly();
