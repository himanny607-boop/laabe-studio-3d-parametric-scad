// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW146_Gridfinity_3x2_Meta_Quest_3_Controllers_And_Battery_Dock_Tray
// Part File  : gridfinity_3x2_aa_battery_and_usbc_dock_insert.scad
// Part Label : 3x2 4-Cell AA Battery & USB-C Dock Insert
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 125.5;
part_width_y   = 83.5;
part_height_z  = 28.0;
wall_thickness = 2.8;
corner_fillet  = 4.0;
tolerance_mm   = 0.25;
aa_cell_slots = 4;
aa_cell_dia_mm = 15.0;
usbc_channel_width_mm = 14.5;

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
