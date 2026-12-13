// ============================================================================
// MW173 — 58mm/54mm Portafilter Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (Wave-72)
// License: 100% Non-Exclusive Commercial Digital Blueprint
// Print Mode: 100% Support-Free (Flat Grounded Base, min_z = 0.0 mm)
// Recommended Slicer: 0.4mm Nozzle, 0.20mm Layer, 4 Walls, 20% Gyroid Infill
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_length_x = 118.00;
part_width_y  = 78.00;
part_height_z = 38.00;
wall_min      = 3.20;
chamfer_r     = 2.60;
tolerance_mm  = 0.25;
portafilter_dia = 58.5;
inner_step_dia  = 54.5;
handle_slot_w   = 28.0;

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
        // 58mm outer & 54mm inner portafilter basket seat
        translate([part_length_x/2, 48, 29]) cylinder(h = 12, d = portafilter_dia + tolerance_mm);
        translate([part_length_x/2, 48, 18]) cylinder(h = 14, d = inner_step_dia + tolerance_mm);
        // Front handle slot & rear drip catch
        translate([part_length_x/2 - handle_slot_w/2, 54, 16]) cube([handle_slot_w, 28, 25]);
        translate([12, 4, 24]) cube([part_length_x - 24, 13, 16]);
    }
}

// Grounded strictly at Z = 0.0 for zero-support FDM printing
part_assembly();
