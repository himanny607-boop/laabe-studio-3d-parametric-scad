// ============================================================================
// MW315 -- Cable Raceway Channel
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 210 x 72 x 46 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "210 x 72 x 46 mm";
extrude_depth_y = 72.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [210, 0], [210, 46], [194, 46], [194, 12], [112, 12], [112, 46], [98, 46], [98, 12], [16, 12], [16, 46], [0, 46]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
