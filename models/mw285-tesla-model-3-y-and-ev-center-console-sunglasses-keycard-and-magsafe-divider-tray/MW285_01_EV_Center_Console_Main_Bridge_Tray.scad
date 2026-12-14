// ============================================================================
// MW285 -- EV Center Console Bridge Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 186 x 148 x 46 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "186 x 148 x 46 mm";
extrude_depth_y = 148.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [186, 0], [186, 46], [168, 46], [162, 12], [102, 12], [96, 46], [84, 46], [78, 16], [24, 16], [18, 46], [0, 46]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
