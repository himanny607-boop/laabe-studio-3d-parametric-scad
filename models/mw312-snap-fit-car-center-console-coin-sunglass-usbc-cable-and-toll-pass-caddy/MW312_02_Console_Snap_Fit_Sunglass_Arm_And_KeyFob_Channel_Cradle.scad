// ============================================================================
// MW312 -- Sunglass & Key Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 164 x 68 x 32 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "164 x 68 x 32 mm";
extrude_depth_y = 68.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [164, 0], [164, 32], [148, 32], [148, 12], [96, 12], [96, 26], [82, 26], [82, 12], [16, 12], [16, 32], [0, 32]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
