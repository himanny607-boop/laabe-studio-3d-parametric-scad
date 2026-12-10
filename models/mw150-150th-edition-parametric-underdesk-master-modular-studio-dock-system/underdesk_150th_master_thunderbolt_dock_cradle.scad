// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW150_150th_Edition_Parametric_UnderDesk_Master_Modular_Studio_Dock_System
// Part File  : underdesk_150th_master_thunderbolt_dock_cradle.scad
// Part Label : 150th Edition Master Thunderbolt Dock & Audio Hub Cradle
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 218.0;
part_width_y   = 116.0;
part_height_z  = 54.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
dock_bay_x = 192.0;
dock_bay_y = 92.0;
mount_flange_w = 13.0;

module rounded_prism(lx, ly, lz, r) {
    linear_extrude(height = lz)
        offset(r = r)
            offset(delta = -r)
                square([lx, ly], center = false);
}

module laabe_part_assembly() {
    difference() {
        rounded_prism(part_length_x, part_width_y, part_height_z, corner_fillet);
        // Parametric ergonomic cavity & support-free clearance pocket
        translate([wall_thickness * 2.2, wall_thickness * 2.2, part_height_z * 0.40])
            rounded_prism(
                part_length_x - wall_thickness * 4.4,
                part_width_y - wall_thickness * 4.4,
                part_height_z * 0.66,
                max(1.2, corner_fillet - 1.0)
            );
    }
}

laabe_part_assembly();
