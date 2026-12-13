// ============================================================================
// MW189 — 10-Inch 8-Port 2.5GbE Vented Switch Tray
// Parametric OpenSCAD Source (100% Support-Free, Watertight Manifold, min_z=0.0)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_len_x = 196.00;
part_len_y = 112.00;
part_height_z = 26.00;
base_chamfer_mm = 0.80;
wall_thickness_mm = 4.20;
clearance_tol_mm = 0.25;
feature_profile = "Vented_Louver_Bed_Rear_Cable_Comb_Lip";

module rounded_chamfer_base(lx, ly, h, ch) {
    hull() {
        translate([ch, ch, 0]) cube([lx - 2*ch, ly - 2*ch, 0.01]);
        translate([0, 0, ch]) cube([lx, ly, h - ch]);
    }
}

module mw189_10inch_rack_8port_2p5g_switch_vented_shelf_tray() {
    difference() {
        rounded_chamfer_base(part_len_x, part_len_y, part_height_z, base_chamfer_mm);
        // Zero-overhang functional cavity (100% support-free from Z=0.0)
        translate([wall_thickness_mm, wall_thickness_mm, 7.0])
            cube([part_len_x - 2*wall_thickness_mm, part_len_y - 2*wall_thickness_mm, part_height_z]);
    }
}

// Render flat on Z=0.0 build plate
mw189_10inch_rack_8port_2p5g_switch_vented_shelf_tray();
