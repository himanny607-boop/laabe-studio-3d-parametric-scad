// ============================================================================
// MW316 -- Sugar-Packet Top Caddy
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 160 x 84 x 40 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "160 x 84 x 40 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [160, 0], [160, 40], [148, 40], [148, 12], [60, 12], [60, 40], [52, 40], [52, 12], [12, 12], [12, 40], [0, 40]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
