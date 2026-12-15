// ============================================================================
// MW324 -- Ring-Light Clip Bracket
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 134 x 72 x 44 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "134 x 72 x 44 mm";
extrude_depth_y = 72.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [134, 0], [134, 44], [120, 44], [120, 12], [74, 12], [74, 38], [60, 38], [60, 12], [14, 12], [14, 44], [0, 44]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
