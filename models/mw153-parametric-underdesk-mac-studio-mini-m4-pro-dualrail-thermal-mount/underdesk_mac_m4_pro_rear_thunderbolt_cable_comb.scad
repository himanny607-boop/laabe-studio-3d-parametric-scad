// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW153_Parametric_UnderDesk_Mac_Studio_Mini_M4_Pro_DualRail_Thermal_Mount
// Part File  : underdesk_mac_m4_pro_rear_thunderbolt_cable_comb.scad
// Part Label : Rear Thunderbolt 5 & AC Power Strain-Relief Cable Comb
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 196.0;
part_width_y   = 38.0;
part_height_z  = 28.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
tb5_slot_w = 7.4;
ac_cord_slot_w = 9.2;
comb_pitch = 16.0;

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
        translate([wall_thickness * 2.2, wall_thickness * 2.2, part_height_z * 0.58])
            rounded_prism(
                part_length_x - wall_thickness * 4.4,
                part_width_y - wall_thickness * 4.4,
                part_height_z * 0.48,
                max(1.2, corner_fillet - 1.0)
            );
    }
}

laabe_part_assembly();
