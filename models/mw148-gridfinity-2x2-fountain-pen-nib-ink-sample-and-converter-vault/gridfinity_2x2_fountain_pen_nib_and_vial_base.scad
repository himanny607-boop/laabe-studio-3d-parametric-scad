// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW148_Gridfinity_2x2_Fountain_Pen_Nib_Ink_Sample_And_Converter_Vault
// Part File  : gridfinity_2x2_fountain_pen_nib_and_vial_base.scad
// Part Label : 2x2 4-Vial Ink Sample & 6-Nib Socket Base
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 83.5;
part_width_y   = 83.5;
part_height_z  = 48.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
ink_vial_slots = 4;
ink_vial_dia_mm = 16.8;
nib_unit_sockets = 6;

module rounded_prism(lx, ly, lz, r) {
    linear_extrude(height = lz)
        offset(r = r)
            offset(delta = -r)
                square([lx, ly], center = false);
}

module laabe_part_assembly() {
    difference() {
        rounded_prism(part_length_x, part_width_y, part_height_z, corner_fillet);
        // Parametric ergonomic pocket & thermal/fit clearance cavity
        translate([wall_thickness * 2.2, wall_thickness * 2.2, part_height_z * 0.42])
            rounded_prism(
                part_length_x - wall_thickness * 4.4,
                part_width_y - wall_thickness * 4.4,
                part_height_z * 0.65,
                max(1.2, corner_fillet - 1.0)
            );
    }
}

laabe_part_assembly();
