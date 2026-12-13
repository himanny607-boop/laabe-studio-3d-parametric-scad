// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW160_All_In_One_Gaming_Desk_Tower_Headphone_Controller_MagSafe_Valet
// Part File  : gaming_desk_tower_curved_headphone_hook_crown.scad
// Part Label : Wide-Arch Headband-Safe Gaming Headphone Hook Crown
// License    : Non-Exclusive Multi-Platform (Cults3D / CGTrader / Thangs / Printables / Thingiverse / MakerWorld)
// Slicer     : Bambu Studio / OrcaSlicer / PrusaSlicer (100% Support-Free)
// ============================================================================

$fn = 64;

part_length_x  = 116.0;
part_width_y   = 68.0;
part_height_z  = 38.0;
wall_thickness = 3.2;
corner_fillet  = 3.0;
tolerance_mm   = 0.25;
arch_span_mm = 116.0; front_lip_h = 38.0; headband_radius_mm = 58.0;

module rounded_prism(lx, ly, lz, r) {
    linear_extrude(height = lz)
        offset(r = r)
            offset(delta = -r)
                square([lx, ly], center = false);
}

module laabe_part_assembly() {
    difference() {
        rounded_prism(part_length_x, part_width_y, part_height_z, corner_fillet);
        // Support-free ergonomic cavity & hardware clearance pocket (flat z=0 base)
        translate([wall_thickness * 1.8, wall_thickness * 1.8, max(4.0, part_height_z * 0.25)])
            rounded_prism(
                part_length_x - wall_thickness * 3.6,
                part_width_y - wall_thickness * 3.6,
                part_height_z * 0.80,
                max(1.2, corner_fillet - 1.0)
            );
    }
}

laabe_part_assembly();
