// ============================================================================
// MW173 — WDT Stand & Dosing Dock
// Publisher: Laabe Studio / QuanTong Master Inc (Wave-72)
// License: 100% Non-Exclusive Commercial Digital Blueprint
// Print Mode: 100% Support-Free (Flat Grounded Base, min_z = 0.0 mm)
// Recommended Slicer: 0.4mm Nozzle, 0.20mm Layer, 4 Walls, 20% Gyroid Infill
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_length_x = 104.00;
part_width_y  = 64.00;
part_height_z = 34.00;
wall_min      = 3.20;
chamfer_r     = 2.60;
tolerance_mm  = 0.25;
wdt_well_dia   = 21.5;
funnel_ring_od = 58.5;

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
        // Protected WDT needle sheath cavity
        translate([25, 32, 9]) cylinder(h = 28, d1 = wdt_well_dia - 2, d2 = wdt_well_dia + 4);
        // Circular dosing funnel ring recess
        translate([71, 32, 20]) difference() {
            cylinder(h = 18, d = funnel_ring_od + 4);
            cylinder(h = 20, d = funnel_ring_od - 12);
        }
    }
}

// Grounded strictly at Z = 0.0 for zero-support FDM printing
part_assembly();
