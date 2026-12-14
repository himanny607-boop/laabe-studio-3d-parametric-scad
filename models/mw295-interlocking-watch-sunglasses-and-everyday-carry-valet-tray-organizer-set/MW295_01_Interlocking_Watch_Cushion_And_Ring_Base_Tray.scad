// ============================================================================
// MW295 -- Watch & Ring Base Tray
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 192 x 115 x 36 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "192 x 115 x 36 mm";
extrude_depth_y = 115.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [192, 0], [192, 36], [180, 36], [180, 10], [102, 10], [102, 30], [90, 30], [90, 10], [12, 10], [12, 36], [0, 36]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
