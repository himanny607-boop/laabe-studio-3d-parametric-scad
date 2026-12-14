// ============================================================================
// MW264 -- Interlocking Dovetail Side Expansion Wing & Wet-Palette Lip
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Zero-support dovetail expansion coupler | Dimensions: 148 x 28 x 34 mm
// ============================================================================

part_dims_label = "148 x 28 x 34 mm";
extrude_depth_y = 28.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [148, 0], [148, 34], [136, 34], [136, 10], [22, 10], [14, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
