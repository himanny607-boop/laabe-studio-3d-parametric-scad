// ============================================================================
// MW263 -- Snap-In Dual Sunglasses & Toll Card Divider
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Zero-support dual eyewear bridge + card slot | Dimensions: 142 x 36 x 28 mm
// ============================================================================

part_dims_label = "142 x 36 x 28 mm";
extrude_depth_y = 36.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [142, 0], [142, 28], [130, 28], [130, 8], [76, 8], [76, 24], [66, 24], [66, 8], [12, 8], [12, 28], [0, 28]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
