// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW156_Parametric_UnderDesk_CalDigit_TS4_Thunderbolt_5_Dock_And_Dual_NVMe_Enclosure_Rack
// Part File  : underdesk_dual_nvme_heatsink_bay_insert.scad
// Part Label : Dual USB4 / TB5 NVMe Heatsink Enclosure Airflow Bay
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 154.0;
part_width_y   = 76.0;
part_height_z  = 36.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
nvme_enclosure_w = 50.8;
nvme_bay_gap = 8.0;
fin_airflow_pitch = 4.5;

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
