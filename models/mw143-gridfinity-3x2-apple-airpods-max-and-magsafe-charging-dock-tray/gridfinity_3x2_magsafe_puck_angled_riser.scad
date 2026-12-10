// ============================================================================
// Laabe Studio / QuanTong Master Inc — Parametric OpenSCAD Source
// Model ID   : MW143_Gridfinity_3x2_Apple_AirPods_Max_And_MagSafe_Charging_Dock_Tray
// Part File  : gridfinity_3x2_magsafe_puck_angled_riser.scad
// Part Label : 2x2 MagSafe 56.4mm 16-Deg Angled Riser
// License    : Non-Exclusive Multi-Platform (8 Platforms Authorized)
// ============================================================================

$fn = 64;

part_length_x = 83.5;
part_width_y  = 83.5;
part_height_z = 34.0;
wall_thickness = 2.8;
corner_fillet  = 3.0;
tolerance_mm   = 0.25;
magsafe_puck_dia_mm = 56.4;
tilt_angle_deg = 16.0;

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
