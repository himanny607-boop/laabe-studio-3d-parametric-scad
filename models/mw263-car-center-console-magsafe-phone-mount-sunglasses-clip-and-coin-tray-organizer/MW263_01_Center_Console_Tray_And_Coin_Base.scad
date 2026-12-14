// ============================================================================
// MW263 -- Car Center Console Coin & Key Well Tray Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Non-slip stepped console tray + coin/fob bay | Dimensions: 216 x 118 x 38 mm
// ============================================================================

part_dims_label = "216 x 118 x 38 mm";
extrude_depth_y = 118.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [216, 0], [216, 38], [206, 38], [206, 10], [116, 10], [116, 28], [104, 28], [104, 10], [10, 10], [10, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
