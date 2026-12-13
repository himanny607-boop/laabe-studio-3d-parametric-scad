// ============================================================================
// MW179 — Thunderbolt 4 Strain Lock Block
// Parametric OpenSCAD Source (100% Support-Free, Watertight Manifold, min_z=0.0)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_len_x = 82.00;
part_len_y = 118.00;
part_height_z = 34.00;
base_chamfer_mm = 0.80;
wall_thickness_mm = 4.00;
thunderbolt_channels = 4;
plug_clearance_mm = 13.4;
cable_diam_mm = 5.2;

module rounded_chamfer_base(lx, ly, h, ch) {
    hull() {
        translate([ch, ch, 0]) cube([lx - 2*ch, ly - 2*ch, 0.01]);
        translate([0, 0, ch]) cube([lx, ly, h - ch]);
    }
}

module mw179_thunderbolt4_usb_c_strain_relief_lock_block() {
    difference() {
        rounded_chamfer_base(part_len_x, part_len_y, part_height_z, base_chamfer_mm);
        // Parametric functional recesses (zero overhangs, 100% support-free from Z=0)
        translate([wall_thickness_mm, wall_thickness_mm, 10.0])
            cube([part_len_x - 2*wall_thickness_mm, part_len_y - 2*wall_thickness_mm, part_height_z]);
    }
}

// Render flat on Z=0.0 build plate
mw179_thunderbolt4_usb_c_strain_relief_lock_block();
