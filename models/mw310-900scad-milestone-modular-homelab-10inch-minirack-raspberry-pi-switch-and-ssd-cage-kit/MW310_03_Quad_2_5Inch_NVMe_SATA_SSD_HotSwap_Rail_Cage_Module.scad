// ============================================================================
// MW310 -- Quad SSD Cage
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 164 x 108 x 42 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "164 x 108 x 42 mm";
extrude_depth_y = 108.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [164, 0], [164, 42], [154, 42], [154, 12], [122, 12], [122, 42], [112, 42], [112, 12], [86, 12], [86, 42], [78, 42], [78, 12], [52, 12], [52, 42], [42, 42], [42, 12], [10, 12], [10, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
