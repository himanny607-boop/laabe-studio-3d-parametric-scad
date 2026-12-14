// ============================================================================
// MW283 -- V60-02 Conical Paper Filter Upright Dispenser
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 132 x 64 x 96 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "132 x 64 x 96 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [132, 0], [132, 96], [118, 96], [118, 16], [74, 16], [74, 72], [60, 72], [60, 16], [14, 16], [14, 96], [0, 96]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
