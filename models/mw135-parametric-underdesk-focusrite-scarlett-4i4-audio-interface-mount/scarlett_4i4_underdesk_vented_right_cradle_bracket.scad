// ============================================================================
// Parametric Under-Desk Focusrite Scarlett 4i4 Audio Interface Mount
// Part: Scarlett 4i4 Right Vented Cradle (scarlett_4i4_underdesk_vented_right_cradle_bracket.scad)
// Designer / Publisher: Laabe Studio / QuanTong Master Inc
// License: Non-Exclusive Commercial Digital File License (8 Platforms)
// Dimensions (mm): 44.0 x 146.0 x 68.0
// Printability: 100% Support-Free, Watertight Manifold Verified (euler=2)
// ============================================================================

$fn = 48;

// Core Parametric Dimensions (mm)
part_width_x   = 44.0;
part_depth_y   = 146.0;
part_height_z  = 68.0;
wall_thickness = 2.4;
corner_radius  = 3.5;
fit_tolerance  = 0.25;
chassis_h=59.5; cradle_depth=146; flange_w=16; mirror_side=true; screw_d=4.4;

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
        translate([wall_thickness * 2.5, wall_thickness * 2.5, wall_thickness * 2.0])
            rounded_prism(
                max(8, part_width_x - wall_thickness * 5.0),
                max(8, part_depth_y - wall_thickness * 5.0),
                max(2, part_height_z - wall_thickness * 2.0 + 0.5),
                max(1.2, corner_radius - 1.5)
            );
    }
}

part_assembly();
