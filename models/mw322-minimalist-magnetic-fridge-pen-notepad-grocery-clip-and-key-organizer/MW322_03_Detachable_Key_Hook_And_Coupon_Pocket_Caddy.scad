// ============================================================================
// MW322 -- Key Hook & Coupon Caddy
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 132 x 78 x 30 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "132 x 78 x 30 mm";
extrude_depth_y = 78.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [132, 0], [132, 30], [120, 30], [120, 10], [70, 10], [70, 26], [62, 26], [62, 10], [12, 10], [12, 30], [0, 30]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
