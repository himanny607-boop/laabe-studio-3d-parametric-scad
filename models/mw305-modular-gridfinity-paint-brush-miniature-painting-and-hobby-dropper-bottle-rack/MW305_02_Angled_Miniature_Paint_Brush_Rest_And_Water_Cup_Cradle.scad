// ============================================================================
// MW305 -- Brush Rest & Cup Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 126 x 42 x 36 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "126 x 42 x 36 mm";
extrude_depth_y = 42.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 36], [114, 36], [114, 12], [90, 12], [90, 30], [78, 30], [78, 18], [64, 18], [64, 30], [52, 30], [52, 18], [38, 18], [38, 30], [26, 30], [26, 12], [12, 12], [12, 36], [0, 36]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
