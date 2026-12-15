// ============================================================================
// MW324 -- Dual-Phone Gimbal Base
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 190 x 110 x 36 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "190 x 110 x 36 mm";
extrude_depth_y = 110.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [190, 0], [190, 36], [176, 36], [176, 14], [128, 14], [128, 32], [120, 32], [120, 14], [70, 14], [70, 32], [62, 32], [62, 14], [14, 14], [14, 36], [0, 36]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
