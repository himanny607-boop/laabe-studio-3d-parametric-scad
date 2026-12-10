// ============================================================================
// Laabe Studio / QuanTong Master Inc -- Parametric OpenSCAD Source
// Model ID   : MW153_Parametric_UnderDesk_Mac_Studio_Mini_M4_Pro_DualRail_Thermal_Mount
// Part File  : underdesk_mac_m4_pro_airflow_baffle_and_lock_bar.scad
// Part Label : Front Airflow Intake Baffle & Thumb-Lock Retention Bar
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x  = 212.0;
part_width_y   = 44.0;
part_height_z  = 34.0;
wall_thickness = 2.8;
corner_fillet  = 3.5;
tolerance_mm   = 0.25;
intake_louver_deg = 35.0;
lock_pin_d = 6.2;
screw_boss_d = 4.6;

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
        translate([wall_thickness * 2.2, wall_thickness * 2.2, part_height_z * 0.52])
            rounded_prism(
                part_length_x - wall_thickness * 4.4,
                part_width_y - wall_thickness * 4.4,
                part_height_z * 0.54,
                max(1.2, corner_fillet - 1.0)
            );
    }
}

laabe_part_assembly();
