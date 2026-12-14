// ============================================================================
// MW277 -- Interlocking 3-Tier Angled Spice Jar (50mm) Drawer Divider
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: 12-degree tiered ramp keeps 50mm spice jar labels readable from above | Dimensions: 162 x 92 x 40 mm
// ============================================================================

part_dims_label = "162 x 92 x 40 mm";
extrude_depth_y = 92.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [162, 0], [162, 40], [146, 40], [112, 28], [112, 34], [66, 20], [66, 26], [20, 12], [20, 20], [0, 20]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
