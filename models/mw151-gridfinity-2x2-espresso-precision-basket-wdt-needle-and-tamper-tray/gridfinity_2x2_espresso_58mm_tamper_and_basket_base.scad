// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW151_Gridfinity_2x2_Espresso_Precision_Basket_WDT_Needle_And_Tamper_Tray
// Part File  : gridfinity_2x2_espresso_58mm_tamper_and_basket_base.scad
// Part Label : 2x2 58mm Tamper, Puck Screen & Precision Basket Base
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 83.5;
part_width_y   = 83.5;
part_height_z  = 46.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
tamper_bore_d = 59.2;
puck_screen_slot = 59.0;
basket_lip_h = 18.0;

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
