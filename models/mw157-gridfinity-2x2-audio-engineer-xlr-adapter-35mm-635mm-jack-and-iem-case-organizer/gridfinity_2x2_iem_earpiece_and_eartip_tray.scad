// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW157_Gridfinity_2x2_Audio_Engineer_XLR_Adapter_35mm_635mm_Jack_And_IEM_Case_Organizer
// Part File  : gridfinity_2x2_iem_earpiece_and_eartip_tray.scad
// Part Label : 2x2 In-Ear Monitor Shell Cradle & Silicone Eartip Tray
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 83.5;
part_width_y   = 83.5;
part_height_z  = 26.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
iem_shell_recess_r = 15.5;
eartip_post_d = 4.4;
mmcx_tool_slot = 9.0;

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
        translate([wall_thickness * 2.2, wall_thickness * 2.2, part_height_z * 0.50])
            rounded_prism(
                part_length_x - wall_thickness * 4.4,
                part_width_y - wall_thickness * 4.4,
                part_height_z * 0.56,
                max(1.2, corner_fillet - 1.0)
            );
    }
}

laabe_part_assembly();
