// ============================================================================
// MW317 -- Bike Multi-Tool & Chain-Breaker Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 168 x 126 x 42 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "168 x 126 x 42 mm";
extrude_depth_y = 126.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 42], [156, 42], [156, 12], [88, 12], [88, 42], [80, 42], [80, 12], [12, 12], [12, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
