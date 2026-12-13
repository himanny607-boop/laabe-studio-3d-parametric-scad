// ============================================================================
// MW174 — Battery & MicroSD Caddy
// Publisher: Laabe Studio / QuanTong Master Inc (Wave-72)
// License: 100% Non-Exclusive Commercial Digital Blueprint
// Print Mode: 100% Support-Free (Flat Grounded Base, min_z = 0.0 mm)
// Recommended Slicer: 0.4mm Nozzle, 0.20mm Layer, 4 Walls, 20% Gyroid Infill
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_length_x = 102.00;
part_width_y  = 60.00;
part_height_z = 32.00;
wall_min      = 3.20;
chamfer_r     = 2.60;
tolerance_mm  = 0.25;
battery_w = 17.6;
battery_l = 36.0;
sd_slot_w = 14.0;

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
        // 3 vertical GoPro / Osmo Action battery chambers
        for (i = [0 : 2])
            translate([12.2 + i * 23.0, 15, 11]) cube([battery_w, battery_l, 24]);
        // 4 MicroSD quick-access slots
        for (j = [0 : 3])
            translate([81, 12.8 + j * 10.0, 16]) cube([sd_slot_w, 4.4, 20]);
    }
}

// Grounded strictly at Z = 0.0 for zero-support FDM printing
part_assembly();
