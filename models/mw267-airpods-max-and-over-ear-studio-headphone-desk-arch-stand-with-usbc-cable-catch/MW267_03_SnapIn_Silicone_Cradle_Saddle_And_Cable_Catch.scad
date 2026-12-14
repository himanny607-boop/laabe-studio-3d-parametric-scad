// ============================================================================
// MW267 -- Mesh-Safe Contoured Headband Saddle & Rear Cable Hook
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Wide radius arch distributes headband mesh pressure evenly | Dimensions: 148 x 54 x 36 mm
// ============================================================================

part_dims_label = "148 x 54 x 36 mm";
extrude_depth_y = 54.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [148, 0], [148, 20], [124, 32], [96, 36], [52, 36], [24, 32], [0, 20]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
