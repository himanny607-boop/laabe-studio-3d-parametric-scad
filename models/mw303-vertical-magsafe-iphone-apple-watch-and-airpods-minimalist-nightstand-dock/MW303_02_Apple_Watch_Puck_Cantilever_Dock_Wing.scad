// ============================================================================
// MW303 -- Watch Puck Dock Wing
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 112 x 74 x 38 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "112 x 74 x 38 mm";
extrude_depth_y = 74.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [112, 0], [112, 38], [98, 38], [98, 12], [66, 12], [66, 30], [46, 30], [46, 12], [14, 12], [14, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
