// ============================================================================
// MW281 -- 20mm/22mm Watch Strap & Link Pin Divider Module
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 126 x 84 x 42 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "126 x 84 x 42 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 42], [118, 42], [118, 12], [92, 12], [92, 38], [84, 38], [84, 12], [58, 12], [58, 38], [50, 38], [50, 12], [24, 12], [24, 38], [16, 38], [16, 12], [8, 12], [8, 42], [0, 42]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
