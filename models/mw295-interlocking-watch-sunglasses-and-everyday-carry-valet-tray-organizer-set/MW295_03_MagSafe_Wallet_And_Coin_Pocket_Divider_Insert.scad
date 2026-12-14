// ============================================================================
// MW295 -- MagSafe & Coin Divider
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 154 x 115 x 40 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "154 x 115 x 40 mm";
extrude_depth_y = 115.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [154, 0], [154, 40], [144, 40], [144, 12], [80, 12], [80, 34], [70, 34], [70, 12], [10, 12], [10, 40], [0, 40]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
