// ============================================================================
// MW321 -- Audio Interface Under-Desk Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 184 x 124 x 58 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "184 x 124 x 58 mm";
extrude_depth_y = 124.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [184, 0], [184, 58], [170, 58], [170, 14], [128, 14], [128, 46], [118, 46], [118, 14], [66, 14], [66, 46], [56, 46], [56, 14], [14, 14], [14, 58], [0, 58]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
