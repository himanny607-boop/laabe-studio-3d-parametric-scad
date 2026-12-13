// ============================================================================
// MW173 — Tamper & Puck-Screen Deck
// Publisher: Laabe Studio / QuanTong Master Inc (Wave-72)
// License: 100% Non-Exclusive Commercial Digital Blueprint
// Print Mode: 100% Support-Free (Flat Grounded Base, min_z = 0.0 mm)
// Recommended Slicer: 0.4mm Nozzle, 0.20mm Layer, 4 Walls, 20% Gyroid Infill
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_length_x = 116.00;
part_width_y  = 68.00;
part_height_z = 32.00;
wall_min      = 3.20;
chamfer_r     = 2.60;
tolerance_mm  = 0.25;
tamper_seat_dia = 59.0;
puck_slot_w     = 3.6;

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
        // Twin 58.5mm tamper & leveler distributor recesses
        translate([31, 36, 18]) cylinder(h = 18, d = tamper_seat_dia);
        translate([85, 36, 18]) cylinder(h = 18, d = tamper_seat_dia);
        // Dual vertical puck-screen drying slots
        translate([24, 4.7, 14]) cube([68, puck_slot_w, 22]);
        translate([24, 10.7, 14]) cube([68, puck_slot_w, 22]);
    }
}

// Grounded strictly at Z = 0.0 for zero-support FDM printing
part_assembly();
