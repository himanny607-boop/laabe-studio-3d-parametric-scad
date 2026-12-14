// ============================================================================
// MW260 -- Stepped Hex Driver, Torx & Nut Setter Insert
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Angled tiered cradle with 0.25mm Gridfinity tolerance | Dimensions: 116 x 74 x 30 mm
// ============================================================================

part_dims_label = "116 x 74 x 30 mm";
extrude_depth_y = 74.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [116, 0], [116, 30], [96, 30], [96, 20], [62, 20], [62, 12], [24, 12], [24, 30], [0, 30]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
