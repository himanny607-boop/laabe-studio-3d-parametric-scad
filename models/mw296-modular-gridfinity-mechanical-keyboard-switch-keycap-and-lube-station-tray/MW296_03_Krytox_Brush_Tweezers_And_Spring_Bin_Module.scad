// ============================================================================
// MW296 -- Krytox Brush & Spring Bin
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 126 x 84 x 38 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "126 x 84 x 38 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 38], [114, 38], [114, 12], [68, 12], [68, 30], [58, 30], [58, 12], [12, 12], [12, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
