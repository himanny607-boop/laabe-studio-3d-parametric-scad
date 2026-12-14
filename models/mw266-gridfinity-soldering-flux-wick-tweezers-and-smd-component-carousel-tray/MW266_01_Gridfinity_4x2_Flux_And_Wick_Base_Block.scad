// ============================================================================
// MW266 -- Gridfinity 4x2 Flux Syringe & Desoldering Wick Base Block
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Fits standard 4x2 Gridfinity 42mm pitch + 10cc flux syringe & wick reels | Dimensions: 168 x 84 x 42 mm
// ============================================================================

part_dims_label = "168 x 84 x 42 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [168, 0], [168, 42], [154, 42], [154, 14], [116, 14], [116, 36], [104, 36], [104, 14], [64, 14], [64, 36], [52, 36], [52, 14], [14, 14], [14, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
