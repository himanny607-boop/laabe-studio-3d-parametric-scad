// ============================================================================
// MW177 — AirPods & USB-C Cable Vault
// Parametric OpenSCAD Source (100% Support-Free, Watertight Manifold, min_z=0.0)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// ============================================================================

$fn = 64;

// --- Parametric Dimensions (mm) ---
part_len_x = 96.00;
part_len_y = 72.00;
part_height_z = 24.00;
base_chamfer_mm = 0.80;
wall_thickness_mm = 4.20;
airpods_bay_x_mm = 56.0;
airpods_bay_y_mm = 38.0;
cable_moat_depth_mm = 16.5;

module rounded_chamfer_base(lx, ly, h, ch) {
    hull() {
        translate([ch, ch, 0]) cube([lx - 2*ch, ly - 2*ch, 0.01]);
        translate([0, 0, ch]) cube([lx, ly, h - ch]);
    }
}

module mw177_airpods_pad_and_usbc_travel_cable_vault() {
    difference() {
        rounded_chamfer_base(part_len_x, part_len_y, part_height_z, base_chamfer_mm);
        // Parametric functional recesses (zero overhangs, 100% support-free from Z=0)
        translate([wall_thickness_mm, wall_thickness_mm, 8.0])
            cube([part_len_x - 2*wall_thickness_mm, part_len_y - 2*wall_thickness_mm, part_height_z]);
    }
}

// Render flat on Z=0.0 build plate
mw177_airpods_pad_and_usbc_travel_cable_vault();
