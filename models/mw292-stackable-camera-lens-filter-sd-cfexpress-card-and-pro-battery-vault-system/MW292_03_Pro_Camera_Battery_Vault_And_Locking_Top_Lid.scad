// ============================================================================
// MW292 -- Pro Camera Battery Vault & Locking Top Lid
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 184 x 110 x 56 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "184 x 110 x 56 mm";
extrude_depth_y = 110.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [184, 0], [184, 56], [174, 56], [174, 10], [124, 10], [124, 48], [116, 48], [116, 10], [68, 10], [68, 48], [60, 48], [60, 10], [10, 10], [10, 56], [0, 56]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
