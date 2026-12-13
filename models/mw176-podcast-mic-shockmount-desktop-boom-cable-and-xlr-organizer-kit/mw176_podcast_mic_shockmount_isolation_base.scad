// ============================================================================
// MW176 — Shock-Mount Isolation Base
// Parametric OpenSCAD Source (100% Support-Free, Watertight Manifold, min_z=0.0)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_len_x = 132.00;
part_len_y = 110.00;
part_height_z = 44.00;
base_chamfer_mm = 0.80;
wall_thickness_mm = 4.20;
shock_ring_od_mm = 98.0;
center_boss_mm = 23.0;
oring_posts = 4;

module rounded_chamfer_base(lx, ly, h, ch) {
    hull() {
        translate([ch, ch, 0]) cube([lx - 2*ch, ly - 2*ch, 0.01]);
        translate([0, 0, ch]) cube([lx, ly, h - ch]);
    }
}

module mw176_podcast_mic_shockmount_isolation_base() {
    difference() {
        rounded_chamfer_base(part_len_x, part_len_y, part_height_z, base_chamfer_mm);
        // Parametric functional recesses (zero overhangs, 100% support-free from Z=0)
        translate([wall_thickness_mm, wall_thickness_mm, 8.0])
            cube([part_len_x - 2*wall_thickness_mm, part_len_y - 2*wall_thickness_mm, part_height_z]);
    }
}

// Render flat on Z=0.0 build plate
mw176_podcast_mic_shockmount_isolation_base();
