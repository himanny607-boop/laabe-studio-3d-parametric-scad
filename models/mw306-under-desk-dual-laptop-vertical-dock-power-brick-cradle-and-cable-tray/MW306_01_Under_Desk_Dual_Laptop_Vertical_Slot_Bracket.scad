// ============================================================================
// MW306 -- Dual Laptop Bracket
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 148 x 92 x 48 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "148 x 92 x 48 mm";
extrude_depth_y = 92.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [148, 0], [148, 48], [132, 48], [132, 14], [86, 14], [86, 44], [62, 44], [62, 14], [16, 14], [16, 48], [0, 48]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
