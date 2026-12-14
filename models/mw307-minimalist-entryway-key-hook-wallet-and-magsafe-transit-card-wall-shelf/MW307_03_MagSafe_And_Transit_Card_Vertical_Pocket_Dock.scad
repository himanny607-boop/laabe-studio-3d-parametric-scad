// ============================================================================
// MW307 -- MagSafe Transit Pocket
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 96 x 54 x 46 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "96 x 54 x 46 mm";
extrude_depth_y = 54.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [96, 0], [96, 46], [84, 46], [84, 12], [54, 12], [54, 40], [42, 40], [42, 12], [12, 12], [12, 46], [0, 46]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
