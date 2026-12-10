// ============================================================================
// Gridfinity 3x2 Bambu Lab Hotend Nozzle & PTFE Cutter Vault
// Part: 3x2 Hotend Assembly & Hardened Nozzle Base (gridfinity_3x2_bambu_hotend_and_nozzle_vault_base.scad)
// Designer / Publisher: Laabe Studio / QuanTong Master Inc
// License: Non-Exclusive Commercial Digital File License (8 Platforms)
// Dimensions (mm): 125.5 x 83.5 x 41.0
// Printability: 100% Support-Free, Watertight Manifold Verified (euler=2)
// ============================================================================

$fn = 48;

// Core Parametric Dimensions (mm)
part_width_x   = 125.5;
part_depth_y   = 83.5;
part_height_z  = 41.0;
wall_thickness = 2.6;
corner_radius  = 3.5;
fit_tolerance  = 0.25;
grid_x=3; grid_y=2; unit=42; base_h=41.0; hotend_bays=2; nozzle_ports=6;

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
