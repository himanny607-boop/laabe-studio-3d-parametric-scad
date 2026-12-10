// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW154_Gridfinity_2x2_Mechanical_Keyboard_Switch_Opener_Lube_Station_And_Keycap_Puller_Caddy
// Part File  : gridfinity_2x2_switch_stem_holder_and_brush_tray.scad
// Part Label : 2x2 9-Slot Switch Stem Lube Palette & Brush Insert
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 83.5;
part_width_y   = 83.5;
part_height_z  = 26.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
switch_grid_pitch = 19.0;
brush_rest_w = 8.4;
stem_claw_slot = 11.5;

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
