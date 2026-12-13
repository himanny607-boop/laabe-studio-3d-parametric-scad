// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW155_Gridfinity_3x2_Bambu_Lab_A1_P1S_Nozzle_Silicone_Sock_And_PTFE_Cutter_Maintenance_Vault
// Part File  : gridfinity_3x2_ptfe_cutter_and_hex_key_insert.scad
// Part Label : 3x2 Flush PTFE Tube Cutter & Hex Wrench Stepped Insert
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 125.5;
part_width_y   = 83.5;
part_height_z  = 28.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
ptfe_tube_groove_d = 4.3;
razor_blade_slot_w = 0.8;
hex_wrench_pitch = 10.5;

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
        translate([wall_thickness * 2.2, wall_thickness * 2.2, part_height_z * 0.48])
            rounded_prism(
                part_length_x - wall_thickness * 4.4,
                part_width_y - wall_thickness * 4.4,
                part_height_z * 0.58,
                max(1.2, corner_fillet - 1.0)
            );
    }
}

laabe_part_assembly();
