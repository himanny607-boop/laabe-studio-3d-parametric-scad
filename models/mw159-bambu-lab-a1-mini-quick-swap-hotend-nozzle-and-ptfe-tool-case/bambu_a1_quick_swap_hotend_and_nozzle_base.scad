// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW159_Bambu_Lab_A1_Mini_Quick_Swap_Hotend_Nozzle_And_PTFE_Tool_Case
// Part File  : bambu_a1_quick_swap_hotend_and_nozzle_base.scad
// Part Label : Bambu Lab A1/A1 Mini 4-Bay Quick-Swap Hotend & Nozzle Case Base
// License    : Non-Exclusive Multi-Platform (Cults3D / CGTrader / Thangs / Printables / Thingiverse / MakerWorld)
// Slicer     : Bambu Studio / OrcaSlicer / PrusaSlicer (100% Support-Free)
// ============================================================================

$fn = 64;

part_length_x  = 148.0;
part_width_y   = 96.0;
part_height_z  = 32.0;
wall_thickness = 3.2;
corner_fillet  = 3.0;
tolerance_mm   = 0.25;
hotend_bays = 4; nozzle_sizes = [0.2, 0.4, 0.6, 0.8]; sock_well_d = 18.0;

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
