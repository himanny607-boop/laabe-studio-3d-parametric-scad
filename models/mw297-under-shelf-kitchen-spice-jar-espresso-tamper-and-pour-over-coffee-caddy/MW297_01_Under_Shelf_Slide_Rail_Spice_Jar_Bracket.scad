// ============================================================================
// MW297 -- Under-Shelf Spice Jar Bracket
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 186 x 138 x 42 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "186 x 138 x 42 mm";
extrude_depth_y = 138.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [186, 0], [186, 42], [172, 42], [172, 12], [120, 12], [120, 32], [108, 32], [108, 12], [64, 12], [64, 32], [52, 32], [52, 12], [14, 12], [14, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
