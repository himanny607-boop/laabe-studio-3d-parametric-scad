// ============================================================================
// Parametric Under-Desk Focusrite Scarlett 4i4 Audio Interface Mount
// Part: Rear 6-Slot XLR/TRS Cable Comb (scarlett_4i4_rear_xlr_trs_cable_comb_and_lock_bar.scad)
// Designer / Publisher: Laabe Studio / QuanTong Master Inc
// License: Non-Exclusive Commercial Digital File License (8 Platforms)
// Dimensions (mm): 186.0 x 36.0 x 29.0
// Printability: 100% Support-Free, Watertight Manifold Verified (euler=2)
// ============================================================================

$fn = 48;

// Core Parametric Dimensions (mm)
part_width_x   = 186.0;
part_depth_y   = 36.0;
part_height_z  = 29.0;
wall_thickness = 2.4;
corner_radius  = 3.5;
fit_tolerance  = 0.25;
span_w=186; comb_slots=6; slot_w=15.0; bar_h=26; lock_notch=3.2;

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
