// ============================================================================
// MW280 -- 10-Degree Studio Monitor Acoustic Decoupling Wedge (Left)
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 280th Edition ribbed 10-degree ear-axis riser with front baffle lip and flat Z=0.0mm bed face | Dimensions: 175 x 145 x 54 mm
// ============================================================================

part_dims_label = "175 x 145 x 54 mm";
extrude_depth_y = 145.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [175, 0], [175, 22], [165, 22], [165, 16], [142, 20], [134, 28], [124, 24], [100, 28], [92, 36], [82, 32], [58, 36], [50, 44], [40, 40], [16, 45], [16, 54], [0, 54]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
