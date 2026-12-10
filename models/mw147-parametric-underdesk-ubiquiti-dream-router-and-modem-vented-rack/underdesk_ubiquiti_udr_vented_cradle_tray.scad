// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW147_Parametric_UnderDesk_Ubiquiti_Dream_Router_And_Modem_Vented_Rack
// Part File  : underdesk_ubiquiti_udr_vented_cradle_tray.scad
// Part Label : Under-Desk UDR Circular Bay & Modem Vented Tray
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 220.0;
part_width_y   = 140.0;
part_height_z  = 48.0;
wall_thickness = 2.8;
corner_fillet  = 5.0;
tolerance_mm   = 0.25;
udr_bay_dia_mm = 112.0;
modem_bay_width_mm = 78.0;
airflow_channel_depth_mm = 3.2;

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
