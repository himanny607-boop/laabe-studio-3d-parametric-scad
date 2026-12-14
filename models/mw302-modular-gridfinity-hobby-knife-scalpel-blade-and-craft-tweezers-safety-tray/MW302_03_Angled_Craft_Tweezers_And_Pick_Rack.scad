// ============================================================================
// MW302 -- Craft Tweezers & Pick Rack
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 126 x 64 x 30 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "126 x 64 x 30 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 30], [112, 30], [112, 9], [86, 9], [86, 22], [74, 22], [74, 9], [52, 9], [52, 22], [40, 22], [40, 9], [14, 9], [14, 30], [0, 30]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
