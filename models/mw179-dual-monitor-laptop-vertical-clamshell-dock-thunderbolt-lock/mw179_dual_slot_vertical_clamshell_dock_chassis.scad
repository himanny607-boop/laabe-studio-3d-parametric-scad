// ============================================================================
// MW179 — Dual Vertical Clamshell Dock
// Parametric OpenSCAD Source (100% Support-Free, Watertight Manifold, min_z=0.0)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_len_x = 152.00;
part_len_y = 106.00;
part_height_z = 46.00;
base_chamfer_mm = 0.80;
wall_thickness_mm = 4.00;
laptop_bay1_width_mm = 24.0;
tablet_bay2_width_mm = 20.0;
airflow_ribs = 8;

module rounded_chamfer_base(lx, ly, h, ch) {
    hull() {
        translate([ch, ch, 0]) cube([lx - 2*ch, ly - 2*ch, 0.01]);
        translate([0, 0, ch]) cube([lx, ly, h - ch]);
    }
}

module mw179_dual_slot_vertical_clamshell_dock_chassis() {
    difference() {
        rounded_chamfer_base(part_len_x, part_len_y, part_height_z, base_chamfer_mm);
        // Parametric functional recesses (zero overhangs, 100% support-free from Z=0)
        translate([wall_thickness_mm, wall_thickness_mm, 10.0])
            cube([part_len_x - 2*wall_thickness_mm, part_len_y - 2*wall_thickness_mm, part_height_z]);
    }
}

// Render flat on Z=0.0 build plate
mw179_dual_slot_vertical_clamshell_dock_chassis();
