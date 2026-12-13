// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW156_Parametric_UnderDesk_CalDigit_TS4_Thunderbolt_5_Dock_And_Dual_NVMe_Enclosure_Rack
// Part File  : underdesk_tb5_power_brick_cable_comb_retainer.scad
// Part Label : Rear Thunderbolt 5 & 230W Power Strain-Relief Cable Comb
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 148.0;
part_width_y   = 42.0;
part_height_z  = 26.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
tb5_cable_slot_w = 6.8;
dc_barrel_relief_d = 11.4;
comb_pitch = 14.5;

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
        translate([wall_thickness * 2.2, wall_thickness * 2.2, part_height_z * 0.60])
            rounded_prism(
                part_length_x - wall_thickness * 4.4,
                part_width_y - wall_thickness * 4.4,
                part_height_z * 0.46,
                max(1.2, corner_fillet - 1.0)
            );
    }
}

laabe_part_assembly();
