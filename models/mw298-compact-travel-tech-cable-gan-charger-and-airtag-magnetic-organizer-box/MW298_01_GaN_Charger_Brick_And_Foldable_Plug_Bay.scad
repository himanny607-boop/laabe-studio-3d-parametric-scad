// ============================================================================
// MW298 -- GaN Charger & Foldable Plug Bay
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 174 x 112 x 38 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "174 x 112 x 38 mm";
extrude_depth_y = 112.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [174, 0], [174, 38], [162, 38], [162, 10], [96, 10], [96, 30], [84, 30], [84, 10], [12, 10], [12, 38], [0, 38]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
