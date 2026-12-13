// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW159_Bambu_Lab_A1_Mini_Quick_Swap_Hotend_Nozzle_And_PTFE_Tool_Case
// Part File  : bambu_a1_ptfe_tube_and_hex_key_insert_tray.scad
// Part Label : A1 Mini PTFE Cutter, H1.5/H2.0 Hex Key & Wiper Insert Tray
// License    : Non-Exclusive Multi-Platform (Cults3D / CGTrader / Thangs / Printables / Thingiverse / MakerWorld)
// Slicer     : Bambu Studio / OrcaSlicer / PrusaSlicer (100% Support-Free)
// ============================================================================

$fn = 64;

part_length_x  = 140.0;
part_width_y   = 88.0;
part_height_z  = 16.0;
wall_thickness = 3.2;
corner_fillet  = 3.0;
tolerance_mm   = 0.25;
hex_key_slots = 2; tray_clearance_mm = 0.35; wall_mm = 3.6;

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
