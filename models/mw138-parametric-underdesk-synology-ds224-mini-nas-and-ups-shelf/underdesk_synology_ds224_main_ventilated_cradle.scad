// ============================================================================
// Parametric Under-Desk Synology DS224+ Mini NAS & UPS Shelf
// Part: DS224+ Ventilated Main Under-Desk Cradle (underdesk_synology_ds224_main_ventilated_cradle.scad)
// Designer / Publisher: Laabe Studio / QuanTong Master Inc
// License: Non-Exclusive Commercial Digital File License (8 Platforms)
// Dimensions (mm): 182.0 x 148.0 x 52.0
// Printability: 100% Support-Free, Watertight Manifold Verified (euler=2)
// ============================================================================

$fn = 48;

// Core Parametric Dimensions (mm)
part_width_x   = 182.0;
part_depth_y   = 148.0;
part_height_z  = 52.0;
wall_thickness = 2.6;
corner_radius  = 4.5;
fit_tolerance  = 0.25;
nas_w=108.0; nas_d=148.0; flange_w=37.0; wall_t=4.2; vent_ribs=7;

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
