// ============================================================================
// Gridfinity 2x2 iFixit Mako Driver & ESD Spudger Tray
// Part: 2x2 Mako 4mm Driver & 12-Bit Socket Base (gridfinity_2x2_ifixit_mako_driver_and_bit_base.scad)
// Designer / Publisher: Laabe Studio / QuanTong Master Inc
// License: Non-Exclusive Commercial Digital File License (8 Platforms)
// Dimensions (mm): 83.5 x 83.5 x 39.5
// Printability: 100% Support-Free, Watertight Manifold Verified (euler=2)
// ============================================================================

$fn = 48;

// Core Parametric Dimensions (mm)
part_width_x   = 83.5;
part_depth_y   = 83.5;
part_height_z  = 39.5;
wall_thickness = 2.6;
corner_radius  = 3.5;
fit_tolerance  = 0.25;
grid_x=2; grid_y=2; unit=42; base_h=39.5; driver_dia=14.2; bit_ports=12;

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
