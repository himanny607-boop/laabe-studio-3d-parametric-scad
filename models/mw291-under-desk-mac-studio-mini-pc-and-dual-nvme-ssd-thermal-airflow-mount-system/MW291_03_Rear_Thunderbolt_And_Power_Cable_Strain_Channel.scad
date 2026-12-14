// ============================================================================
// MW291 -- Rear Thunderbolt & Power Cable Strain Channel
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 198 x 44 x 32 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "198 x 44 x 32 mm";
extrude_depth_y = 44.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [198, 0], [198, 32], [186, 32], [186, 8], [132, 8], [132, 24], [122, 24], [122, 8], [76, 8], [76, 24], [66, 24], [66, 8], [12, 8], [12, 32], [0, 32]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
