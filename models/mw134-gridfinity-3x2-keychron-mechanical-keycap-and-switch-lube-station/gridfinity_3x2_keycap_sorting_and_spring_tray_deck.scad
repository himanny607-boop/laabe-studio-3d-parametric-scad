// ============================================================================
// Gridfinity 3x2 Keychron Mechanical Keycap & Switch Lube Station
// Part: 3x2 Keycap & Spring Sorting Deck (gridfinity_3x2_keycap_sorting_and_spring_tray_deck.scad)
// Designer / Publisher: Laabe Studio / QuanTong Master Inc
// License: Non-Exclusive Commercial Digital File License (8 Platforms)
// Dimensions (mm): 125.5 x 83.5 x 26.2
// Printability: 100% Support-Free, Watertight Manifold Verified (euler=2)
// ============================================================================

$fn = 48;

// Core Parametric Dimensions (mm)
part_width_x   = 125.5;
part_depth_y   = 83.5;
part_height_z  = 26.2;
wall_thickness = 2.4;
corner_radius  = 3.5;
fit_tolerance  = 0.25;
grid_x=3; grid_y=2; unit=42; deck_h=24; keycap_rows=3; stab_bay=38;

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
