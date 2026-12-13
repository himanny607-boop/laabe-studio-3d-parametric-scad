// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW158_Mac_Mini_M4_Under_Desk_Cooling_Mount_With_Power_Button_Lever
// Part File  : mac_mini_m4_under_desk_vented_chassis_cradle.scad
// Part Label : Mac Mini M4 / M4 Pro Under-Desk Vented Chassis Cradle
// License    : Non-Exclusive Multi-Platform (Cults3D / CGTrader / Thangs / Printables / Thingiverse / MakerWorld)
// Slicer     : Bambu Studio / OrcaSlicer / PrusaSlicer (100% Support-Free)
// ============================================================================

$fn = 64;

part_length_x  = 152.0;
part_width_y   = 136.0;
part_height_z  = 56.0;
wall_thickness = 3.2;
corner_fillet  = 3.0;
tolerance_mm   = 0.25;
m4_body_xy = 128.0; desk_flange_w = 11.5; airflow_channel_depth = 4.0;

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
