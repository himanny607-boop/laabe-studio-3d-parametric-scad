// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW155_Gridfinity_3x2_Bambu_Lab_A1_P1S_Nozzle_Silicone_Sock_And_PTFE_Cutter_Maintenance_Vault
// Part File  : gridfinity_3x2_bambu_maintenance_knurled_lid.scad
// Part Label : 3x2 Bambu Hotend Vault Knurled Stacking Dust Lid
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 125.5;
part_width_y   = 83.5;
part_height_z  = 16.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
lid_lip_h = 4.2;
stack_chamfer = 1.6;
knurl_count = 32;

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
        translate([wall_thickness * 2.2, wall_thickness * 2.2, part_height_z * 0.65])
            rounded_prism(
                part_length_x - wall_thickness * 4.4,
                part_width_y - wall_thickness * 4.4,
                part_height_z * 0.41,
                max(1.2, corner_fillet - 1.0)
            );
    }
}

laabe_part_assembly();
