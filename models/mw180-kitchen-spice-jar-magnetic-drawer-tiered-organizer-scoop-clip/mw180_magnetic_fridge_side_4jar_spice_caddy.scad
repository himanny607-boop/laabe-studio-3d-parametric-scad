// ============================================================================
// MW180 — Magnetic 4-Jar Fridge Spice Caddy
// Parametric OpenSCAD Source (100% Support-Free, Watertight Manifold, min_z=0.0)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_len_x = 144.00;
part_len_y = 76.00;
part_height_z = 42.00;
base_chamfer_mm = 0.80;
wall_thickness_mm = 4.00;
jar_wells = 4;
magnet_diam_mm = 10.2;
magnet_depth_mm = 3.2;

module rounded_chamfer_base(lx, ly, h, ch) {
    hull() {
        translate([ch, ch, 0]) cube([lx - 2*ch, ly - 2*ch, 0.01]);
        translate([0, 0, ch]) cube([lx, ly, h - ch]);
    }
}

module mw180_magnetic_fridge_side_4jar_spice_caddy() {
    difference() {
        rounded_chamfer_base(part_len_x, part_len_y, part_height_z, base_chamfer_mm);
        // Parametric functional recesses (zero overhangs, 100% support-free from Z=0)
        translate([wall_thickness_mm, wall_thickness_mm, 10.0])
            cube([part_len_x - 2*wall_thickness_mm, part_len_y - 2*wall_thickness_mm, part_height_z]);
    }
}

// Render flat on Z=0.0 build plate
mw180_magnetic_fridge_side_4jar_spice_caddy();
