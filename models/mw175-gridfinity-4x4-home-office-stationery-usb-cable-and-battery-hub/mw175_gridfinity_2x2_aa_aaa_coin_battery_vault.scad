// ============================================================================
// MW175 — Gridfinity 2x2 Battery Vault
// Publisher: Laabe Studio / QuanTong Master Inc (Wave-72)
// License: 100% Non-Exclusive Commercial Digital Blueprint
// Print Mode: 100% Support-Free (Flat Grounded Base, min_z = 0.0 mm)
// Recommended Slicer: 0.4mm Nozzle, 0.20mm Layer, 4 Walls, 20% Gyroid Infill
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_length_x = 83.50;
part_width_y  = 83.50;
part_height_z = 32.00;
wall_min      = 3.20;
chamfer_r     = 2.60;
tolerance_mm  = 0.25;
grid_pitch_mm = 42.0;
aa_dia_mm     = 15.2;
aaa_dia_mm    = 11.2;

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
        // 8x AA battery chambers
        for (r = [0 : 1]) for (c = [0 : 3])
            translate([15 + c * 17.8, 16.5 + r * 18.5, 11]) cylinder(h = 24, d = aa_dia_mm);
        // 5x AAA battery chambers
        for (c = [0 : 4])
            translate([13.5 + c * 14.1, 55.0, 12]) cylinder(h = 23, d = aaa_dia_mm);
        // 4x CR2032 coin-cell slots
        for (c = [0 : 3])
            translate([9.8 + c * 17.2, 69.5, 14]) cube([12.4, 6.0, 22]);
    }
}

// Grounded strictly at Z = 0.0 for zero-support FDM printing
part_assembly();
