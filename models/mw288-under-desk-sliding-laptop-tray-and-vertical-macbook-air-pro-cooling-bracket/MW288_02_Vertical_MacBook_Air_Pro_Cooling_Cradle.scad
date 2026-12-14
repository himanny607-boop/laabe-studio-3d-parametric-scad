// ============================================================================
// MW288 -- Vertical MacBook Air/Pro Cooling Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 144 x 112 x 62 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "144 x 112 x 62 mm";
extrude_depth_y = 112.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [144, 0], [144, 62], [120, 62], [120, 16], [84, 16], [84, 54], [60, 54], [60, 16], [24, 16], [24, 62], [0, 62]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
