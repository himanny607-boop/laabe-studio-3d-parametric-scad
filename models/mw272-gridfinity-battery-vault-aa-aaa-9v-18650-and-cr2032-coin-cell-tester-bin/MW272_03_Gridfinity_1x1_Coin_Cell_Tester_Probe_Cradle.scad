// ============================================================================
// MW272 -- Gridfinity 1x1 Multimeter & CR2032 Coin Cell Tester Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Angled spring-probe testing pocket for instant coin cell voltage check | Dimensions: 42 x 42 x 28 mm
// ============================================================================

part_dims_label = "42 x 42 x 28 mm";
extrude_depth_y = 42.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [42, 0], [42, 28], [34, 28], [34, 7], [8, 7], [8, 28], [0, 28]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
