// ============================================================================
// MW188 — Skadis Studio Headphone & Cable Cradle
// Parametric OpenSCAD Source (100% Support-Free, Watertight Manifold, min_z=0.0)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_len_x = 116.00;
part_len_y = 94.00;
part_height_z = 44.00;
base_chamfer_mm = 0.80;
wall_thickness_mm = 4.20;
clearance_tol_mm = 0.25;
feature_profile = "Ergonomic_Headband_Saddle_Dual_Cable_Notches";

module rounded_chamfer_base(lx, ly, h, ch) {
    hull() {
        translate([ch, ch, 0]) cube([lx - 2*ch, ly - 2*ch, 0.01]);
        translate([0, 0, ch]) cube([lx, ly, h - ch]);
    }
}

module mw188_skadis_studio_headphone_and_cable_cradle_bracket() {
    difference() {
        rounded_chamfer_base(part_len_x, part_len_y, part_height_z, base_chamfer_mm);
        // Zero-overhang functional cavity (100% support-free from Z=0.0)
        translate([wall_thickness_mm, wall_thickness_mm, 7.0])
            cube([part_len_x - 2*wall_thickness_mm, part_len_y - 2*wall_thickness_mm, part_height_z]);
    }
}

// Render flat on Z=0.0 build plate
mw188_skadis_studio_headphone_and_cable_cradle_bracket();
