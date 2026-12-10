// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW147_Parametric_UnderDesk_Ubiquiti_Dream_Router_And_Modem_Vented_Rack
// Part File  : underdesk_modem_airflow_riser_insert.scad
// Part Label : Passive Convection Heatsink Riser Grid
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 212.0;
part_width_y   = 132.0;
part_height_z  = 24.0;
wall_thickness = 2.8;
corner_fillet  = 4.0;
tolerance_mm   = 0.25;
cooling_fin_pitch_mm = 13.0;
riser_clearance_mm = 11.5;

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
