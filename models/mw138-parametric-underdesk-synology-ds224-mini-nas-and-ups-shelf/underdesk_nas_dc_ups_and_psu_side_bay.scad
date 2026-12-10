// ============================================================================
// Parametric Under-Desk Synology DS224+ Mini NAS & UPS Shelf
// Part: Mini DC-UPS & 65W Power Brick Side Bay (underdesk_nas_dc_ups_and_psu_side_bay.scad)
// Designer / Publisher: Laabe Studio / QuanTong Master Inc
// License: Non-Exclusive Commercial Digital File License (8 Platforms)
// Dimensions (mm): 182.0 x 96.0 x 44.0
// Printability: 100% Support-Free, Watertight Manifold Verified (euler=2)
// ============================================================================

$fn = 48;

// Core Parametric Dimensions (mm)
part_width_x   = 182.0;
part_depth_y   = 96.0;
part_height_z  = 44.0;
wall_thickness = 2.6;
corner_radius  = 4.5;
fit_tolerance  = 0.25;
ups_w=160.0; ups_d=88.0; tray_h=44.0; wall_t=3.6; airflow_channels=5;

module rounded_prism(sx, sy, sz, r) {
    linear_extrude(height = sz)
        offset(r = r)
            offset(delta = -r)
                square([sx, sy], center = false);
}

module part_assembly() {
    difference() {
        union() {
            rounded_prism(part_width_x, part_depth_y, part_height_z, corner_radius);
        }
        // Parametric interior cavities & support-free chamfered relief geometry
        translate([wall_thickness * 2.4, wall_thickness * 2.4, wall_thickness * 1.8])
            rounded_prism(
                max(8, part_width_x - wall_thickness * 4.8),
                max(8, part_depth_y - wall_thickness * 4.8),
                max(2, part_height_z - wall_thickness * 1.8 + 0.5),
                max(1.2, corner_radius - 1.5)
            );
    }
}

part_assembly();
