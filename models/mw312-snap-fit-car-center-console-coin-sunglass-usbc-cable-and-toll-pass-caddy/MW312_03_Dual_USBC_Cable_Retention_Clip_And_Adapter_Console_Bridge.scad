// ============================================================================
// MW312 -- Dual USB-C Bridge
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 110 x 54 x 24 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "110 x 54 x 24 mm";
extrude_depth_y = 54.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [110, 0], [110, 24], [96, 24], [96, 10], [72, 10], [72, 20], [38, 20], [38, 10], [14, 10], [14, 24], [0, 24]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
