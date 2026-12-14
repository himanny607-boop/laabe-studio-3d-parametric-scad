// ============================================================================
// MW302 -- 2x4 Knife & Scalpel Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 168 x 84 x 28 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "168 x 84 x 28 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 28], [154, 28], [154, 10], [116, 10], [116, 24], [102, 24], [102, 10], [66, 10], [66, 24], [52, 24], [52, 10], [14, 10], [14, 28], [0, 28]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
