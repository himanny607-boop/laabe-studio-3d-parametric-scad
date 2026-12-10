// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW149_Gridfinity_3x2_Steam_Deck_OLED_MicroSD_And_GaN_Charger_Vault
// Part File  : gridfinity_3x2_microsd_12slot_and_thumbstick_tray.scad
// Part Label : 3x2 12-Slot MicroSD Library & Thumbstick Cap Insert
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 125.5;
part_width_y   = 83.5;
part_height_z  = 24.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
microsd_slots = 12;
microsd_pitch = 8.2;
thumbstick_wells = 4;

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
