// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW150_150th_Edition_Parametric_UnderDesk_Master_Modular_Studio_Dock_System
// Part File  : underdesk_150th_cable_spine_and_locking_bracket.scad
// Part Label : 150th Edition Cable Spine & Quick-Lock Mounting Bracket
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 186.0;
part_width_y   = 62.0;
part_height_z  = 32.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
cable_channels = 5;
screw_countersink_d = 8.4;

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
