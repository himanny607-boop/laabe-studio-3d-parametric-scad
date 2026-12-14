// ============================================================================
// MW285 -- MagSafe Puck & Cable Divider
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 92 x 92 x 32 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "92 x 92 x 32 mm";
extrude_depth_y = 92.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [92, 0], [92, 32], [76, 32], [72, 10], [20, 10], [16, 32], [0, 32]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
