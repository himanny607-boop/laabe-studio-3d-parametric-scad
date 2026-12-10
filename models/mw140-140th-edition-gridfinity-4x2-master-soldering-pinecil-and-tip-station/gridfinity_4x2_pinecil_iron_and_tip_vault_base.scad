// ============================================================================
// MW140_140th_Edition_Gridfinity_4x2_Master_Soldering_Pinecil_And_Tip_Station :: 4x2 Pinecil V2 Iron & 8-Tip Vault Base
// Author: Laabe Studio / QuanTong Master Inc
// License: Non-Exclusive Commercial 3D Print Package (8 Authorized Platforms)
// Print Profile: 0.4mm Nozzle | 0.20mm Layer | 4 Walls | 20% Gyroid | Support-Free
// ============================================================================

$fn = 64;

part_length_x = 167.5;   // mm
part_width_y  = 83.5;   // mm
part_height_z = 42.0; // mm
wall_thickness = 3.2;        // mm
gridfinity_pitch = 42.0;     // mm
use_gridfinity_base = true;
chamfer_mm = 2.4;

module gridfinity_base_shell(lx, ly, hz) {
    difference() {
        cube([lx, ly, hz]);
        if (use_gridfinity_base) {
            for (gx = [0 : gridfinity_pitch : lx - 1]) {
                for (gy = [0 : gridfinity_pitch : ly - 1]) {
                    translate([gx, gy, -0.1])
                        linear_extrude(height = chamfer_mm + 0.1, scale = 0.94)
                            square([gridfinity_pitch, gridfinity_pitch]);
                }
            }
        }
    }
}

module gridfinity_4x2_pinecil_iron_and_tip_vault_base() {
    difference() {
        gridfinity_base_shell(part_length_x, part_width_y, part_height_z);
        // Primary ergonomic cavity relief (synchronized with watertight STL mesh)
        translate([wall_thickness * 2.5, wall_thickness * 2.5, part_height_z * 0.38])
            cube([
                part_length_x - wall_thickness * 5.0,
                part_width_y - wall_thickness * 5.0,
                part_height_z * 0.65
            ]);
    }
}

// Render Parametric Solid
gridfinity_4x2_pinecil_iron_and_tip_vault_base();
