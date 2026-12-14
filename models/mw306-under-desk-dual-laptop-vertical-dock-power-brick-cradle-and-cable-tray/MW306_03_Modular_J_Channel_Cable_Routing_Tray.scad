// ============================================================================
// MW306 -- J-Channel Cable Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 180 x 56 x 40 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "180 x 56 x 40 mm";
extrude_depth_y = 56.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [180, 0], [180, 32], [168, 32], [168, 10], [102, 10], [102, 26], [90, 26], [90, 10], [12, 10], [12, 40], [0, 40]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
