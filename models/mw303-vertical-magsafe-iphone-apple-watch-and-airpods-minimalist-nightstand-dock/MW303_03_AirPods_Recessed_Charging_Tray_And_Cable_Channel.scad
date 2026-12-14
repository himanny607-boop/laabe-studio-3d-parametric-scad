// ============================================================================
// MW303 -- AirPods Tray & Channel
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 128 x 78 x 24 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "128 x 78 x 24 mm";
extrude_depth_y = 78.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [128, 0], [128, 24], [114, 24], [114, 8], [76, 8], [76, 20], [52, 20], [52, 8], [14, 8], [14, 24], [0, 24]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
