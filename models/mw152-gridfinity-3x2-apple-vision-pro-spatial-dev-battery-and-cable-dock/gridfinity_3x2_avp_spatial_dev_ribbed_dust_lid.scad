// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW152_Gridfinity_3x2_Apple_Vision_Pro_Spatial_Dev_Battery_And_Cable_Dock
// Part File  : gridfinity_3x2_avp_spatial_dev_ribbed_dust_lid.scad
// Part Label : 3x2 Spatial Dev Knurled Stacking Dust Cover Lid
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
        translate([wall_thickness * 2.2, wall_thickness * 2.2, part_height_z * 0.66])
            rounded_prism(
                part_length_x - wall_thickness * 4.4,
                part_width_y - wall_thickness * 4.4,
                part_height_z * 0.40,
                max(1.2, corner_fillet - 1.0)
            );
    }
}

laabe_part_assembly();
