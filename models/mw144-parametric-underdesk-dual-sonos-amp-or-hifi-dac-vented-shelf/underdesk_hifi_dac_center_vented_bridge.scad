// ============================================================================
// Laabe Studio / QuanTong Master Inc — Parametric OpenSCAD Source
// Model ID   : MW144_Parametric_UnderDesk_Dual_Sonos_Amp_Or_HiFi_DAC_Vented_Shelf
// Part File  : underdesk_hifi_dac_center_vented_bridge.scad
// Part Label : Center HiFi DAC Convection Fin Bridge Plate
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x = 152.0;
part_width_y  = 84.0;
part_height_z = 22.0;
wall_thickness = 2.8;
corner_fillet  = 3.0;
tolerance_mm   = 0.25;
dac_bay_width_mm = 134.0;
convection_fin_height_mm = 3.7;

module rounded_prism(lx, ly, lz, r) {
    linear_extrude(height = lz)
        offset(r = r)
            offset(delta = -r)
                square([lx, ly], center = false);
}

module laabe_part_assembly() {
    difference() {
        rounded_prism(part_length_x, part_width_y, part_height_z, corner_fillet);
        // Parametric interior ergonomic pocket & ventilation clearance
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
