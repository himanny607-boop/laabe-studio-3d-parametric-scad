// ============================================================================
// MW322 -- Magnetic Notepad & Clip Body
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 176 x 116 x 38 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "176 x 116 x 38 mm";
extrude_depth_y = 116.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [176, 0], [176, 38], [164, 38], [164, 10], [122, 10], [122, 32], [114, 32], [114, 10], [62, 10], [62, 32], [54, 32], [54, 10], [12, 10], [12, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
