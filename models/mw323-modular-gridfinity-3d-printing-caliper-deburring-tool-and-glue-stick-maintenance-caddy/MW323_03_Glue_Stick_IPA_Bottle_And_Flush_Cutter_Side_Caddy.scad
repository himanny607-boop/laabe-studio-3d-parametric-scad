// ============================================================================
// MW323 -- Glue-Stick & IPA Caddy
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 112 x 84 x 54 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "112 x 84 x 54 mm";
extrude_depth_y = 84.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [112, 0], [112, 54], [98, 54], [98, 10], [60, 10], [60, 44], [52, 44], [52, 10], [14, 10], [14, 54], [0, 54]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
