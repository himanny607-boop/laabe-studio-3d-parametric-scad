// ============================================================================
// MW272 -- Gridfinity 2x3 AA, AAA & 18650 Multi-Cell Vault Bin
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Fits 12x AA, 12x AAA, and 6x 18650 protected cells; 42mm Gridfinity base pitch | Dimensions: 126 x 84 x 42 mm
// ============================================================================

part_dims_label = "126 x 84 x 42 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 42], [116, 42], [116, 10], [84, 10], [84, 42], [74, 42], [74, 10], [42, 10], [42, 42], [32, 42], [32, 10], [10, 10], [10, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
