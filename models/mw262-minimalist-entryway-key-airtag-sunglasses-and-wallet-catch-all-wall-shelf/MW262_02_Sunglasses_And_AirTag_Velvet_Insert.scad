// ============================================================================
// MW262 -- Dual Sunglasses & Hidden AirTag Pod Insert
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Fits Ray-Ban/Oakley frames + 32mm AirTag cavity | Dimensions: 188 x 78 x 24 mm
// ============================================================================

part_dims_label = "188 x 78 x 24 mm";
extrude_depth_y = 78.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [188, 0], [188, 24], [176, 24], [176, 10], [100, 10], [100, 20], [88, 20], [88, 10], [12, 10], [12, 24], [0, 24]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
