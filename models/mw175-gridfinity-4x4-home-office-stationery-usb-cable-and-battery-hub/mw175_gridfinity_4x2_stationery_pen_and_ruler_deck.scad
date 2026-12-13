// ============================================================================
// MW175 — Gridfinity 4x2 Stationery Deck
// Publisher: Laabe Studio / QuanTong Master Inc (Wave-72)
// License: 100% Non-Exclusive Commercial Digital Blueprint
// Print Mode: 100% Support-Free (Flat Grounded Base, min_z = 0.0 mm)
// Recommended Slicer: 0.4mm Nozzle, 0.20mm Layer, 4 Walls, 20% Gyroid Infill
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_length_x = 167.50;
part_width_y  = 83.50;
part_height_z = 38.00;
wall_min      = 3.20;
chamfer_r     = 2.60;
tolerance_mm  = 0.25;
grid_pitch_mm = 42.0;
grid_units_x  = 4;
grid_units_y  = 2;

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
        // Sticky-note / index-card bay
        translate([8, 10, 14]) cube([68, 64, 28]);
        // 3 vertical pen / stylus / marker wells
        for (py = [20, 42, 64])
            translate([96, py, 13]) cylinder(h = 28, d = 17.0);
        // Right scissors & steel-ruler trough
        translate([117, 9, 15]) cube([42, 66, 26]);
    }
}

// Grounded strictly at Z = 0.0 for zero-support FDM printing
part_assembly();
