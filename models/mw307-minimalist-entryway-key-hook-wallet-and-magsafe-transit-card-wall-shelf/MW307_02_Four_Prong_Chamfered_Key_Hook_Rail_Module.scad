// ============================================================================
// MW307 -- 4-Prong Key-Hook Rail
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 160 x 36 x 32 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "160 x 36 x 32 mm";
extrude_depth_y = 36.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [160, 0], [160, 32], [146, 32], [140, 12], [116, 12], [110, 28], [98, 28], [92, 12], [68, 12], [62, 28], [50, 28], [44, 12], [20, 12], [14, 32], [0, 32]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
