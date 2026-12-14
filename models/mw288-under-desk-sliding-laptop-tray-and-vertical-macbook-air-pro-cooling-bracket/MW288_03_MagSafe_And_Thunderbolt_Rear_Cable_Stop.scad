// ============================================================================
// MW288 -- MagSafe & Thunderbolt Rear Cable Stop
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 110 x 36 x 28 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "110 x 36 x 28 mm";
extrude_depth_y = 36.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [110, 0], [110, 28], [94, 28], [94, 10], [16, 10], [16, 28], [0, 28]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
