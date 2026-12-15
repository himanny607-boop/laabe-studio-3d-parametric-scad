// ============================================================================
// MW315 -- Power-Strip Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 184 x 78 x 48 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "184 x 78 x 48 mm";
extrude_depth_y = 78.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [184, 0], [184, 48], [168, 48], [168, 12], [16, 12], [16, 48], [0, 48]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
