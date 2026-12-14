// ============================================================================
// MW300 -- Command Tower Base & SSD Hub
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 210 x 130 x 46 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "210 x 130 x 46 mm";
extrude_depth_y = 130.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [210, 0], [210, 46], [194, 46], [194, 14], [144, 14], [144, 38], [128, 38], [128, 14], [78, 14], [78, 38], [62, 38], [62, 14], [16, 14], [16, 46], [0, 46]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
