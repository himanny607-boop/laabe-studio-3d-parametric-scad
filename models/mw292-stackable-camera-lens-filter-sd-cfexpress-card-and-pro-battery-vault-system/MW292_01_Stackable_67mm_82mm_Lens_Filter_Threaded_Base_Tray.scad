// ============================================================================
// MW292 -- Stackable 67mm-82mm Lens Filter Base Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 184 x 110 x 38 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "184 x 110 x 38 mm";
extrude_depth_y = 110.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [184, 0], [184, 38], [174, 38], [174, 10], [96, 10], [96, 32], [88, 32], [88, 10], [10, 10], [10, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
