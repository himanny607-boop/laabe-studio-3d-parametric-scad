// ============================================================================
// MW319 -- Sewing Thread Spool Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 180 x 120 x 56 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "180 x 120 x 56 mm";
extrude_depth_y = 120.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [180, 0], [180, 56], [168, 56], [168, 14], [124, 14], [124, 48], [114, 48], [114, 14], [66, 14], [66, 48], [56, 48], [56, 14], [12, 14], [12, 56], [0, 56]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
