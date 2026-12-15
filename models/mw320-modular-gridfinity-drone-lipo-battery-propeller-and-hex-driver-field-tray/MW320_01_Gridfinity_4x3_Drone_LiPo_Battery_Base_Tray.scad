// ============================================================================
// MW320 -- Gridfinity Drone LiPo Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 168 x 126 x 42 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "168 x 126 x 42 mm";
extrude_depth_y = 126.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 42], [156, 42], [156, 10], [116, 10], [116, 36], [108, 36], [108, 10], [60, 10], [60, 36], [52, 36], [52, 10], [12, 10], [12, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
