// ============================================================================
// MW318 -- Vertical Tablet Dual-Slot Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 150 x 110 x 54 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "150 x 110 x 54 mm";
extrude_depth_y = 110.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [150, 0], [150, 54], [130, 54], [130, 14], [116, 14], [116, 54], [78, 54], [78, 14], [66, 14], [66, 54], [0, 54]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
