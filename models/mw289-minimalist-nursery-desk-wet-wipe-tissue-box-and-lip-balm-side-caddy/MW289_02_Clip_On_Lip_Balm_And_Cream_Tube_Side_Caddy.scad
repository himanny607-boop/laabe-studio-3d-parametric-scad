// ============================================================================
// MW289 -- Clip-On Lip-Balm & Cream Tube Side Caddy
// Publisher: Laabe Studio / QuanTong Master Inc (100% Non-Exclusive)
// Print Orientation: Flat flush base at Z = 0.0 mm (100% Support-Free)
// Notes: Dimensions 96 x 64 x 58 mm | Watertight manifold extrusion
// ============================================================================

part_dims_label = "96 x 64 x 58 mm";
extrude_depth_y = 64.0;
clearance_mm    = 0.25;
$fn             = 48;

profile_xz = [[0, 0], [96, 0], [96, 58], [84, 58], [84, 10], [52, 10], [52, 48], [44, 48], [44, 10], [12, 10], [12, 58], [0, 58]];

module part_assembly() {
    rotate([90, 0, 0])
        translate([0, 0, -extrude_depth_y])
            linear_extrude(height = extrude_depth_y)
                polygon(points = profile_xz);
}

part_assembly();
