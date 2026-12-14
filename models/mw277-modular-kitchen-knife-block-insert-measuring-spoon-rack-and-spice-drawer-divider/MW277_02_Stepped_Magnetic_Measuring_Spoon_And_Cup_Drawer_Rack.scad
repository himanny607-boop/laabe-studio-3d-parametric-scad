// ============================================================================
// MW277 -- Stepped Measuring Spoon & Nesting Cup Drawer Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Graduated 3-step shelf aligns nested spoons & cup handles horizontally | Dimensions: 138 x 78 x 36 mm
// ============================================================================

part_dims_label = "138 x 78 x 36 mm";
extrude_depth_y = 78.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [138, 0], [138, 36], [112, 36], [112, 26], [82, 26], [82, 18], [50, 18], [50, 12], [18, 12], [18, 22], [0, 22]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
