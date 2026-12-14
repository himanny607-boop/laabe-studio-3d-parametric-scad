// ============================================================================
// MW308 -- Caseback Cradle
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 126 x 42 x 34 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "126 x 42 x 34 mm";
extrude_depth_y = 42.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [126, 0], [126, 34], [112, 34], [104, 14], [76, 14], [68, 26], [58, 26], [50, 14], [22, 14], [14, 34], [0, 34]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
