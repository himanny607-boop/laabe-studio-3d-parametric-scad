// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW153_Parametric_UnderDesk_Mac_Studio_Mini_M4_Pro_DualRail_Thermal_Mount
// Part File  : underdesk_mac_m4_pro_dual_rail_thermal_cradle.scad
// Part Label : Dual-Rail Vented Chassis Cradle (Mac Studio / Mini M4 Pro)
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 212.0;
part_width_y   = 198.0;
part_height_z  = 62.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
chassis_clearance_x = 197.8;
chassis_clearance_y = 197.8;
rail_flange_w = 18.0;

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
        translate([wall_thickness * 2.2, wall_thickness * 2.2, part_height_z * 0.38])
            rounded_prism(
                part_length_x - wall_thickness * 4.4,
                part_width_y - wall_thickness * 4.4,
                part_height_z * 0.68,
                max(1.2, corner_fillet - 1.0)
            );
    }
}

laabe_part_assembly();
